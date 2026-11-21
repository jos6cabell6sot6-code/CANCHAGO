package com.canchago.repository;

import com.canchago.model.Evento;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;
import java.time.LocalDate;
import java.util.List;

@Repository
public interface EventoRepository extends JpaRepository<Evento, Long> {
    List<Evento> findByEstado(Evento.EstadoEvento estado);
    List<Evento> findByFechaEventoAfter(LocalDate fecha);
}