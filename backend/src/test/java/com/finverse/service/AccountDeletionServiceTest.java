package com.finverse.service;

import com.finverse.entity.User;
import com.finverse.exception.FinVerseException;
import com.finverse.repository.AccountDeletionRepository;
import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.Test;
import org.mockito.InOrder;
import org.springframework.http.HttpStatus;
import org.springframework.security.crypto.password.PasswordEncoder;

import java.util.UUID;

import static org.assertj.core.api.Assertions.assertThatThrownBy;
import static org.mockito.Mockito.inOrder;
import static org.mockito.Mockito.mock;
import static org.mockito.Mockito.verify;
import static org.mockito.Mockito.verifyNoMoreInteractions;
import static org.mockito.Mockito.when;

class AccountDeletionServiceTest {

    private final AccountDeletionRepository repository = mock(AccountDeletionRepository.class);
    private final PasswordEncoder           encoder    = mock(PasswordEncoder.class);
    private final AccountDeletionService    service    = new AccountDeletionService(repository, encoder);

    private final User user = User.builder().email("user@example.com").build();

    @BeforeEach
    void setUp() {
        user.setId(UUID.randomUUID());
        when(repository.lockAndGetPassword(user.getId())).thenReturn("hash");
        when(encoder.matches("right", "hash")).thenReturn(true);
    }

    @Test
    void movesPostsAndRepliesBeforeDeletingTheUser() {
        service.delete(user, "right");

        InOrder order = inOrder(repository);
        order.verify(repository).eraseRemovedPosts(user.getId());
        order.verify(repository).movePosts(user.getId(), User.DELETED_USER_ID);
        order.verify(repository).moveReplies(user.getId(), User.DELETED_USER_ID);
        order.verify(repository).deleteUser(user.getId());
    }

    @Test
    void wrongPassword_changesNothing() {
        assertThatThrownBy(() -> service.delete(user, "wrong"))
            .isInstanceOf(FinVerseException.class)
            .hasFieldOrPropertyWithValue("status", HttpStatus.UNAUTHORIZED);

        verify(repository).lockAndGetPassword(user.getId());
        verifyNoMoreInteractions(repository);
    }
}
