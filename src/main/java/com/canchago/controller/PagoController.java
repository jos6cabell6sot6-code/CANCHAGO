package com.canchago.controller;

import com.canchago.service.CobroService;
import com.canchago.model.Reserva;
import jakarta.servlet.http.HttpSession;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.http.HttpStatus;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.server.ResponseStatusException;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;
import java.math.BigDecimal;
import java.util.UUID;
import java.io.ByteArrayOutputStream;
import com.lowagie.text.Document;
import com.lowagie.text.Paragraph;
import com.lowagie.text.pdf.PdfWriter;
import org.springframework.http.ResponseEntity;
import org.springframework.http.MediaType;
import org.springframework.http.HttpHeaders;

@Controller
public class PagoController {
    private final CobroService cobros;
    private final boolean demo;

    public PagoController(CobroService cobros, @Value("${canchago.demo:false}") boolean demo) {
        this.cobros = cobros; this.demo = demo;
    }

    @GetMapping("/pago/{reservaId}")
    public String mostrarPago(@PathVariable Long reservaId, HttpSession sesion, Model model) {
        try {
            var reserva = cobros.consultar(reservaId, (Long) sesion.getAttribute("usuarioId"));
            model.addAttribute("reserva", reserva);
            model.addAttribute("revision", cobros.revisarCliente(reservaId, (Long) sesion.getAttribute("usuarioId")));
            model.addAttribute("clave", UUID.randomUUID().toString());
            model.addAttribute("demo", demo);
            var primerPago = reserva.getPagos().stream()
                    .filter(p -> p.getEstado() == com.canchago.model.Pago.EstadoPago.COMPLETADO).findFirst();
            model.addAttribute("ticketDisponible", primerPago.filter(p -> p.getMonto().compareTo(reserva.getMontoTotal()) < 0).isPresent());
            return "pago";
        } catch (IllegalArgumentException e) {
            throw new ResponseStatusException(HttpStatus.NOT_FOUND, "Reserva no disponible");
        }
    }

    @PostMapping("/pago/procesar")
    public String procesarPago(@RequestParam Long reservaId, @RequestParam BigDecimal totalRevisado,
                               @RequestParam String clave, @RequestParam(defaultValue = "false") boolean adelanto,
                               @RequestParam Reserva.TipoComprobante tipoComprobante, @RequestParam String medio,
                               HttpSession sesion, RedirectAttributes flash) {
        Long cliente = (Long) sesion.getAttribute("usuarioId");
        if (!demo || cliente == null) throw new ResponseStatusException(HttpStatus.FORBIDDEN);
        try {
            if (!java.util.Set.of("TARJETA", "YAPE", "PLIN", "TRANSFERENCIA").contains(medio))
                throw new IllegalArgumentException("Elige una forma de pago válida.");
            boolean registrado = cobros.registrar(reservaId, cliente, "DEMO-" + medio, null, totalRevisado, adelanto, clave, tipoComprobante);
            flash.addFlashAttribute("success", registrado ? "Pago simulado registrado" : "Esta reserva ya tiene un cobro");
        } catch (IllegalArgumentException e) {
            flash.addFlashAttribute("error", e.getMessage());
        }
        return "redirect:/pago/" + reservaId;
    }

    @PostMapping("/pago/comprobante")
    public String guardarComprobante(@RequestParam Long reservaId, @RequestParam Reserva.TipoComprobante tipoComprobante,
                                     HttpSession sesion, RedirectAttributes flash) {
        var cliente = (Long) sesion.getAttribute("usuarioId");
        consultarTitular(reservaId, cliente);
        try {
            cobros.elegirComprobante(reservaId, cliente, tipoComprobante);
            flash.addFlashAttribute("success", "Preferencia guardada.");
        } catch (IllegalArgumentException e) {
            flash.addFlashAttribute("error", e.getMessage());
        }
        return "redirect:/pago/" + reservaId;
    }

    @GetMapping("/pago/{reservaId}/documento")
    @org.springframework.transaction.annotation.Transactional(readOnly = true)
    public ResponseEntity<byte[]> documento(@PathVariable Long reservaId, @RequestParam String tipo, HttpSession sesion)
            throws com.lowagie.text.DocumentException {
        var clienteId = (Long) sesion.getAttribute("usuarioId");
        var reserva = consultarTitular(reservaId, clienteId);
        boolean ticket = "ticket".equals(tipo);
        boolean fiscalDemo = demo && reserva.getTipoComprobante() != null
                && tipo.equals(reserva.getTipoComprobante().name().toLowerCase(java.util.Locale.ROOT));
        var confirmados = reserva.getPagos().stream()
                .filter(p -> p.getEstado() == com.canchago.model.Pago.EstadoPago.COMPLETADO).toList();
        if ((ticket && (confirmados.isEmpty() || confirmados.get(0).getMonto().compareTo(reserva.getMontoTotal()) >= 0))
                || (!ticket && (!fiscalDemo || !reserva.isActiva() || reserva.getAsistencia() == com.canchago.model.Reserva.Asistencia.NO_ASISTIO
                    || !reserva.isCobrada() || cobros.consumosPendientes(reservaId).signum() != 0 || confirmados.isEmpty()))) {
            throw new ResponseStatusException(HttpStatus.NOT_FOUND, "Documento no disponible");
        }
        var bytes = new ByteArrayOutputStream();
        Document pdf = new Document();
        PdfWriter.getInstance(pdf, bytes);
        pdf.open();
        pdf.add(new Paragraph(ticket ? "CanchaGO | Ticket interno de adelanto" : "CanchaGO | " + tipo.toUpperCase(java.util.Locale.ROOT) + " DEMO"));
        pdf.add(new Paragraph("Sin validez tributaria. No es un comprobante electrónico emitido."));
        pdf.add(new Paragraph("Reserva #" + reservaId + " | " + reserva.getEstadoVisible()));
        pdf.add(new Paragraph("Titular: " + reserva.getNombreCliente()));
        pdf.add(new Paragraph("Cancha: " + reserva.getCancha().getNombre() + " | " + reserva.getFechaReserva()
                + " | " + reserva.getHoraInicio() + " a " + reserva.getHoraFin()));
        for (var pago : ticket ? java.util.List.of(confirmados.get(0)) : confirmados) {
            pdf.add(new Paragraph("Pago #" + pago.getId() + " | " + pago.getFechaPago().withNano(0)
                    + " | " + pago.getMetodoPago() + " | S/ " + pago.getMonto()));
        }
        pdf.close();
        return ResponseEntity.ok().contentType(MediaType.APPLICATION_PDF)
                .header(HttpHeaders.CACHE_CONTROL, "no-store")
                .header(HttpHeaders.CONTENT_DISPOSITION, "inline; filename=\"canchago-" + reservaId + "-" + tipo + ".pdf\"")
                .body(bytes.toByteArray());
    }

    private com.canchago.model.Reserva consultarTitular(Long id, Long cliente) {
        try { return cobros.consultar(id, cliente); }
        catch (IllegalArgumentException e) { throw new ResponseStatusException(HttpStatus.NOT_FOUND, "Reserva no disponible"); }
    }
}
