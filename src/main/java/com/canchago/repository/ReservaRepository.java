
package com.canchago.repository;

import java.time.LocalDate;
import java.time.LocalTime;
import java.util.List;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;

import com.canchago.model.Reserva;
import com.canchago.model.Usuario;

@Repository
public interface ReservaRepository extends JpaRepository<Reserva, Long> {

    List<Reserva> findByUsuario(Usuario usuario);

    List<Reserva> findByUsuarioId(Long usuarioId);

    List<Reserva> findByCanchaId(Long canchaId);

    List<Reserva> findByFechaReserva(LocalDate fecha);

    // Consultar reservas de una cancha en una fecha específica.
    List<Reserva> findByCanchaIdAndFechaReserva(
        Long canchaId,
        LocalDate fecha
    );

    // Comprobar si existe un cruce de horario al crear una reserva.
    @Query("""
        SELECT CASE WHEN COUNT(r) > 0 THEN true ELSE false END
        FROM Reserva r
        WHERE r.cancha.id = :canchaId
        AND r.fechaReserva = :fecha
        AND r.estado <> :estadoAnulada
        AND r.horaInicio < :horaFin
        AND r.horaFin > :horaInicio
    """)
    boolean existsOverlappingReserva(
        @Param("canchaId") Long canchaId,
        @Param("fecha") LocalDate fecha,
        @Param("horaInicio") LocalTime horaInicio,
        @Param("horaFin") LocalTime horaFin,
        @Param("estadoAnulada") Reserva.EstadoReserva estadoAnulada
    );

    // Comprobar cruces excluyendo la reserva que se está modificando.
    @Query("""
        SELECT CASE WHEN COUNT(r) > 0 THEN true ELSE false END
        FROM Reserva r
        WHERE r.cancha.id = :canchaId
        AND r.fechaReserva = :fecha
        AND r.id <> :reservaId
        AND r.estado <> :estadoAnulada
        AND r.horaInicio < :horaFin
        AND r.horaFin > :horaInicio
    """)
    boolean existsOverlappingReservaExcludingId(
        @Param("canchaId") Long canchaId,
        @Param("fecha") LocalDate fecha,
        @Param("horaInicio") LocalTime horaInicio,
        @Param("horaFin") LocalTime horaFin,
        @Param("reservaId") Long reservaId,
        @Param("estadoAnulada") Reserva.EstadoReserva estadoAnulada
    );
}

