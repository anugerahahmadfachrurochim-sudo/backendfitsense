package com.anugerahahmadfachrurochim.backendfitsense.data.seed;

import java.util.List;
import javax.sql.DataSource;

import org.springframework.beans.factory.annotation.Value;
import org.springframework.boot.ApplicationArguments;
import org.springframework.boot.ApplicationRunner;
import org.springframework.core.annotation.Order;
import org.springframework.core.io.ClassPathResource;
import org.springframework.jdbc.datasource.init.DatabasePopulatorUtils;
import org.springframework.jdbc.datasource.init.ResourceDatabasePopulator;
import org.springframework.stereotype.Component;

/**
 * Optional demo-data factories under {@code db/factory}.
 *
 * <p>Off by default. Enable with {@code SEED_FACTORIES=true} (or
 * {@code fitsense.factory.enabled=true}) on a development database. Every
 * factory file is idempotent, so it can be replayed safely.
 */
@Component
@Order(2)
public class FactorySeeder implements ApplicationRunner {

    private static final List<String> DEFAULT_FILES = List.of(
            "01_users.sql",
            "02_goals.sql",
            "03_activities.sql",
            "04_health.sql",
            "05_workouts.sql",
            "06_nutrition.sql",
            "07_body_metrics.sql",
            "08_notifications.sql",
            "09_symptom_reports.sql",
            "10_insights.sql");

    private final DataSource dataSource;
    private final boolean enabled;
    private final List<String> files;

    public FactorySeeder(
            DataSource dataSource,
            @Value("${fitsense.factory.enabled:false}") boolean enabled,
            @Value("${fitsense.factory.files:}") List<String> files) {
        this.dataSource = dataSource;
        this.enabled = enabled;
        this.files = files == null || files.isEmpty() ? DEFAULT_FILES : files;
    }

    @Override
    public void run(ApplicationArguments args) {
        if (!enabled) {
            return;
        }
        for (String file : files) {
            ResourceDatabasePopulator populator = new ResourceDatabasePopulator(
                    new ClassPathResource("db/factory/" + file));
            populator.setContinueOnError(false);
            DatabasePopulatorUtils.execute(populator, dataSource);
        }
    }
}
