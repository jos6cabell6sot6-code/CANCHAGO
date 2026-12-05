package com.canchago.controller;

import com.canchago.model.Venta;
import com.canchago.model.MetodoCaja;
import com.canchago.repository.VentaRepository;
import com.canchago.repository.UsuarioRepository;
import jakarta.servlet.http.HttpSession;
import com.canchago.service.CajaService;
import com.canchago.service.CobroService;
import com.lowagie.text.*;
import com.lowagie.text.pdf.PdfWriter;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.format.annotation.DateTimeFormat;
import org.springframework.http.*;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.method.annotation.MethodArgumentTypeMismatchException;
import org.springframework.web.server.ResponseStatusException;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;
import java.io.ByteArrayOutputStream;
import java.time.LocalDate;
import java.math.BigDecimal;
import java.util.Set;

@Controller
@RequestMapping("/admin/ventas")
public class VentasController {
    private final CajaService caja;
    private final VentaRepository ventas;
    private final CobroService cobros;
    private final UsuarioRepository usuarios;
    private final boolean demo;

    public VentasController(CajaService caja, VentaRepository ventas, CobroService cobros, UsuarioRepository usuarios,
                            @Value("${canchago.demo:false}") boolean demo) {
        this.caja = caja; this.ventas = ventas; this.cobros = cobros; this.usuarios = usuarios; this.demo = demo;
    }

    @GetMapping
    public String listado(@RequestParam(required = false) @DateTimeFormat(iso = DateTimeFormat.ISO.DATE) LocalDate fecha,
                          Model modelo, HttpSession sesion) {
        var operador = operador(sesion);
        if (operador == null) return "redirect:/login";
        LocalDate dia = fecha == null ? LocalDate.now(CobroService.LIMA) : fecha;
        modelo.addAttribute("fecha", dia.toString());
        modelo.addAttribute("ventas", caja.listar(dia, operador));
        modelo.addAttribute("caja", caja.resumen(dia, operador));
        modelo.addAttribute("esCajero", operador.getRol() == com.canchago.model.Usuario.RolUsuario.CAJERO);
        modelo.addAttribute("demo", demo);
        return "admin/ventas";
    }

    @PostMapping("/reservas/{id}/cobrar")
    public String cobrar(@PathVariable Long id, @RequestParam String metodo, @RequestParam BigDecimal totalRevisado,
                         @RequestParam(defaultValue = "false") boolean adelanto, @RequestParam String clave,
                         @RequestParam(required = false) @DateTimeFormat(iso = DateTimeFormat.ISO.DATE) LocalDate fechaAgenda,
                         @RequestParam(required = false) Long canchaAgenda, HttpSession sesion, RedirectAttributes flash) {
        if (!(sesion.getAttribute("usuarioId") instanceof Long operadorId)) return "redirect:/login";
        boolean desdeAgenda = fechaAgenda != null;
        try {
            boolean nuevo = cobros.registrar(id, null, MetodoCaja.exigir(metodo).name(),
                    usuarios.getReferenceById(operadorId), totalRevisado, adelanto, clave);
            flash.addFlashAttribute(desdeAgenda ? "mensajeAgenda" : "mensaje", nuevo ? "Cobro registrado" : "La reserva ya estaba cobrada");
        } catch (IllegalArgumentException e) {
            flash.addFlashAttribute("errorRevision", e.getMessage());
            if (desdeAgenda) flash.addAttribute("fechaAgenda", fechaAgenda.toString());
            if (canchaAgenda != null) flash.addAttribute("canchaAgenda", canchaAgenda);
            return "redirect:/admin/ventas/reservas/" + id + "/revisar";
        }
        if (desdeAgenda) {
            flash.addAttribute("fecha", fechaAgenda.toString());
            if (canchaAgenda != null) flash.addAttribute("canchaId", canchaAgenda);
            return "redirect:/admin/agenda";
        }
        return "redirect:/admin/ventas/reservas/" + id + "/revisar";
    }

