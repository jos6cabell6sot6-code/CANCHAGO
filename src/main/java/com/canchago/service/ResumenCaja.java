package com.canchago.service;

import java.math.BigDecimal;

public record ResumenCaja(BigDecimal reservasCobradas, BigDecimal ventasCobradas,
                          BigDecimal reservasPendientes, BigDecimal ventasPendientes,
                          BigDecimal importesAnuladosOInasistencias) {
    public BigDecimal getReservasCobradas() { return reservasCobradas; }
    public BigDecimal getVentasCobradas() { return ventasCobradas; }
    public BigDecimal getReservasPendientes() { return reservasPendientes; }
    public BigDecimal getVentasPendientes() { return ventasPendientes; }
    public BigDecimal getCobrado() { return reservasCobradas.add(ventasCobradas); }
    public BigDecimal getPendiente() { return reservasPendientes.add(ventasPendientes); }
    public BigDecimal getImportesAnuladosOInasistencias() { return importesAnuladosOInasistencias; }
}
