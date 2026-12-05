package com.canchago.model;

public enum MetodoCaja {
    EFECTIVO("Efectivo"), YAPE_PLIN("Yape / Plin"), TRANSFERENCIA("Transferencia"), TARJETA("Tarjeta");

    private final String etiqueta;
    MetodoCaja(String etiqueta) { this.etiqueta = etiqueta; }
    public String getEtiqueta() { return etiqueta; }

    public static MetodoCaja exigir(String valor) {
        try { return valueOf(valor == null ? "" : valor); }
        catch (IllegalArgumentException e) { throw new IllegalArgumentException("Elige un medio de pago válido."); }
    }
}
