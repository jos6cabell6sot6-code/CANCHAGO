package com.canchago.config;

import org.springframework.boot.ApplicationRunner;
import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;
import org.springframework.jdbc.core.JdbcTemplate;

@Configuration
public class EsquemaPagosGuard {
    @Bean
    ApplicationRunner verificarIndicePagos(JdbcTemplate jdbc) {
        return args -> {
            Integer indices = jdbc.queryForObject("""
                SELECT COUNT(*) FROM (
                    SELECT INDEX_NAME FROM information_schema.STATISTICS
                    WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'pagos'
                     AND NON_UNIQUE = 0 AND INDEX_NAME <> 'PRIMARY'
                    GROUP BY INDEX_NAME HAVING COUNT(*) = 1 AND MAX(COLUMN_NAME) = 'reserva_id'
                ) p
                """, Integer.class);
            if (indices != null && indices > 0) throw new IllegalStateException(
                    "La base conserva el límite de un pago por reserva. Detén CanchaGO, respalda la base y revisa la sección de actualización del README antes de ejecutar ../database/CanchaGO.sql en modo actualiza24.");
        };
    }
}
