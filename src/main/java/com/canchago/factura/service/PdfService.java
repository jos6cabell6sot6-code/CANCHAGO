package com.canchago.factura.service;

import java.awt.Color;
import java.awt.image.BufferedImage;
import java.io.ByteArrayOutputStream;
import java.io.InputStream;
import java.time.format.DateTimeFormatter;
import java.util.Locale;

import javax.imageio.ImageIO;

import org.springframework.stereotype.Service;

import com.lowagie.text.Document;
import com.lowagie.text.Element;
import com.lowagie.text.Font;
import com.lowagie.text.Image;
import com.lowagie.text.Paragraph;
import com.lowagie.text.Rectangle;
import com.lowagie.text.pdf.PdfPCell;
import com.lowagie.text.pdf.PdfPTable;
import com.lowagie.text.pdf.PdfWriter;
import com.canchago.factura.model.Factura;

@Service
public class PdfService {

    private final QrService qrService;

    // Colores de CANCHA LA 10
    private static final Color ROJO = new Color(233, 35, 50);
    private static final Color ROJO_OSCURO = new Color(200, 23, 38);
    private static final Color GRIS_CLARO = new Color(245, 245, 245);
    private static final Color BLANCO = Color.WHITE;
    private static final Color NEGRO = new Color(30, 30, 30);

    public PdfService(QrService qrService) {
        this.qrService = qrService;
    }

