package com.finverse.entity;

import jakarta.persistence.*;
import lombok.*;
import org.springframework.security.core.GrantedAuthority;
import org.springframework.security.core.authority.SimpleGrantedAuthority;
import org.springframework.security.core.userdetails.UserDetails;

import java.util.Collection;
import java.util.List;

@Entity
@Table(
    name = "users",
    indexes = {
        @Index(name = "idx_users_email", columnList = "email", unique = true),
        @Index(name = "idx_users_role",  columnList = "role")
    }
)
@Getter
@Setter
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class User extends BaseEntity implements UserDetails {

    /** Owns the posts and replies of deleted accounts. Created by V32; nobody can log in to it. */
    public static final java.util.UUID DELETED_USER_ID =
        java.util.UUID.fromString("00000000-0000-0000-0000-000000000001");

    @Column(name = "first_name", nullable = false, length = 100)
    private String firstName;

    @Column(name = "last_name", nullable = false, length = 100)
    private String lastName;

    @Column(name = "email", nullable = false, unique = true, length = 255)
    private String email;

    @Column(name = "password", nullable = false, length = 255)
    private String password;

    @Enumerated(EnumType.STRING)
    @Column(name = "role", nullable = false, length = 20)
    @Builder.Default
    private Role role = Role.USER;

    @Column(name = "xp_points", nullable = false)
    @Builder.Default
    private int xpPoints = 0;

    @Column(name = "level", nullable = false)
    @Builder.Default
    private int level = 1;

    @Column(name = "is_active", nullable = false)
    @Builder.Default
    private boolean active = true;

    // ─── Profile (V33) ────────────────────────────────────────────

    /**
     * The public username. Not called "username" because {@link #getUsername()}
     * returns the email address, which Spring Security logs people in with.
     */
    @Column(name = "username", nullable = false, unique = true, length = 20)
    private String handle;

    /** Null until the user changes the generated username. */
    @Column(name = "username_changed_at")
    private java.time.Instant handleChangedAt;

    /** Private: only ever returned to the user themselves. */
    @Column(name = "date_of_birth")
    private java.time.LocalDate dateOfBirth;

    @Column(name = "avatar_id", nullable = false)
    @Builder.Default
    private int avatarId = 1;

    @Enumerated(EnumType.STRING)
    @Column(name = "avatar_bg", nullable = false, length = 20)
    @Builder.Default
    private AvatarBackground avatarBackground = AvatarBackground.GREEN;

    @Enumerated(EnumType.STRING)
    @Column(name = "selected_frame", length = 20)
    private AvatarFrame selectedFrame;

    // ─── Account deletion (V34) ───────────────────────────────────

    /**
     * When the user deleted the account, or null. Only AccountDeletionRepository
     * writes it, so that saving a user loaded earlier can't undo the request.
     */
    @Column(name = "deletion_requested_at", insertable = false, updatable = false)
    private java.time.Instant deletionRequestedAt;

    /** Inactive, and erased 15 days after the request unless the user logs in. */
    public boolean isDeletionRequested() {
        return deletionRequestedAt != null;
    }

    // ─── Legal Consent (V27 Persistent Columns) ───────────────────
    @Column(name = "terms_accepted", nullable = false)
    @Builder.Default
    private Boolean termsAccepted = false;

    @Column(name = "privacy_accepted", nullable = false)
    @Builder.Default
    private Boolean privacyAccepted = false;

    @Column(name = "consent_timestamp")
    private java.time.Instant consentTimestamp;

    @Column(name = "policy_version", length = 20)
    @Builder.Default
    private String policyVersion = "1.0";

    public boolean isTermsAccepted() {
        return Boolean.TRUE.equals(termsAccepted);
    }

    public boolean isPrivacyAccepted() {
        return Boolean.TRUE.equals(privacyAccepted);
    }

    // ─── Convenience ─────────────────────────────────────────────

    public String getFullName() {
        return firstName + " " + lastName;
    }

    // ─── Roles ───────────────────────────────────────────────────

    public enum Role {
        USER,
        PREMIUM,
        ADMIN
    }

    // ─── UserDetails ──────────────────────────────────────────────

    /**
     * Spring Security uses email as the principal identifier.
     */
    @Override
    public String getUsername() {
        return email;
    }

    @Override
    public Collection<? extends GrantedAuthority> getAuthorities() {
        return List.of(new SimpleGrantedAuthority("ROLE_" + role.name()));
    }

    @Override
    public boolean isAccountNonExpired() {
        return true;
    }

    @Override
    public boolean isAccountNonLocked() {
        return active;
    }

    @Override
    public boolean isCredentialsNonExpired() {
        return true;
    }

    @Override
    public boolean isEnabled() {
        return active;
    }
}
