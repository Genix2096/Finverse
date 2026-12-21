package com.finverse.service;

import com.finverse.entity.User;
import com.finverse.exception.FinVerseException;
import com.finverse.repository.AccountDeletionRepository;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.http.HttpStatus;
import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.UUID;

/** Permanently deletes an account. Posts and replies stay, shown as written by "Deleted user". */
@Slf4j
@Service
@RequiredArgsConstructor
public class AccountDeletionService {

    private final AccountDeletionRepository repository;
    private final PasswordEncoder           passwordEncoder;

    /** @throws FinVerseException with status 401 if the password is wrong */
    @Transactional
    public void delete(User user, String password) {
        UUID id = user.getId();
        String passwordHash = repository.lockAndGetPassword(id);
        if (passwordHash == null || !passwordEncoder.matches(password, passwordHash)) {
            throw new FinVerseException("That password is not correct.", HttpStatus.UNAUTHORIZED);
        }

        repository.takeBackPostLikes(id);
        repository.takeBackReplyLikes(id);
        repository.eraseRemovedPosts(id);
        repository.eraseRemovedReplies(id);
        repository.movePosts(id, User.DELETED_USER_ID);
        repository.moveReplies(id, User.DELETED_USER_ID);
        repository.deleteUser(id);
        log.info("Account {} deleted", id);
    }
}
