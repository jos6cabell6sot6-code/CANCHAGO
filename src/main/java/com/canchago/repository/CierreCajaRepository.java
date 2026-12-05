package com.canchago.repository;

import com.canchago.model.CierreCaja;
import org.springframework.data.jpa.repository.EntityGraph;
import org.springframework.data.jpa.repository.JpaRepository;
import java.time.LocalDate;
import java.util.Optional;

public interface CierreCajaRepository extends JpaRepository<CierreCaja, Long> {
    @EntityGraph(attributePaths = "detalles")
    Optional<CierreCaja> findByOperadorIdAndFechaTurno(Long operadorId, LocalDate fecha);
    boolean existsByOperadorIdAndFechaTurno(Long operadorId, LocalDate fecha);
}
