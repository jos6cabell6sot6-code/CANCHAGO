
package com.canchago.service;

import java.time.DayOfWeek;
import java.time.LocalDate;
import java.time.LocalTime;
import java.util.List;

import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import com.canchago.model.Cancha;
import com.canchago.model.HorarioCancha;
import com.canchago.repository.HorarioCanchaRepository;

@Service
@Transactional
public class HorarioCanchaService {

    private final HorarioCanchaRepository horarioRepository;
    private final CanchaService canchaService;

    public HorarioCanchaService(
            HorarioCanchaRepository horarioRepository,
            CanchaService canchaService) {

        this.horarioRepository = horarioRepository;
        this.canchaService = canchaService;
    }

    // ==========================================
    // LISTAR TODOS LOS HORARIOS
    // ==========================================

    public List<HorarioCancha> listarTodos() {
        return horarioRepository.findAll();
    }

    // ==========================================
    // LISTAR HORARIOS POR CANCHA
    // ==========================================

    public List<HorarioCancha> listarPorCancha(Long canchaId) {

        return horarioRepository.findByCanchaId(canchaId);
    }

    // ==========================================
    // LISTAR HORARIOS ACTIVOS POR CANCHA
    // ==========================================

    public List<HorarioCancha> listarActivosPorCancha(Long canchaId) {

        return horarioRepository.findByCanchaIdAndActivoTrue(canchaId);
    }

    // ==========================================
    // BUSCAR HORARIO POR ID
    // ==========================================

    public HorarioCancha buscarPorId(Long id) {

        return horarioRepository.findById(id)
                .orElseThrow(() ->
                        new RuntimeException("Horario no encontrado."));
    }

    // ==========================================
    // VALIDAR HORARIO
    // ==========================================

    private void validarHoras(LocalTime inicio, LocalTime fin) {

        if (inicio == null || fin == null) {
            throw new RuntimeException(
                    "Debes ingresar la hora de inicio y de fin.");
        }

        if (!inicio.isBefore(fin)) {
            throw new RuntimeException(
                    "La hora de inicio debe ser anterior a la hora de fin.");
        }
    }

    // ==========================================
    // BUSCAR CANCHA
    // ==========================================

    private Cancha buscarCancha(Long canchaId) {

        if (canchaId == null) {
            throw new RuntimeException("Debes seleccionar una cancha.");
        }

        Cancha cancha = canchaService.buscarPorId(canchaId)
                .orElseThrow(() ->
                        new RuntimeException("Cancha no encontrada."));

        if (cancha.getEstado() != Cancha.EstadoCancha.DISPONIBLE) {
            throw new RuntimeException(
                    "La cancha no está disponible para configurar horarios.");
        }

        return cancha;
    }

    // ==========================================
    // REGISTRAR HORARIO REGULAR
    // ==========================================

    public HorarioCancha registrarHorarioRegular(
            Long canchaId,
            DayOfWeek diaSemana,
            LocalTime horaInicio,
            LocalTime horaFin) {

        validarHoras(horaInicio, horaFin);

        if (diaSemana == null) {
            throw new RuntimeException(
                    "Debes seleccionar el día de la semana.");
        }

        Cancha cancha = buscarCancha(canchaId);

        boolean existeCruce =
                horarioRepository.existeCruceHorarioRegular(
                        canchaId,
                        diaSemana,
                        horaInicio,
                        horaFin,
                        HorarioCancha.TipoHorario.REGULAR,
                        null
                );

        if (existeCruce) {
            throw new RuntimeException(
                    "Ya existe un horario que se cruza con el horario seleccionado.");
        }

        HorarioCancha horario = new HorarioCancha();

        horario.setCancha(cancha);
        horario.setDiaSemana(diaSemana);
        horario.setFechaEspecifica(null);
        horario.setHoraInicio(horaInicio);
        horario.setHoraFin(horaFin);
        horario.setTipo(HorarioCancha.TipoHorario.REGULAR);
        horario.setActivo(true);

        return horarioRepository.save(horario);
    }

    // ==========================================
    // ACTUALIZAR HORARIO REGULAR
    // ==========================================

    public HorarioCancha actualizarHorarioRegular(
            Long id,
            DayOfWeek diaSemana,
            LocalTime horaInicio,
            LocalTime horaFin) {

        validarHoras(horaInicio, horaFin);

        if (diaSemana == null) {
            throw new RuntimeException(
                    "Debes seleccionar el día de la semana.");
        }

        HorarioCancha horario = buscarPorId(id);

        if (horario.getTipo() != HorarioCancha.TipoHorario.REGULAR) {
            throw new RuntimeException(
                    "El registro seleccionado no es un horario regular.");
        }

        boolean existeCruce =
                horarioRepository.existeCruceHorarioRegular(
                        horario.getCancha().getId(),
                        diaSemana,
                        horaInicio,
                        horaFin,
                        HorarioCancha.TipoHorario.REGULAR,
                        id
                );

        if (existeCruce) {
            throw new RuntimeException(
                    "El nuevo horario se cruza con otro horario existente.");
        }

        horario.setDiaSemana(diaSemana);
        horario.setHoraInicio(horaInicio);
        horario.setHoraFin(horaFin);

        return horarioRepository.save(horario);
    }

    // ==========================================
    // REGISTRAR BLOQUEO POR FECHA
    // ==========================================

    public HorarioCancha registrarBloqueo(
            Long canchaId,
            LocalDate fecha,
            LocalTime horaInicio,
            LocalTime horaFin) {

        validarHoras(horaInicio, horaFin);

        if (fecha == null) {
            throw new RuntimeException(
                    "Debes seleccionar la fecha del bloqueo.");
        }

        if (fecha.isBefore(LocalDate.now())) {
            throw new RuntimeException(
                    "No puedes bloquear una fecha pasada.");
        }

        Cancha cancha = buscarCancha(canchaId);

        List<HorarioCancha> bloqueos =
                horarioRepository
                        .findByCanchaIdAndFechaEspecificaAndTipoAndActivoTrue(
                                canchaId,
                                fecha,
                                HorarioCancha.TipoHorario.BLOQUEO
                        );

        boolean existeCruce = bloqueos.stream().anyMatch(h ->
                horaInicio.isBefore(h.getHoraFin())
                && horaFin.isAfter(h.getHoraInicio())
        );

        if (existeCruce) {
            throw new RuntimeException(
                    "Ya existe un bloqueo que se cruza con ese horario.");
        }

        HorarioCancha bloqueo = new HorarioCancha();

        bloqueo.setCancha(cancha);
        bloqueo.setDiaSemana(null);
        bloqueo.setFechaEspecifica(fecha);
        bloqueo.setHoraInicio(horaInicio);
        bloqueo.setHoraFin(horaFin);
        bloqueo.setTipo(HorarioCancha.TipoHorario.BLOQUEO);
        bloqueo.setActivo(true);

        return horarioRepository.save(bloqueo);
    }

    // ==========================================
    // HABILITAR O DESHABILITAR HORARIO
    // ==========================================

    public HorarioCancha cambiarEstado(Long id, boolean activo) {

        HorarioCancha horario = buscarPorId(id);

        horario.setActivo(activo);

        return horarioRepository.save(horario);
    }

    // ==========================================
    // ELIMINAR HORARIO
    // ==========================================

    public void eliminarHorario(Long id) {

        HorarioCancha horario = buscarPorId(id);

        horarioRepository.delete(horario);
    }
}
