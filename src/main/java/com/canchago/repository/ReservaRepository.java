
package com.canchago.repository;

import java.time.LocalDate;
import java.time.LocalTime;
import java.time.LocalDateTime;
import java.util.List;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;

import com.canchago.model.Reserva;
import com.canchago.model.Usuario;

@Repository
public interface ReservaRepository extends JpaRepository<Reserva, Long> {
    @org.springframework.data.jpa.repository.Lock(jakarta.persistence.LockModeType.PESSIMISTIC_WRITE)
    @Query("select r from Reserva r where r.id = :id")
    java.util.Optional<Reserva> bloquear(@Param("id") Long id);

    List<Reserva> findByUsuario(Usuario usuario);

    List<Reserva> findByUsuarioId(Long usuarioId);
    List<Reserva> findByUsuarioIdAndClientePresencialIsNull(Long usuarioId);

    List<Reserva> findByCanchaId(Long canchaId);

    List<Reserva> findByFechaReserva(LocalDate fecha);
    List<Reserva> findByClientePresencialIsNotNullAndFechaCreacionGreaterThanEqualAndFechaCreacionLessThan(
            java.time.LocalDateTime desde, java.time.LocalDateTime hasta);

    // Consultar reservas de una cancha en una fecha específica.
    List<Reserva> findByCanchaIdAndFechaReserva(
        Long canchaId,
        LocalDate fecha
    );

    default boolean existsOverlappingReserva(Long canchaId, LocalDate fecha, LocalTime inicio, LocalTime fin,
            Reserva.EstadoReserva anulada) {
        return cruzaHorario(canchaId, fecha, inicio, fin, anulada, Reserva.ahora());
    }
    default boolean existsOverlappingReservaExcludingId(Long canchaId, LocalDate fecha, LocalTime inicio, LocalTime fin,
            Long reservaId, Reserva.EstadoReserva anulada) {
        return cruzaOtroHorario(canchaId, fecha, inicio, fin, reservaId, anulada, Reserva.ahora());
    }

    @Query("""
        SELECT CASE WHEN COUNT(r) > 0 THEN true ELSE false END
        FROM Reserva r
        WHERE r.cancha.id = :canchaId
        AND r.fechaReserva = :fecha
        AND r.estado <> :estadoAnulada
        AND (r.venceEn IS NULL OR r.venceEn > :ahora)
        AND r.horaInicio < :horaFin
        AND r.horaFin > :horaInicio
    """)
    boolean cruzaHorario(
        @Param("canchaId") Long canchaId,
        @Param("fecha") LocalDate fecha,
        @Param("horaInicio") LocalTime horaInicio,
        @Param("horaFin") LocalTime horaFin,
        @Param("estadoAnulada") Reserva.EstadoReserva estadoAnulada,
        @Param("ahora") LocalDateTime ahora
    );

    // Comprobar cruces excluyendo la reserva que se está modificando.
    @Query("""
        SELECT CASE WHEN COUNT(r) > 0 THEN true ELSE false END
        FROM Reserva r
        WHERE r.cancha.id = :canchaId
        AND r.fechaReserva = :fecha
        AND r.id <> :reservaId
        AND r.estado <> :estadoAnulada
        AND (r.venceEn IS NULL OR r.venceEn > :ahora)
        AND r.horaInicio < :horaFin
        AND r.horaFin > :horaInicio
    """)
    boolean cruzaOtroHorario(
        @Param("canchaId") Long canchaId,
        @Param("fecha") LocalDate fecha,
        @Param("horaInicio") LocalTime horaInicio,
        @Param("horaFin") LocalTime horaFin,
        @Param("reservaId") Long reservaId,
        @Param("estadoAnulada") Reserva.EstadoReserva estadoAnulada,
        @Param("ahora") LocalDateTime ahora
    );
}

