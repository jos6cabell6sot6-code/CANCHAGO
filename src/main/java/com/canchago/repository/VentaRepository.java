package com.canchago.repository;

import com.canchago.model.Venta;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import java.util.List;
import java.util.Optional;
import java.time.LocalDateTime;

@Repository
public interface VentaRepository extends JpaRepository<Venta, Long> {
    List<Venta> findByReservaId(Long reservaId);
    boolean existsByReservaId(Long reservaId);
    Optional<Venta> findByClaveOperacion(String clave);
    List<Venta> findByFechaVentaGreaterThanEqualAndFechaVentaLessThanOrderByFechaVentaDesc(LocalDateTime desde, LocalDateTime hasta);
    List<Venta> findByEstado(Venta.EstadoVenta estado);
    List<Venta> findByFechaCobroGreaterThanEqualAndFechaCobroLessThan(LocalDateTime desde, LocalDateTime hasta);
}
