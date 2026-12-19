package com.anugerahahmadfachrurochim.backendfitsense;

import org.springframework.boot.SpringApplication;

public class TestBackendfitsenseApplication {

    public static void main(String[] args) {
        SpringApplication.from(BackendfitsenseApplication::main).with(TestcontainersConfiguration.class).run(args);
    }

}
