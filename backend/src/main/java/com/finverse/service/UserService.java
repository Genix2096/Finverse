package com.finverse.service;

import com.finverse.dto.UserDto;
import com.finverse.entity.User;
import com.finverse.exception.FinVerseException;
import com.finverse.repository.UserRepository;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.UUID;

@Service
@RequiredArgsConstructor
@Transactional(readOnly = true)
public class UserService {

    private final UserRepository userRepository;

    // ─── Finders ─────────────────────────────────────────────────

    public User findByEmail(String email) {
        return userRepository.findByEmail(email)
            .orElseThrow(() -> FinVerseException.notFound("User"));
    }

    public User findById(UUID id) {
        return userRepository.findById(id)
            .orElseThrow(() -> FinVerseException.notFound("User"));
    }

    public boolean existsByEmail(String email) {
        return userRepository.existsByEmail(email);
    }

    // ─── Persistence ─────────────────────────────────────────────

    @Transactional
    public User save(User user) {
        return userRepository.saveAndFlush(user);
    }

    // ─── Mapping ─────────────────────────────────────────────────

    public UserDto toDto(User user) {
        return UserDto.builder()
            .id(user.getId())
            .firstName(user.getFirstName())
            .lastName(user.getLastName())
            .email(user.getEmail())
            .username(user.getHandle())
            .avatarId(user.getAvatarId())
            .avatarBg(user.getAvatarBackground())
            .selectedFrame(user.getSelectedFrame())
            .xp(user.getXpPoints())
            .level(user.getLevel())
            .role(user.getRole())
            .createdAt(user.getCreatedAt())
            .termsAccepted(user.getTermsAccepted())
            .privacyAccepted(user.getPrivacyAccepted())
            .consentTimestamp(user.getConsentTimestamp())
            .policyVersion(user.getPolicyVersion())
            .build();
    }
}
