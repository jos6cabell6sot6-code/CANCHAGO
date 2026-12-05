package com.canchago.service;

import com.canchago.model.*;
import com.canchago.repository.*;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.math.BigDecimal;
import java.time.*;

@Service
public class CobroService {
    public static final ZoneId LIMA = ZoneId.of("America/Lima");
    private final ReservaRepository reservas;
    private final VentaRepository ventas;
    private final PagoRepository pagos;

    public CobroService(ReservaRepository reservas, VentaRepository ventas, PagoRepository pagos) {
        this.reservas = reservas; this.ventas = ventas; this.pagos = pagos;
    }

    @Transactional(readOnly = true)
    public Reserva consultar(Long id, Long clienteId) {
        Reserva reserva = reservas.findById(id).orElseThrow(() -> new IllegalArgumentException("Reserva no encontrada"));
        verificarCliente(reserva, clienteId);
        return reserva;
    }

    @Transactional(readOnly = true)
    public BigDecimal consumosPendientes(Long reservaId) {
        return ventas.findByReservaId(reservaId).stream()
                .filter(v -> v.getEstado() == Venta.EstadoVenta.PENDIENTE_PAGO)
                .map(Venta::getTotal).reduce(BigDecimal.ZERO, BigDecimal::add);
    }

    @Transactional
    public boolean registrar(Long id, Long clienteId, String metodo) {
        return registrar(id, clienteId, metodo, null);
    }

    @Transactional
    public boolean registrar(Long id, Long clienteId, String metodo, Usuario operador) {
        return registrar(id, clienteId, metodo, operador, null);
    }

    @Transactional(readOnly = true)
    public Revision revisarCaja(Long id, Usuario operador) {
        return revision(consultarCaja(id, operador), true);
    }

    @Transactional(readOnly = true)
    public Reserva consultarCaja(Long id, Usuario operador) {
        Reserva r = reservas.findById(id).orElseThrow(() -> new IllegalArgumentException("Reserva no encontrada."));
        operador.exigirCancha(r.getCancha().getId());
        return r;
    }

    @Transactional(readOnly = true)
    public Revision revisarCliente(Long id, Long clienteId) {
        return revision(consultar(id, clienteId), false);
    }

    private Revision revision(Reserva r, boolean enCaja) {
        BigDecimal cargos = consumosPendientes(r.getId());
        boolean soloConsumos = r.isAnulada() || r.getAsistencia() == Reserva.Asistencia.NO_ASISTIO;
        return new Revision(r.getId(), r.getCancha().getNombre(), r.getFechaReserva().toString(),
                r.getHoraInicio() + "–" + r.getHoraFin(), r.getNombreCliente(), r.getMontoTotal(), cargos, r.getAbonado(),
                (r.isActiva() && !soloConsumos) || (enCaja && soloConsumos),
                r.isConAbono() || soloConsumos ? BigDecimal.ZERO : r.getAdelantoMinimo(), soloConsumos);
    }

    public record Revision(Long id, String cancha, String fecha, String horario, String cliente,
                           BigDecimal alquiler, BigDecimal consumos, BigDecimal abonado, boolean activa, BigDecimal adelanto,
                           boolean soloConsumos) {
        public Long getId() { return id; }
        public String getCancha() { return cancha; }
        public String getFecha() { return fecha; }
        public String getHorario() { return horario; }
        public String getCliente() { return cliente; }
        public BigDecimal getAlquiler() { return alquiler; }
        public BigDecimal getConsumos() { return consumos; }
        public BigDecimal getAbonado() { return abonado; }
        public BigDecimal getTotal() { return soloConsumos ? consumos : alquiler.subtract(abonado).max(BigDecimal.ZERO).add(consumos); }
        public boolean isSoloConsumos() { return soloConsumos; }
        public BigDecimal getAdelanto() { return adelanto; }
        public boolean isPuedeAbonar() { return isPuedeCobrar() && adelanto.signum() > 0 && adelanto.compareTo(getTotal()) < 0; }
        public boolean isPuedeCobrar() { return activa && getTotal().signum() > 0; }
    }

    @Transactional
    public boolean registrar(Long id, Long clienteId, String metodo, Usuario operador, BigDecimal totalRevisado) {
        return registrar(id, clienteId, metodo, operador, totalRevisado, false, null);
    }

