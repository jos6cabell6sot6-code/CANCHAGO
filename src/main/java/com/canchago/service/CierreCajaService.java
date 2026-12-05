package com.canchago.service;

import com.canchago.model.*;
import com.canchago.repository.*;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import java.math.*;
import java.time.*;
import java.util.*;

@Service
public class CierreCajaService {
    private final PagoRepository pagos;
    private final VentaRepository ventas;
    private final UsuarioRepository usuarios;
    private final CierreCajaRepository cierres;

    public CierreCajaService(PagoRepository pagos, VentaRepository ventas, UsuarioRepository usuarios, CierreCajaRepository cierres) {
        this.pagos = pagos; this.ventas = ventas; this.usuarios = usuarios; this.cierres = cierres;
    }

    @Transactional(readOnly = true)
    public Resumen resumen(Long operador, LocalDate fecha) {
        var cierre = cierres.findByOperadorIdAndFechaTurno(operador, fecha).orElse(null);
        var registrado = calcular(operador, fecha);
        return new Resumen(registrado, cierre);
    }

    @Transactional
    public void guardar(Long operador, LocalDate fecha, Map<MetodoCaja, BigDecimal> declarados) {
        if (fecha.isAfter(LocalDate.now(CobroService.LIMA))) {
            throw new IllegalArgumentException("No puedes cerrar una fecha futura.");
        }
        if (cierres.existsByOperadorIdAndFechaTurno(operador, fecha)) {
            throw new IllegalArgumentException("Ya hay un cierre guardado para este día.");
        }
        Usuario usuario = usuarios.findById(operador)
                .filter(u -> Boolean.TRUE.equals(u.getActivo()) && u.getRol() == Usuario.RolUsuario.CAJERO)
                .orElseThrow(() -> new IllegalArgumentException("La cuenta no está habilitada para operar en caja."));
        var registrado = calcular(operador, fecha);
        List<CierreCaja.Detalle> detalles = new ArrayList<>();
        for (MetodoCaja metodo : MetodoCaja.values()) {
            BigDecimal valor = declarados.get(metodo);
            if (valor == null || valor.signum() < 0 || valor.scale() > 2 || valor.compareTo(new BigDecimal("9999999999.99")) > 0) {
                throw new IllegalArgumentException("Ingresa importes válidos, no negativos y con hasta dos decimales.");
            }
            detalles.add(new CierreCaja.Detalle(metodo, registrado.importes().get(metodo), valor.setScale(2, RoundingMode.UNNECESSARY)));
        }
        cierres.saveAndFlush(new CierreCaja(usuario, fecha, LocalDateTime.now(CobroService.LIMA), registrado.sinMedio(), detalles));
    }

    private Registro calcular(Long id, LocalDate fecha) {
        var desde = fecha.atStartOfDay();
        var hasta = fecha.plusDays(1).atStartOfDay();
        var montos = new EnumMap<MetodoCaja, BigDecimal>(MetodoCaja.class);
        for (var m : MetodoCaja.values()) montos.put(m, BigDecimal.ZERO);
        BigDecimal sinMedio = BigDecimal.ZERO;
        for (var p : pagos.findByEstadoAndFechaPagoGreaterThanEqualAndFechaPagoLessThan(Pago.EstadoPago.COMPLETADO, desde, hasta)) {
            if (p.getOperador() == null || !id.equals(p.getOperador().getId())) continue;
            MetodoCaja medio;
            try { medio = MetodoCaja.exigir(p.getMetodoPago()); }
            catch (IllegalArgumentException e) { sinMedio = sinMedio.add(p.getMonto()); continue; }
            montos.merge(medio, p.getMonto(), BigDecimal::add);
        }
        for (var v : ventas.findByFechaCobroGreaterThanEqualAndFechaCobroLessThan(desde, hasta)) {
            if (v.getModalidad() != Venta.ModalidadVenta.DIRECTA || v.getEstado() != Venta.EstadoVenta.PAGADA || v.getPago() != null
                    || v.getOperador() == null || !id.equals(v.getOperador().getId())) continue;
            if (v.getMetodoCaja() == null) sinMedio = sinMedio.add(v.getTotal());
            else montos.merge(v.getMetodoCaja(), v.getTotal(), BigDecimal::add);
        }
        return new Registro(montos, sinMedio);
    }

    public record Registro(Map<MetodoCaja, BigDecimal> importes, BigDecimal sinMedio) {}
    public record Resumen(Registro registro, CierreCaja cierre) {
        public BigDecimal getSinMedio() { return registro.sinMedio(); }
        public CierreCaja getCierre() { return cierre; }
        public List<CierreCaja.Detalle> getFilas() {
            return cierre == null
                    ? registro.importes().entrySet().stream().map(e -> new CierreCaja.Detalle(e.getKey(), e.getValue(), BigDecimal.ZERO)).toList()
                    : cierre.getDetalles();
        }
        public boolean isDesactualizado() {
            return cierre != null && (cierre.getSinMedio().compareTo(registro.sinMedio()) != 0
                    || cierre.getDetalles().stream().anyMatch(d -> d.getRegistrado().compareTo(registro.importes().get(d.getMetodo())) != 0));
        }
    }
}
