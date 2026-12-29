package com.finverse.service;

import com.finverse.entity.User;
import com.finverse.exception.FinVerseException;
import com.finverse.repository.AccountDeletionRepository;
import com.finverse.repository.UserSessionRepository;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.http.HttpStatus;
import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.time.Duration;
import java.time.Instant;
import java.util.List;
import java.util.UUID;

/**
 * Deletes accounts in two steps. First the account becomes inactive: signed out
 * everywhere, and shown as "Anonymous" in the forum. Logging in brings it back.
 * After 15 days it is erased for good; only its posts and replies stay.
 */
@Slf4j
@Service
@RequiredArgsConstructor
public class AccountDeletionService {

    /** The website and the privacy policy mention this number too. */
    public static final Duration GRACE_PERIOD = Duration.ofDays(15);

    private final AccountDeletionRepository repository;
    private final UserSessionRepository     sessionRepository;
    private final PasswordEncoder           passwordEncoder;

    /**
     * Makes the account inactive and signs the user out on every device.
     *
     * @throws FinVerseException with status 401 if the password is wrong
     */
    @Transactional
    public void request(User user, String password) {
        UUID id = user.getId();
        String passwordHash = repository.lockAndGetPassword(id);
        if (passwordHash == null || !passwordEncoder.matches(password, passwordHash)) {
            throw new FinVerseException("That password is not correct.", HttpStatus.UNAUTHORIZED);
        }
        repository.markForDeletion(id, Instant.now());
        sessionRepository.endAll(id);
        log.info("Account {} is inactive and will be deleted in {} days", id, GRACE_PERIOD.toDays());
    }

    /**
     * Makes an inactive account active again. Call it after checking the password.
     *
     * @return whether the account was inactive
     * @throws FinVerseException with status 401 if the 15 days are over, even if
     *         the account has not been erased yet
     */
    @Transactional
    public boolean restore(User user) {
        if (!user.isDeletionRequested()) return false;
        if (repository.restore(user.getId(), Instant.now().minus(GRACE_PERIOD)) == 0) {
            throw new FinVerseException("Invalid email or password.", HttpStatus.UNAUTHORIZED);
        }
        log.info("Account {} is active again", user.getId());
        return true;
    }

    /** Accounts whose 15 days are over. */
    @Transactional(readOnly = true)
    public List<UUID> findDue() {
        return repository.findDue(Instant.now().minus(GRACE_PERIOD));
    }

    /** Erases the account for good, unless its 15 days are not over. */
    @Transactional
    public void erase(UUID id) {
        if (repository.lockIfDue(id, Instant.now().minus(GRACE_PERIOD)).isEmpty()) return;

        repository.takeBackPostLikes(id);
        repository.takeBackReplyLikes(id);
        repository.eraseRemovedPosts(id);
        repository.eraseRemovedReplies(id);
        repository.movePosts(id, User.DELETED_USER_ID);
        repository.moveReplies(id, User.DELETED_USER_ID);
        repository.deleteUser(id);
        log.info("Account {} erased", id);
    }
}
