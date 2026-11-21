package com.canchago.factura.service;

import java.awt.image.BufferedImage;

import org.springframework.stereotype.Service;

import com.google.zxing.BarcodeFormat;
import com.google.zxing.WriterException;
import com.google.zxing.qrcode.QRCodeWriter;

@Service
public class QrService {

    public BufferedImage generarQR(String texto) throws WriterException {

        int ancho = 250;
        int alto = 250;

        QRCodeWriter qrCodeWriter = new QRCodeWriter();

        var bitMatrix = qrCodeWriter.encode(
                texto,
                BarcodeFormat.QR_CODE,
                ancho,
                alto
        );

        BufferedImage imagen = new BufferedImage(
                ancho,
                alto,
                BufferedImage.TYPE_INT_RGB
        );

        for (int x = 0; x < ancho; x++) {
            for (int y = 0; y < alto; y++) {

                imagen.setRGB(
                        x,
                        y,
                        bitMatrix.get(x, y)
                                ? 0xFF000000
                                : 0xFFFFFFFF
                );

            }
        }

        return imagen;
    }

}