    @GetMapping("/reservas/{id}/revisar")
    public String revisar(@PathVariable Long id,
                          @RequestParam(required = false) @DateTimeFormat(iso = DateTimeFormat.ISO.DATE) LocalDate fechaAgenda,
                          @RequestParam(required = false) Long canchaAgenda, Model modelo, RedirectAttributes flash, HttpSession sesion) {
        var operador = operador(sesion);
        if (operador == null) return "redirect:/login";
        try {
            modelo.addAttribute("revision", cobros.revisarCaja(id, operador));
            modelo.addAttribute("detalleReserva", cobros.consultarCaja(id, operador));
            modelo.addAttribute("clave", java.util.UUID.randomUUID().toString());
        } catch (IllegalArgumentException e) {
            if (fechaAgenda != null) {
                flash.addAttribute("fecha", fechaAgenda.toString());
                if (canchaAgenda != null) flash.addAttribute("canchaId", canchaAgenda);
                flash.addFlashAttribute("errorAgenda", e.getMessage());
                return "redirect:/admin/agenda";
            }
            flash.addFlashAttribute("mensaje", e.getMessage());
            return "redirect:/admin/ventas";
        }
        modelo.addAttribute("fechaAgenda", fechaAgenda == null ? null : fechaAgenda.toString());
        modelo.addAttribute("canchaAgenda", canchaAgenda);
        modelo.addAttribute("metodos", MetodoCaja.values());
        modelo.addAttribute("demo", demo);
        return "admin/revisar-cobro";
    }

    @ExceptionHandler(MethodArgumentTypeMismatchException.class)
    public String parametroInvalido(MethodArgumentTypeMismatchException e, RedirectAttributes flash) {
        if ("fechaAgenda".equals(e.getName())) {
            flash.addFlashAttribute("errorAgenda", "La fecha de la agenda no es válida. Consulta la reserva antes de reintentar.");
            return "redirect:/admin/agenda";
        }
        flash.addFlashAttribute("mensaje", "No se pudo interpretar el dato solicitado. Revisa la fecha o la referencia.");
        return "redirect:/admin/ventas";
    }

    @GetMapping("/{id}/comprobante")
    @org.springframework.transaction.annotation.Transactional(readOnly = true)
    public ResponseEntity<byte[]> comprobante(@PathVariable Long id, @RequestParam String tipo, HttpSession sesion) throws DocumentException {
        if (!demo) throw new ResponseStatusException(HttpStatus.NOT_FOUND);
        if (!Set.of("boleta", "factura").contains(tipo)) throw new ResponseStatusException(HttpStatus.BAD_REQUEST);
        Venta v = ventas.findById(id).orElseThrow(() -> new ResponseStatusException(HttpStatus.NOT_FOUND));
        var operador = operador(sesion);
        if (operador == null || !caja.visible(v, operador)) throw new ResponseStatusException(HttpStatus.NOT_FOUND);
        if (v.getEstado() != Venta.EstadoVenta.PAGADA)
            throw new ResponseStatusException(HttpStatus.CONFLICT, "La venta no está cobrada");
        ByteArrayOutputStream bytes = new ByteArrayOutputStream();
        Document documento = new Document();
        PdfWriter.getInstance(documento, bytes);
        documento.open();
        documento.add(new Paragraph("CanchaGO | " + tipo.toUpperCase(java.util.Locale.ROOT) + " DEMO"));
        documento.add(new Paragraph("SIN VALIDEZ TRIBUTARIA - NO REPRESENTA UN COBRO REAL"));
        documento.add(new Paragraph("Referencia de venta: " + v.getId()));
        documento.add(new Paragraph("Fecha de registro: " + v.getFechaVenta().toLocalDate()));
        if (v.getReserva() != null) documento.add(new Paragraph("Reserva asociada: " + v.getReserva().getId()));
        documento.add(new Paragraph("Detalle del consumo"));
        for (var item : v.getDetalles())
            documento.add(new Paragraph(item.getCantidad() + " x " + item.getProducto().getNombre()
                    + " a S/ " + item.getPrecioUnitario() + " = S/ " + item.getSubtotal()));
        documento.add(new Paragraph("Total: S/ " + v.getTotal()));
        documento.close();
        return ResponseEntity.ok().contentType(MediaType.APPLICATION_PDF)
                .header(HttpHeaders.CONTENT_DISPOSITION, "attachment; filename=\"demo-" + tipo + "-" + id + ".pdf\"")
                .body(bytes.toByteArray());
    }

    private com.canchago.model.Usuario operador(HttpSession sesion) {
        if (!(sesion.getAttribute("usuarioId") instanceof Long id)) return null;
        return usuarios.findById(id).filter(u -> Boolean.TRUE.equals(u.getActivo())).orElse(null);
    }
}