    @Transactional
    public boolean registrar(Long id, Long clienteId, String metodo, Usuario operador, BigDecimal totalRevisado,
                            boolean adelanto, String clave) {
        return registrar(id, clienteId, metodo, operador, totalRevisado, adelanto, clave, null);
    }

    @Transactional
    public void elegirComprobante(Long id, Long clienteId, Reserva.TipoComprobante tipo) {
        var reserva = reservas.bloquear(id).orElseThrow(() -> new IllegalArgumentException("Reserva no encontrada"));
        verificarCliente(reserva, clienteId);
        reserva.elegirComprobante(tipo);
    }

    @Transactional
    public boolean registrar(Long id, Long clienteId, String metodo, Usuario operador, BigDecimal totalRevisado,
                            boolean adelanto, String clave, Reserva.TipoComprobante tipo) {
        Reserva r = reservas.bloquear(id).orElseThrow(() -> new IllegalArgumentException("Reserva no encontrada"));
        if (clienteId != null) verificarCliente(r, clienteId);
        if (operador != null) operador.exigirCancha(r.getCancha().getId());
        if (clave != null) {
            if (!java.util.UUID.fromString(clave).toString().equals(clave)) throw new IllegalArgumentException("Actualiza la revisión de pago.");
            var anterior = pagos.findByClaveCobro(clave).orElse(null);
            if (anterior != null) {
                if (id.equals(anterior.getReserva().getId())) return false;
                throw new IllegalArgumentException("La referencia de esta operación no es válida.");
            }
        }
        boolean soloConsumos = r.isAnulada() || r.getAsistencia() == Reserva.Asistencia.NO_ASISTIO;
        if (r.isVencida() || (soloConsumos && (operador == null || adelanto)))
            throw new IllegalArgumentException("La reserva venció, fue anulada o está marcada como inasistencia.");
        var pendientes = ventas.findByReservaId(id).stream()
                .filter(v -> v.getEstado() == Venta.EstadoVenta.PENDIENTE_PAGO).toList();
        BigDecimal cargos = pendientes.stream().map(Venta::getTotal).reduce(BigDecimal.ZERO, BigDecimal::add);
        BigDecimal total = soloConsumos ? cargos : r.getSaldoAlquiler().add(cargos);
        if (total.signum() == 0) return false;
        if (totalRevisado != null && total.compareTo(totalRevisado) != 0) {
            throw new IllegalArgumentException("El importe cambió. Revisa el nuevo total antes de confirmar.");
        }
        BigDecimal importe = adelanto ? r.getAdelantoMinimo() : total;
        if (adelanto && (r.isConAbono() || importe.signum() <= 0 || importe.compareTo(total) >= 0))
            throw new IllegalArgumentException("El adelanto no está disponible. Revisa el saldo actual.");
        if (tipo != null) r.elegirComprobante(tipo);
        LocalDateTime ahora = LocalDateTime.now(LIMA);
        Pago pago = new Pago();
        pago.setReserva(r); pago.setMonto(importe); pago.setMetodoPago(metodo);
        pago.setClaveCobro(clave);
        if (clave != null) pago.setReferencia((operador == null ? "SIM-" : "CAJA-") + clave);
        pago.setFechaPago(ahora); pago.setEstado(Pago.EstadoPago.COMPLETADO);
        pago.setOperador(operador);
        pagos.save(pago);
        r.getPagos().add(pago);
        if (!adelanto) for (Venta v : pendientes) {
            v.setPago(pago); v.setFechaCobro(ahora); v.setEstado(Venta.EstadoVenta.PAGADA);
        }
        if (r.getEstado() == Reserva.EstadoReserva.PENDIENTE) r.setEstado(Reserva.EstadoReserva.CONFIRMADA);
        r.setVenceEn(null);
        r.registrarEvento((soloConsumos ? "Liquidación de consumos" : adelanto ? "Adelanto" : "Cobro de saldo") + " de S/ " + importe
                + (operador == null ? " · simulación web" : " · caja · operador #" + operador.getId()));
        return true;
    }

    private void verificarCliente(Reserva r, Long id) {
        if (r.isPresencial() || id == null || !id.equals(r.getUsuario().getId())) {
            throw new IllegalArgumentException("Reserva no disponible para esta cuenta");
        }
    }
}
