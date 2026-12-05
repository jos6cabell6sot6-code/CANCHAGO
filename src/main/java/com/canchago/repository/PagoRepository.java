package com.canchago.repository;

import com.canchago.model.Pago;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;
import java.util.List;

@Repository
public interface PagoRepository extends JpaRepository<Pago, Long> {
    java.util.Optional<Pago> findByClaveCobro(String claveCobro);
    List<Pago> findByEstadoAndFechaPagoGreaterThanEqualAndFechaPagoLessThan(
        Pago.EstadoPago estado, java.time.LocalDateTime desde, java.time.LocalDateTime hasta);
}
