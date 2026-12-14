package com.anugerahahmadfachrurochim.backendfitsense;

import org.springframework.boot.SpringApplication;
import org.springframework.boot.autoconfigure.SpringBootApplication;
import org.springframework.boot.context.properties.ConfigurationPropertiesScan;

@SpringBootApplication
@ConfigurationPropertiesScan
public class FitSenseApplication {

    public static void main(String[] args) {
        SpringApplication.run(FitSenseApplication.class, args);
    }
}
