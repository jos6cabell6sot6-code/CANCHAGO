package com.canchago.factura.controller;

import org.springframework.http.HttpHeaders;
import org.springframework.http.MediaType;
import org.springframework.http.ResponseEntity;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestMapping;

import com.canchago.factura.model.DetalleFactura;
import com.canchago.factura.model.Factura;
import com.canchago.factura.service.DetalleFacturaService;
import com.canchago.factura.service.FacturaService;
import com.canchago.factura.service.PdfService;
import com.canchago.model.Reserva;
import com.canchago.service.ReservaService;

@Controller
@RequestMapping("/admin/facturas")
public class FacturaController {

    private final FacturaService facturaService;
    private final ReservaService reservaService;
    private final DetalleFacturaService detalleFacturaService;
    private final PdfService pdfService;

    public FacturaController(
            FacturaService facturaService,
            ReservaService reservaService,
            DetalleFacturaService detalleFacturaService,
            PdfService pdfService) {

        this.facturaService = facturaService;
        this.reservaService = reservaService;
        this.detalleFacturaService = detalleFacturaService;
        this.pdfService = pdfService;
    }

    // ============================
    // LISTAR FACTURAS
    // ============================
    @GetMapping
    public String listarFacturas(Model model) {

        model.addAttribute(
                "facturas",
                facturaService.listarFacturas()
        );

        return "admin/facturas";
    }

    // ============================
    // GENERAR FACTURA
    // ============================
    @GetMapping("/generar/{idReserva}")
    public String generarFactura(@PathVariable Long idReserva) {

        Reserva reserva = reservaService.buscarPorId(idReserva)
                .orElseThrow(() ->
                        new RuntimeException("Reserva no encontrada"));

        Factura factura = new Factura();

        // 🔴 IMPORTANTE
        factura.setTipoComprobante("FACTURA");

        factura.setReserva(reserva);

        factura.setNumero(
                facturaService.generarNumeroFactura()
        );

        factura.setCodigoVerificacion(
                facturaService.generarCodigoVerificacion()
        );

        factura.setCliente(
                reserva.getUsuario().getNombreCompleto()
        );

        factura.setDniRuc(
                reserva.getUsuario().getDni()
        );

        factura.setSubtotal(
                reserva.getMontoTotal()
        );

        factura.setIgv(
                reserva.getMontoTotal()
                        .multiply(new java.math.BigDecimal("0.18"))
        );

        factura.setTotal(
                reserva.getMontoTotal()
                        .multiply(new java.math.BigDecimal("1.18"))
        );

        // Guardar factura
        factura = facturaService.guardar(factura);

        // ============================
        // DETALLE DE FACTURA
        // ============================
        DetalleFactura detalle = new DetalleFactura();

        detalle.setFactura(factura);

        detalle.setDescripcion(
                "Reserva de " + reserva.getCancha().getNombre()
        );

        detalle.setCantidad(1);

        detalle.setPrecio(
                reserva.getMontoTotal()
        );

        detalle.setImporte(
                reserva.getMontoTotal()
        );

        detalleFacturaService.guardar(detalle);

        return "redirect:/admin/facturas/pdf/" + factura.getId();
    }

    // ============================
    // GENERAR BOLETA
    // ============================
    @GetMapping("/boleta/{idReserva}")
    public String generarBoleta(@PathVariable Long idReserva) {

        Reserva reserva = reservaService.buscarPorId(idReserva)
                .orElseThrow(() ->
                        new RuntimeException("Reserva no encontrada"));

        Factura boleta = new Factura();

        // 🔴 IMPORTANTE
        boleta.setTipoComprobante("BOLETA");

        boleta.setReserva(reserva);

        long cantidad =
                facturaService.listarFacturas().size() + 1;

        boleta.setNumero(
                String.format("B001-%06d", cantidad)
        );

        boleta.setCodigoVerificacion(
                facturaService.generarCodigoVerificacion()
        );

        boleta.setCliente(
                reserva.getUsuario().getNombreCompleto()
        );

        boleta.setDniRuc(
                reserva.getUsuario().getDni()
        );

        boleta.setSubtotal(
                reserva.getMontoTotal()
        );

        // La boleta no muestra IGV separado
        boleta.setIgv(java.math.BigDecimal.ZERO);

        // Total de la boleta
        boleta.setTotal(
                reserva.getMontoTotal()
        );

        // Guardar boleta
        boleta = facturaService.guardar(boleta);

        // ============================
        // DETALLE DE BOLETA
        // ============================
        DetalleFactura detalle = new DetalleFactura();

        detalle.setFactura(boleta);

        detalle.setDescripcion(
                "Reserva de " +
                        reserva.getCancha().getNombre()
        );

        detalle.setCantidad(1);

        detalle.setPrecio(
                reserva.getMontoTotal()
        );

        detalle.setImporte(
                reserva.getMontoTotal()
        );

        detalleFacturaService.guardar(detalle);

        return "redirect:/admin/facturas/pdf/" + boleta.getId();
    }

    // ============================
    // DESCARGAR PDF
    // ============================
    @GetMapping("/pdf/{id}")
    public ResponseEntity<byte[]> descargarFactura(
            @PathVariable Integer id) throws Exception {

        Factura factura = facturaService.buscarPorId(id)
                .orElseThrow(() ->
                        new RuntimeException("Factura no encontrada"));

        byte[] pdf = pdfService.generarPDF(factura);

        return ResponseEntity.ok()
                .header(
                        HttpHeaders.CONTENT_DISPOSITION,
                        "attachment; filename=" +
                                factura.getNumero() + ".pdf"
                )
                .contentType(MediaType.APPLICATION_PDF)
                .body(pdf);
    }
}