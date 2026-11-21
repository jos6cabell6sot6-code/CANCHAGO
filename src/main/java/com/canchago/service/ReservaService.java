
package com.canchago.service;

import java.math.BigDecimal;
import java.math.RoundingMode;
import java.time.LocalDate;
import java.time.LocalDateTime;
import java.time.LocalTime;
import java.time.temporal.ChronoUnit;
import java.util.List;
import java.util.Optional;

import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Isolation;
import org.springframework.transaction.annotation.Transactional;

import com.canchago.dto.ReservaDTO;
import com.canchago.model.Cancha;
import com.canchago.model.HorarioCancha;
import com.canchago.model.Reserva;
import com.canchago.model.Usuario;
import com.canchago.repository.HorarioCanchaRepository;
import com.canchago.repository.ReservaRepository;

@Service
public class ReservaService {

    private final ReservaRepository reservaRepository;
    private final HorarioCanchaRepository horarioRepository;
    private final CanchaService canchaService;
    private final UsuarioService usuarioService;

    public ReservaService(
            ReservaRepository reservaRepository,
            HorarioCanchaRepository horarioRepository,
            CanchaService canchaService,
            UsuarioService usuarioService) {

        this.reservaRepository = reservaRepository;
        this.horarioRepository = horarioRepository;
        this.canchaService = canchaService;
        this.usuarioService = usuarioService;
    }

    // ==========================================
    // LISTAR TODAS LAS RESERVAS
    // ==========================================

    public List<Reserva> listarTodas() {
        return reservaRepository.findAll();
    }

    // ==========================================
    // LISTAR RESERVAS POR USUARIO
    // ==========================================

    public List<Reserva> listarPorUsuario(Long usuarioId) {
        return reservaRepository.findByUsuarioId(usuarioId);
    }

    // ==========================================
    // BUSCAR RESERVA POR ID
    // ==========================================

    public Optional<Reserva> buscarPorId(Long id) {
        return reservaRepository.findById(id);
    }

    // ==========================================
    // CONSULTAR RESERVAS POR CANCHA Y FECHA
    // ==========================================

    public List<Reserva> listarPorCanchaYFecha(
            Long canchaId,
            LocalDate fecha) {

        return reservaRepository.findByCanchaIdAndFechaReserva(
                canchaId,
                fecha
        );
    }

    // ==========================================
    // VALIDAR HORARIO DE ATENCIÓN DE LA CANCHA
    // ==========================================

    private void validarHorarioAtencion(
            Long canchaId,
            LocalDate fecha,
            LocalTime inicio,
            LocalTime fin) {

        var diaSemana = fecha.getDayOfWeek();

        boolean horarioPermitido =
                horarioRepository.existeHorarioQueCubre(
                        canchaId,
                        diaSemana,
                        inicio,
                        fin,
                        HorarioCancha.TipoHorario.REGULAR
                );

        if (!horarioPermitido) {
            throw new RuntimeException(
                    "La cancha no tiene atención en ese horario. "
                    + "Selecciona un horario dentro de su disponibilidad."
            );
        }

        boolean horarioBloqueado =
                horarioRepository.existeCruceBloqueo(
                        canchaId,
                        fecha,
                        inicio,
                        fin,
                        HorarioCancha.TipoHorario.BLOQUEO
                );

        if (horarioBloqueado) {
            throw new RuntimeException(
                    "El horario seleccionado está bloqueado por mantenimiento "
                    + "u otro motivo. Selecciona otro horario."
            );
        }
    }

    // ==========================================
    // CREAR RESERVA
    // ==========================================

