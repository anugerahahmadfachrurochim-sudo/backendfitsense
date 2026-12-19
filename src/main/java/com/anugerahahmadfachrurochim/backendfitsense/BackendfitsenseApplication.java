package com.anugerahahmadfachrurochim.backendfitsense;

import org.springframework.boot.SpringApplication;
import org.springframework.boot.autoconfigure.SpringBootApplication;
import org.springframework.boot.context.properties.ConfigurationPropertiesScan;

@SpringBootApplication
@ConfigurationPropertiesScan
public class BackendfitsenseApplication {

    public static void main(String[] args) {
        SpringApplication.run(BackendfitsenseApplication.class, args);
    }
}
