
package com.canchago;

import org.springframework.boot.SpringApplication;
import org.springframework.boot.autoconfigure.SpringBootApplication;
import org.springframework.boot.autoconfigure.security.servlet.SecurityAutoConfiguration;
import org.springframework.boot.builder.SpringApplicationBuilder;
import org.springframework.boot.web.servlet.support.SpringBootServletInitializer;

@SpringBootApplication(exclude = {SecurityAutoConfiguration.class})
public class CanchaGoApplication extends SpringBootServletInitializer {

    @Override
    protected SpringApplicationBuilder configure(SpringApplicationBuilder application) {
        return application.sources(CanchaGoApplication.class);
    }

    public static void main(String[] args) {

        SpringApplication.run(CanchaGoApplication.class, args);

        System.out.println("========================================");
        System.out.println("          CANCHAGO INICIADO 🚀");
        System.out.println("          URL: http://localhost:8081");
        System.out.println("          BASE DE DATOS: CANCHAGO");
        System.out.println("========================================");
    }
}