    public byte[] generarPDF(Factura factura) throws Exception {

        Document document = new Document();

        ByteArrayOutputStream out = new ByteArrayOutputStream();

        PdfWriter.getInstance(document, out);

        document.open();

        DateTimeFormatter formatoFecha =
                DateTimeFormatter.ofPattern(
                        "dd/MM/yyyy HH:mm",
                        new Locale("es", "PE")
                );

        // ==========================================
        // ENCABEZADO
        // ==========================================

        PdfPTable encabezado = new PdfPTable(3);

        encabezado.setWidthPercentage(100);
        encabezado.setWidths(new int[]{18, 47, 35});

        // ==========================================
        // LOGO
        // ==========================================

        PdfPCell logoCell = new PdfPCell();
        logoCell.setBorder(Rectangle.NO_BORDER);

        InputStream logoStream =
                getClass().getResourceAsStream("/static/img/logo.png");

        if (logoStream != null) {

            Image logo = Image.getInstance(
                    logoStream.readAllBytes()
            );

            logo.scaleToFit(75, 75);

            logo.setAlignment(Image.ALIGN_CENTER);

            logoCell.addElement(logo);
        }

        // ==========================================
        // DATOS DE LA EMPRESA
        // ==========================================

        PdfPCell empresa = new PdfPCell();
        empresa.setBorder(Rectangle.NO_BORDER);

        empresa.addElement(
                new Paragraph(
                        "CANCHA LA 10",
                        new Font(
                                Font.HELVETICA,
                                20,
                                Font.BOLD,
                                ROJO
                        )
                )
        );

        empresa.addElement(
                new Paragraph(
                        "Sistema de Reserva de Canchas Deportivas",
                        new Font(Font.HELVETICA, 10)
                )
        );

        empresa.addElement(
                new Paragraph("Cerro de Pasco - Perú")
        );

        empresa.addElement(
                new Paragraph("Reservas y Gestión Deportiva")
        );

        // ==========================================
        // BOLETA / FACTURA
        // ==========================================

        PdfPCell facturaBox = new PdfPCell();

        facturaBox.setBorderColor(ROJO);
        facturaBox.setBorderWidth(1.5f);
        facturaBox.setHorizontalAlignment(Element.ALIGN_CENTER);
        facturaBox.setPadding(10);

        String tituloDocumento =
                factura.getNumero() != null &&
                factura.getNumero().startsWith("B001")
                        ? "BOLETA ELECTRÓNICA"
                        : "FACTURA ELECTRÓNICA";

        facturaBox.addElement(
                new Paragraph(
                        tituloDocumento,
                        new Font(
                                Font.HELVETICA,
                                14,
                                Font.BOLD,
                                ROJO
                        )
                )
        );

        facturaBox.addElement(
                new Paragraph(
                        factura.getNumero(),
                        new Font(
                                Font.HELVETICA,
                                12,
                                Font.BOLD
                        )
                )
        );

        facturaBox.addElement(new Paragraph(" "));

        facturaBox.addElement(
                new Paragraph(
                        "Código: " + factura.getCodigoVerificacion(),
                        new Font(Font.HELVETICA, 8)
                )
        );

        encabezado.addCell(logoCell);
        encabezado.addCell(empresa);
        encabezado.addCell(facturaBox);

        document.add(encabezado);

        document.add(new Paragraph(" "));

        // ==========================================
        // DATOS DEL CLIENTE
        // ==========================================

        PdfPTable datos = new PdfPTable(2);

        datos.setWidthPercentage(100);
        datos.setSpacingBefore(10);
        datos.setWidths(new int[]{25, 75});

        agregarFilaDatos(
                datos,
                "Cliente",
                factura.getCliente()
        );

        agregarFilaDatos(
                datos,
                "DNI / RUC",
                factura.getDniRuc()
        );

        agregarFilaDatos(
                datos,
                "Fecha",
                factura.getFecha() != null
                        ? factura.getFecha().format(formatoFecha)
                        : ""
        );

        agregarFilaDatos(
                datos,
                "Estado",
                factura.getEstado()
        );

        document.add(datos);

        document.add(new Paragraph(" "));

        // ==========================================
        // DETALLE DE LA RESERVA
        // ==========================================

        PdfPTable tabla = new PdfPTable(4);

        tabla.setWidthPercentage(100);
        tabla.setSpacingBefore(10);
        tabla.setWidths(new int[]{45, 15, 20, 20});

        agregarCabecera(tabla, "DESCRIPCIÓN");
        agregarCabecera(tabla, "CANT.");
        agregarCabecera(tabla, "PRECIO");
        agregarCabecera(tabla, "IMPORTE");

        // Datos de la reserva
        tabla.addCell("Reserva de Cancha Deportiva");

        PdfPCell cantidad = new PdfPCell(
                new Paragraph("1")
        );

        cantidad.setHorizontalAlignment(Element.ALIGN_CENTER);

        tabla.addCell(cantidad);

        tabla.addCell(
                "S/ " + factura.getSubtotal()
        );

        tabla.addCell(
                "S/ " + factura.getSubtotal()
        );

        document.add(tabla);

        document.add(new Paragraph(" "));

        // ==========================================
        // TOTALES
        // ==========================================

        PdfPTable totales = new PdfPTable(2);

        totales.setWidthPercentage(40);
        totales.setHorizontalAlignment(Element.ALIGN_RIGHT);

        boolean esFactura =
                factura.getNumero() != null &&
                factura.getNumero().startsWith("F001");

        if (esFactura) {

            totales.addCell("Subtotal");
            totales.addCell(
                    "S/ " + factura.getSubtotal()
            );

            totales.addCell("IGV (18%)");
            totales.addCell(
                    "S/ " + factura.getIgv()
            );

            agregarTotal(
                    totales,
                    "TOTAL",
                    "S/ " + factura.getTotal()
            );

        } else {

            agregarTotal(
                    totales,
                    "TOTAL A PAGAR",
                    "S/ " + factura.getTotal()
            );
        }

        document.add(totales);

        document.add(new Paragraph(" "));

        // ==========================================
        // CÓDIGO QR
        // ==========================================

        String datosQR =
                "CANCHA LA 10\n" +
                "Documento: " + factura.getNumero() +
                "\nCódigo: " + factura.getCodigoVerificacion() +
                "\nCliente: " + factura.getCliente() +
                "\nDNI/RUC: " + factura.getDniRuc() +
                "\nTotal: S/ " + factura.getTotal() +
                "\nEstado: " + factura.getEstado();

        BufferedImage qr =
                qrService.generarQR(datosQR);

        ByteArrayOutputStream qrBytes =
                new ByteArrayOutputStream();

        ImageIO.write(
                qr,
                "png",
                qrBytes
        );

        Image imagenQR =
                Image.getInstance(
                        qrBytes.toByteArray()
                );

        imagenQR.scaleAbsolute(110, 110);
        imagenQR.setAlignment(Image.ALIGN_CENTER);

        document.add(imagenQR);

        // ==========================================
        // PIE DE PÁGINA
        // ==========================================

        document.add(new Paragraph(" "));

        Paragraph linea = new Paragraph(
                "------------------------------------------------------------"
        );

        linea.setAlignment(Element.ALIGN_CENTER);

        document.add(linea);

        Paragraph gracias = new Paragraph(
                "¡Gracias por reservar en CANCHA LA 10!",
                new Font(
                        Font.HELVETICA,
                        12,
                        Font.BOLD,
                        ROJO
                )
        );

        gracias.setAlignment(Element.ALIGN_CENTER);

        document.add(gracias);

        Paragraph pie = new Paragraph(
                "Esta representación fue generada automáticamente por el Sistema CANCHA LA 10.\n" +
                "Documento generado electrónicamente.",
                new Font(Font.HELVETICA, 8, Font.NORMAL, NEGRO)
        );

        pie.setAlignment(Element.ALIGN_CENTER);

        document.add(pie);

        document.close();

        return out.toByteArray();
    }

