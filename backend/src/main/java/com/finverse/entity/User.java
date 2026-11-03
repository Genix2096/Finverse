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

    // ─── Legal Consent (Transient until database migration V26 applied) ───
    @Transient
    @Builder.Default
    private Boolean termsAccepted = true;

    @Transient
    @Builder.Default
    private Boolean privacyAccepted = true;

    @Transient
    private java.time.Instant consentTimestamp;

    @Transient
    @Builder.Default
    private String policyVersion = "1.0";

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
