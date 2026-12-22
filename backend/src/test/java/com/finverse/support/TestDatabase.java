package com.finverse.support;

import com.zaxxer.hikari.HikariConfig;
import com.zaxxer.hikari.HikariDataSource;
import io.zonky.test.db.postgres.embedded.EmbeddedPostgres;
import org.flywaydb.core.Flyway;
import org.springframework.jdbc.core.JdbcTemplate;

import javax.sql.DataSource;
import java.io.IOException;
import java.io.UncheckedIOException;
import java.util.concurrent.atomic.AtomicInteger;

/**
 * Temporary PostgreSQL databases for tests.
 *
 * <p>Nothing here reads application.yml or .env, so a test can never reach the
 * real database.
 */
public final class TestDatabase {

    private static final AtomicInteger COUNT = new AtomicInteger();
    private static EmbeddedPostgres server;

    private TestDatabase() {}

    /** A new, empty database with the parts of Supabase that the migrations expect. */
    public static synchronized DataSource create() {
        try {
            if (server == null) server = EmbeddedPostgres.builder().start();
        } catch (IOException ex) {
            throw new UncheckedIOException(ex);
        }
        String name = "test_" + COUNT.incrementAndGet();
        new JdbcTemplate(server.getPostgresDatabase()).execute("CREATE DATABASE " + name);

        // Reuses connections: opening one per query makes the tests many times slower
        HikariConfig pool = new HikariConfig();
        pool.setDataSource(server.getDatabase("postgres", name));
        pool.setMaximumPoolSize(4);
        DataSource database = new HikariDataSource(pool);
        new JdbcTemplate(database).execute("""
            DO $$ BEGIN
                IF NOT EXISTS (SELECT 1 FROM pg_roles WHERE rolname = 'anon') THEN
                    CREATE ROLE anon;
                    CREATE ROLE authenticated;
                END IF;
            END $$;
            CREATE SCHEMA auth;
            CREATE FUNCTION auth.uid() RETURNS uuid LANGUAGE sql AS 'SELECT NULL::uuid';
            """);
        return database;
    }

    /** Applies the migrations up to a version, or all of them for "latest". */
    public static void migrate(DataSource database, String version) {
        Flyway.configure()
            .dataSource(database)
            .schemas("public")
            .baselineOnMigrate(true)
            .placeholderReplacement(false)
            .target(version)
            .load()
            .migrate();
    }
}
