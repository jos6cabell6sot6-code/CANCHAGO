
package com.canchago.repository;

import java.time.DayOfWeek;
import java.time.LocalDate;
import java.time.LocalTime;
import java.util.List;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;

import com.canchago.model.HorarioCancha;

@Repository
public interface HorarioCanchaRepository
        extends JpaRepository<HorarioCancha, Long> {

    // ==========================================
    // LISTAR TODOS LOS HORARIOS DE UNA CANCHA
    // ==========================================

    List<HorarioCancha> findByCanchaId(Long canchaId);


    // ==========================================
    // LISTAR HORARIOS ACTIVOS DE UNA CANCHA
    // ==========================================

    List<HorarioCancha> findByCanchaIdAndActivoTrue(Long canchaId);


    // ==========================================
    // BUSCAR HORARIOS REGULARES POR DÍA
    // ==========================================

    List<HorarioCancha> findByCanchaIdAndDiaSemanaAndTipoAndActivoTrue(
            Long canchaId,
            DayOfWeek diaSemana,
            HorarioCancha.TipoHorario tipo
    );


    // ==========================================
    // BUSCAR BLOQUEOS POR FECHA
    // ==========================================

    List<HorarioCancha> findByCanchaIdAndFechaEspecificaAndTipoAndActivoTrue(
            Long canchaId,
            LocalDate fecha,
            HorarioCancha.TipoHorario tipo
    );


    // ==========================================
    // COMPROBAR CRUCES ENTRE HORARIOS REGULARES
    // ==========================================

    @Query("""
        SELECT COUNT(h) > 0
        FROM HorarioCancha h
        WHERE h.cancha.id = :canchaId
        AND h.activo = true
        AND h.tipo = :tipo
        AND h.diaSemana = :diaSemana
        AND (:id IS NULL OR h.id <> :id)
        AND h.horaInicio < :horaFin
        AND h.horaFin > :horaInicio
    """)
    boolean existeCruceHorarioRegular(
            @Param("canchaId") Long canchaId,
            @Param("diaSemana") DayOfWeek diaSemana,
            @Param("horaInicio") LocalTime horaInicio,
            @Param("horaFin") LocalTime horaFin,
            @Param("tipo") HorarioCancha.TipoHorario tipo,
            @Param("id") Long id
    );


    // ==========================================
    // COMPROBAR CRUCES ENTRE BLOQUEOS
    // ==========================================

    @Query("""
        SELECT COUNT(h) > 0
        FROM HorarioCancha h
        WHERE h.cancha.id = :canchaId
        AND h.activo = true
        AND h.tipo = :tipo
        AND h.fechaEspecifica = :fecha
        AND h.horaInicio < :horaFin
        AND h.horaFin > :horaInicio
    """)
    boolean existeCruceBloqueo(
            @Param("canchaId") Long canchaId,
            @Param("fecha") LocalDate fecha,
            @Param("horaInicio") LocalTime horaInicio,
            @Param("horaFin") LocalTime horaFin,
            @Param("tipo") HorarioCancha.TipoHorario tipo
    );


    // ==========================================
    // VALIDAR QUE LA RESERVA ESTÉ DENTRO
    // DEL HORARIO REGULAR DE ATENCIÓN
    // ==========================================

    @Query("""
        SELECT COUNT(h) > 0
        FROM HorarioCancha h
        WHERE h.cancha.id = :canchaId
        AND h.activo = true
        AND h.tipo = :tipo
        AND h.diaSemana = :diaSemana
        AND h.horaInicio <= :horaInicio
        AND h.horaFin >= :horaFin
    """)
    boolean existeHorarioQueCubre(
            @Param("canchaId") Long canchaId,
            @Param("diaSemana") DayOfWeek diaSemana,
            @Param("horaInicio") LocalTime horaInicio,
            @Param("horaFin") LocalTime horaFin,
            @Param("tipo") HorarioCancha.TipoHorario tipo
    );

}
