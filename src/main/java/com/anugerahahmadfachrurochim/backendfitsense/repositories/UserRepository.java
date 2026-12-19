package com.anugerahahmadfachrurochim.backendfitsense.repositories;

import com.anugerahahmadfachrurochim.backendfitsense.models.User;

import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.Optional;

import org.springframework.jdbc.core.simple.JdbcClient;
import org.springframework.stereotype.Repository;

@Repository
public class UserRepository {

    private static final String COLUMNS = """
            uid, email, email_verified, first_name, middle_name, last_name, full_name, username,
            birth_place, birth_date::text AS birth_date, gender, height_cm, weight_kg,
            activity_level, goal, locale, units, bio, avatar_url, profile_completion,
            profile_completed_at::text AS profile_completed_at,
            last_login_at::text AS last_login_at,
            created_at::text AS created_at, updated_at::text AS updated_at
            """;

    private static final String UPSERT = """
            INSERT INTO users (
                uid, email, email_verified, first_name, middle_name, last_name, full_name, username,
                birth_place, birth_date, gender, height_cm, weight_kg, activity_level, goal, locale,
                units, bio, avatar_url, profile_completion, profile_completed_at, last_login_at,
                created_at, updated_at
            ) VALUES (
                :uid, :email, :emailVerified, :firstName, :middleName, :lastName, :fullName,
                :username, :birthPlace, :birthDate::date, :gender, :heightCm, :weightKg,
                :activityLevel, :goal, :locale, :units, :bio, :avatarUrl, :profileCompletion,
                :profileCompletedAt::timestamptz, :lastLoginAt::timestamptz, NOW(), NOW()
            )
            ON CONFLICT (uid) DO UPDATE SET
                email = EXCLUDED.email,
                email_verified = EXCLUDED.email_verified,
                first_name = EXCLUDED.first_name,
                middle_name = EXCLUDED.middle_name,
                last_name = EXCLUDED.last_name,
                full_name = EXCLUDED.full_name,
                username = EXCLUDED.username,
                birth_place = EXCLUDED.birth_place,
                birth_date = EXCLUDED.birth_date,
                gender = EXCLUDED.gender,
                height_cm = EXCLUDED.height_cm,
                weight_kg = EXCLUDED.weight_kg,
                activity_level = EXCLUDED.activity_level,
                goal = EXCLUDED.goal,
                locale = EXCLUDED.locale,
                units = EXCLUDED.units,
                bio = EXCLUDED.bio,
                avatar_url = EXCLUDED.avatar_url,
                profile_completion = EXCLUDED.profile_completion,
                profile_completed_at =
                    COALESCE(users.profile_completed_at, EXCLUDED.profile_completed_at),
                last_login_at = NOW(),
                updated_at = NOW()
            RETURNING %s
            """.formatted(COLUMNS);

    private final JdbcClient jdbc;

    public UserRepository(JdbcClient jdbc) {
        this.jdbc = jdbc;
    }

    public Optional<User> findById(String uid) {
        return jdbc.sql("SELECT " + COLUMNS + " FROM users WHERE uid = :uid LIMIT 1")
                .param("uid", uid)
                .query(this::map)
                .optional();
    }

    public User upsert(User user) {
        return jdbc.sql(UPSERT)
                .param("uid", user.uid())
                .param("email", user.email())
                .param("emailVerified", user.emailVerified())
                .param("firstName", user.firstName())
                .param("middleName", user.middleName())
                .param("lastName", user.lastName())
                .param("fullName", user.fullName())
                .param("username", user.username())
                .param("birthPlace", user.birthPlace())
                .param("birthDate", user.birthDate())
                .param("gender", user.gender())
                .param("heightCm", user.heightCm())
                .param("weightKg", user.weightKg())
                .param("activityLevel", user.activityLevel())
                .param("goal", user.goal())
                .param("locale", user.locale())
                .param("units", user.units())
                .param("bio", user.bio())
                .param("avatarUrl", user.avatarUrl())
                .param("profileCompletion", user.profileCompletion())
                .param("profileCompletedAt", user.profileCompletedAt())
                .param("lastLoginAt", user.lastLoginAt())
                .query(this::map)
                .single();
    }

    private User map(ResultSet rs, int rowNum) throws SQLException {
        return new User(
                rs.getString("uid"),
                rs.getString("email"),
                rs.getBoolean("email_verified"),
                rs.getString("first_name"),
                rs.getString("middle_name"),
                rs.getString("last_name"),
                rs.getString("full_name"),
                rs.getString("username"),
                rs.getString("birth_place"),
                rs.getString("birth_date"),
                rs.getString("gender"),
                rs.getObject("height_cm") == null ? null : rs.getDouble("height_cm"),
                rs.getObject("weight_kg") == null ? null : rs.getDouble("weight_kg"),
                rs.getString("activity_level"),
                rs.getString("goal"),
                rs.getString("locale"),
                rs.getString("units"),
                rs.getString("bio"),
                rs.getString("avatar_url"),
                rs.getInt("profile_completion"),
                rs.getString("profile_completed_at"),
                rs.getString("last_login_at"),
                rs.getString("created_at"),
                rs.getString("updated_at"));
    }
}