    // ==========================================
    // MÉTODO PARA FILAS DE DATOS
    // ==========================================

    private void agregarFilaDatos(
            PdfPTable tabla,
            String titulo,
            String valor
    ) {

        PdfPCell etiqueta =
                new PdfPCell(
                        new Paragraph(
                                titulo,
                                new Font(
                                        Font.HELVETICA,
                                        10,
                                        Font.BOLD
                                )
                        )
                );

        etiqueta.setBackgroundColor(GRIS_CLARO);
        etiqueta.setPadding(7);

        tabla.addCell(etiqueta);

        PdfPCell dato =
                new PdfPCell(
                        new Paragraph(
                                valor != null ? valor : ""
                        )
                );

        dato.setPadding(7);

        tabla.addCell(dato);
    }

    // ==========================================
    // CABECERA DE TABLA
    // ==========================================

    private void agregarCabecera(
            PdfPTable tabla,
            String texto
    ) {

        PdfPCell celda =
                new PdfPCell(
                        new Paragraph(
                                texto,
                                new Font(
                                        Font.HELVETICA,
                                        10,
                                        Font.BOLD,
                                        BLANCO
                                )
                        )
                );

        celda.setBackgroundColor(ROJO);
        celda.setHorizontalAlignment(
                Element.ALIGN_CENTER
        );

        celda.setPadding(8);

        tabla.addCell(celda);
    }

    // ==========================================
    // FILA TOTAL
    // ==========================================

    private void agregarTotal(
            PdfPTable tabla,
            String texto,
            String monto
    ) {

        PdfPCell t1 =
                new PdfPCell(
                        new Paragraph(
                                texto,
                                new Font(
                                        Font.HELVETICA,
                                        11,
                                        Font.BOLD,
                                        BLANCO
                                )
                        )
                );

        t1.setBackgroundColor(ROJO);
        t1.setHorizontalAlignment(
                Element.ALIGN_CENTER
        );

        t1.setPadding(8);

        PdfPCell t2 =
                new PdfPCell(
                        new Paragraph(
                                monto,
                                new Font(
                                        Font.HELVETICA,
                                        11,
                                        Font.BOLD,
                                        BLANCO
                                )
                        )
                );

        t2.setBackgroundColor(ROJO_OSCURO);
        t2.setHorizontalAlignment(
                Element.ALIGN_CENTER
        );

        t2.setPadding(8);

        tabla.addCell(t1);
        tabla.addCell(t2);
    }
}