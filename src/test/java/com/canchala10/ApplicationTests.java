package com.canchago;

import org.junit.jupiter.api.Test;
import org.springframework.boot.test.context.SpringBootTest;
import org.junit.jupiter.api.condition.EnabledIfEnvironmentVariable;
import org.springframework.test.context.ActiveProfiles;

@SpringBootTest
@ActiveProfiles("demo")
@EnabledIfEnvironmentVariable(named = "CANCHAGO_PRUEBA_MYSQL", matches = "true")
class ApplicationTests {

	@Test
	void contextLoads() {
	}

}
