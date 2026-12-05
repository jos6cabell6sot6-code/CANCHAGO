package com.canchago.config;

import java.util.Arrays;
import org.springframework.boot.SpringApplication;
import org.springframework.boot.env.EnvironmentPostProcessor;
import org.springframework.core.Ordered;
import org.springframework.core.env.ConfigurableEnvironment;

public class BaseNuevaGuard implements EnvironmentPostProcessor, Ordered {
    @Override
    public int getOrder() { return Ordered.LOWEST_PRECEDENCE; }

    @Override
    public void postProcessEnvironment(ConfigurableEnvironment env, SpringApplication app) {
        boolean demo = Arrays.asList(env.getActiveProfiles()).contains("demo");
        String esquema = demo ? "canchago_demo" : "canchago";
        String url = env.getProperty("spring.datasource.url", "");
        if (!url.matches("jdbc:mysql://[^/?#]+/" + esquema + "(?:\\?[^#]*)?")) {
            throw new IllegalStateException("Esta instalación de CanchaGO solo se conecta a la base " + esquema);
        }
    }
}