    @Transactional(isolation = Isolation.SERIALIZABLE)
    public Reserva crearReserva(
            Long usuarioId,
            ReservaDTO reservaDTO) {

        // 1. Validar datos obligatorios.

        if (reservaDTO == null
                || reservaDTO.getCanchaId() == null
                || reservaDTO.getFechaReserva() == null
                || reservaDTO.getHoraInicio() == null
                || reservaDTO.getHoraFin() == null) {

            throw new RuntimeException(
                    "Debes completar la cancha, fecha y horario."
            );
        }

        // 2. Obtener datos enviados por el formulario.

        LocalDate fecha = reservaDTO.getFechaReserva();
        LocalTime inicio = reservaDTO.getHoraInicio();
        LocalTime fin = reservaDTO.getHoraFin();

        // 3. Capturar fecha y hora actual una sola vez.

        LocalDateTime ahora = LocalDateTime.now();

        LocalDate fechaActual = ahora.toLocalDate();
        LocalTime horaActual = ahora.toLocalTime();

        // 4. Diagnóstico temporal en consola.

        System.out.println("\n========== DIAGNÓSTICO DE RESERVA ==========");
        System.out.println("Fecha recibida: " + fecha);
        System.out.println("Fecha del servidor: " + fechaActual);
        System.out.println("Hora de inicio recibida: " + inicio);
        System.out.println("Hora actual del servidor: " + horaActual);
        System.out.println("Hora de fin recibida: " + fin);
        System.out.println("Zona horaria: "
                + java.time.ZoneId.systemDefault());
        System.out.println("============================================\n");

        // 5. Validar orden de horarios.

        if (!inicio.isBefore(fin)) {
            throw new RuntimeException(
                    "La hora de inicio debe ser anterior a la hora de fin."
            );
        }

        // 6. Validar que la fecha no sea pasada.

        if (fecha.isBefore(fechaActual)) {
            throw new RuntimeException(
                    "No puedes reservar en una fecha pasada."
            );
        }

        // 7. Validar que el horario no haya comenzado.
        // Esta condición solamente se aplica si la reserva es para hoy.

        if (fecha.equals(fechaActual)
                && !inicio.isAfter(horaActual)) {

            throw new RuntimeException(
                    "No puedes reservar un horario que ya ha comenzado. "
                    + "Selecciona una hora posterior a la hora actual."
            );
        }

        // 8. Buscar cancha.

        Cancha cancha = canchaService.buscarPorId(
                reservaDTO.getCanchaId()
        ).orElseThrow(() ->
                new RuntimeException("Cancha no encontrada.")
        );

        // 9. Validar horario de atención y bloqueos.

        validarHorarioAtencion(
                cancha.getId(),
                fecha,
                inicio,
                fin
        );

        // 10. Comprobar que no exista otra reserva en ese horario.

        boolean existe = reservaRepository.existsOverlappingReserva(
                cancha.getId(),
                fecha,
                inicio,
                fin,
                Reserva.EstadoReserva.ANULADA
        );

        if (existe) {
            throw new RuntimeException(
                    "¡Horario no disponible! Otro usuario ya reservó "
                    + "este horario. Selecciona otro."
            );
        }

        // 11. Buscar usuario.

        Usuario usuario = usuarioService.buscarPorId(usuarioId)
                .orElseThrow(() ->
                        new RuntimeException("Usuario no encontrado.")
                );

        // 12. Calcular duración en minutos.

        long minutos = ChronoUnit.MINUTES.between(inicio, fin);

        BigDecimal horas = BigDecimal.valueOf(minutos)
                .divide(
                        BigDecimal.valueOf(60),
                        2,
                        RoundingMode.HALF_UP
                );

        // 13. Validar precio de cancha.

        if (cancha.getPrecioHora() == null) {
            throw new RuntimeException(
                    "La cancha no tiene un precio por hora configurado."
            );
        }

        // 14. Calcular monto total.

        BigDecimal montoTotal = cancha.getPrecioHora()
                .multiply(horas)
                .setScale(2, RoundingMode.HALF_UP);

        // 15. Crear reserva.

        Reserva reserva = new Reserva();

        reserva.setUsuario(usuario);
        reserva.setCancha(cancha);
        reserva.setFechaReserva(fecha);
        reserva.setHoraInicio(inicio);
        reserva.setHoraFin(fin);
        reserva.setMontoTotal(montoTotal);
        reserva.setEstado(Reserva.EstadoReserva.PENDIENTE);

        // 16. Guardar reserva.

        return reservaRepository.save(reserva);
    }

    // ==========================================
    // ACTUALIZAR ESTADO DE UNA RESERVA
    // ==========================================

    @Transactional(isolation = Isolation.SERIALIZABLE)
    public Reserva actualizarEstado(
            Long id,
            Reserva.EstadoReserva nuevoEstado) {

        if (nuevoEstado == null) {
            throw new RuntimeException("Estado no válido.");
        }

        Reserva reserva = reservaRepository.findById(id)
                .orElseThrow(() ->
                        new RuntimeException("Reserva no encontrada.")
                );

        if (nuevoEstado != Reserva.EstadoReserva.ANULADA) {

            boolean existe = reservaRepository
                    .existsOverlappingReservaExcludingId(
                            reserva.getCancha().getId(),
                            reserva.getFechaReserva(),
                            reserva.getHoraInicio(),
                            reserva.getHoraFin(),
                            reserva.getId(),
                            Reserva.EstadoReserva.ANULADA
                    );

            if (existe) {
                throw new RuntimeException(
                        "No se puede activar esta reserva porque "
                        + "el horario ya está ocupado."
                );
            }
        }

        reserva.setEstado(nuevoEstado);

        return reservaRepository.save(reserva);
    }

    // ==========================================
    // ANULAR RESERVA
    // ==========================================

    @Transactional
    public void anularReserva(Long id) {

        Reserva reserva = reservaRepository.findById(id)
                .orElseThrow(() ->
                        new RuntimeException("Reserva no encontrada.")
                );

        reserva.setEstado(Reserva.EstadoReserva.ANULADA);

        reservaRepository.save(reserva);
    }

    // ==========================================
    // ANULAR RESERVA DEL USUARIO AUTENTICADO
    // ==========================================

    @Transactional
    public void anularReservaDeUsuario(
            Long reservaId,
            Long usuarioId) {

        Reserva reserva = reservaRepository.findById(reservaId)
                .orElseThrow(() ->
                        new RuntimeException("Reserva no encontrada.")
                );

        if (reserva.getUsuario() == null
                || !reserva.getUsuario().getId().equals(usuarioId)) {

            throw new RuntimeException(
                    "No tienes permiso para anular esta reserva."
            );
        }

        if (reserva.getEstado() == Reserva.EstadoReserva.ANULADA) {
            throw new RuntimeException(
                    "Esta reserva ya se encuentra anulada."
            );
        }

        reserva.setEstado(Reserva.EstadoReserva.ANULADA);

        reservaRepository.save(reserva);
    }
}
