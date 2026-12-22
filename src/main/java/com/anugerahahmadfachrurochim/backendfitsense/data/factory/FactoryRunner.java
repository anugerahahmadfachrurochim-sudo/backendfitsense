package com.anugerahahmadfachrurochim.backendfitsense.data.factory;

import java.util.List;
import javax.sql.DataSource;

import org.springframework.beans.factory.annotation.Value;
import org.springframework.boot.ApplicationArguments;
import org.springframework.boot.ApplicationRunner;
import org.springframework.context.annotation.Profile;
import org.springframework.core.io.ClassPathResource;
import org.springframework.jdbc.datasource.init.DatabasePopulatorUtils;
import org.springframework.jdbc.datasource.init.ResourceDatabasePopulator;
import org.springframework.stereotype.Component;

/**
 * Loads the demo-data factories under {@code db/factory}.
 *
 * <p>Separate from the seed pipeline: it only runs with the {@code factory}
 * profile, so normal starts never touch it. Every factory file is idempotent
 * and can be replayed.
 *
 * <pre>mvnw spring-boot:run -Dspring-boot.run.profiles=factory</pre>
 */
@Component
@Profile("factory")
public class FactoryRunner implements ApplicationRunner {

    private static final List<String> DEFAULT_FILES = List.of(
            "01_UserFactory.sql",
            "02_GoalFactory.sql",
            "03_ActivityFactory.sql",
            "04_HealthFactory.sql",
            "05_WorkoutSessionFactory.sql",
            "06_NutritionFactory.sql",
            "07_BodyMetricFactory.sql",
            "08_NotificationFactory.sql",
            "09_SymptomReportFactory.sql",
            "10_InsightFactory.sql");

    private final DataSource dataSource;
    private final List<String> files;

    public FactoryRunner(
            DataSource dataSource,
            @Value("${fitsense.factory.files:}") List<String> files) {
        this.dataSource = dataSource;
        this.files = files == null || files.isEmpty() ? DEFAULT_FILES : files;
    }

    @Override
    public void run(ApplicationArguments args) {
        for (String file : files) {
            ResourceDatabasePopulator populator = new ResourceDatabasePopulator(
                    new ClassPathResource("db/factory/" + file));
            populator.setContinueOnError(false);
            DatabasePopulatorUtils.execute(populator, dataSource);
        }
    }
}
