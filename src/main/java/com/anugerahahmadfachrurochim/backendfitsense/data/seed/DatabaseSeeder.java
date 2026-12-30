package com.anugerahahmadfachrurochim.backendfitsense.data.seed;

import com.anugerahahmadfachrurochim.backendfitsense.properties.SeedProperties;


import java.util.List;
import javax.sql.DataSource;

import org.springframework.beans.factory.annotation.Value;
import org.springframework.boot.ApplicationArguments;
import org.springframework.boot.ApplicationRunner;
import org.springframework.core.io.ClassPathResource;
import org.springframework.jdbc.datasource.init.DatabasePopulatorUtils;
import org.springframework.jdbc.datasource.init.ResourceDatabasePopulator;
import org.springframework.stereotype.Component;

/**
 * Replays the bilingual catalog exported from the Laravel-Rust seeders.
 * Every statement is an upsert, so running it again never duplicates rows.
 */
@Component
public class DatabaseSeeder implements ApplicationRunner {

    private static final List<String> DEFAULT_FILES = List.of(
            "workout_plans.sql",
            "workout_exercises.sql",
            "localized_content.sql",
            "app_text.sql",
            "notifications_text.sql",
            "wear_text.sql",
            "food_catalog.sql");

    private final DataSource dataSource;
    private final boolean enabled;
    private final List<String> files;

    public DatabaseSeeder(
            DataSource dataSource,
            SeedProperties properties,
            @Value("${fitsense.seed.files:}") List<String> files) {
        this.dataSource = dataSource;
        this.enabled = properties.enabled();
        this.files = files == null || files.isEmpty() ? DEFAULT_FILES : files;
    }

    @Override
    public void run(ApplicationArguments args) {
        if (!enabled) {
            return;
        }
        for (String file : files) {
            ResourceDatabasePopulator populator = new ResourceDatabasePopulator(
                    new ClassPathResource("db/seed/" + file));
            populator.setContinueOnError(false);
            DatabasePopulatorUtils.execute(populator, dataSource);
        }
    }
}
