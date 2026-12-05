<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<!doctype html>
<html lang="es"><head><meta charset="UTF-8"><meta name="viewport" content="width=device-width,initial-scale=1">
<title>Mi turno | CanchaGO</title>
<link rel="stylesheet" href="${pageContext.request.contextPath}/css/canchago-ui.css">
</head><body class="cg-admin"><div class="admin-container">
<jsp:include page="../includes/admin-nav.jsp" />
<main class="admin-main cg-resumen-caja">
    <header class="cg-operacion-hero"><p class="cg-admin-kicker">PANEL DE CAJA</p><h1>Mi turno</h1>
        <p>Actividad de tu cuenta en la fecha seleccionada, en horario de Lima.</p></header>
    <c:if test="${not empty avisoFecha}"><p role="alert"><c:out value="${avisoFecha}"/></p></c:if>
    <form method="get" class="cg-reporte-fecha"><label for="fecha">Fecha</label>
        <input type="date" id="fecha" name="fecha" value="${fecha}" required>
        <button class="cg-v2-button">Consultar</button></form>
    <div class="cg-caja-kpis">
        <div><span>Reservas de mostrador</span><strong>${totales.reservas}</strong>
            <span>S/ <fmt:formatNumber value="${totales.importeReservado}" minFractionDigits="2" maxFractionDigits="2"/> reservados · ${totales.anuladas} anuladas aparte</span></div>
        <div><span>Ventas POS registradas</span><strong>${totales.ventas}</strong>
            <span>S/ <fmt:formatNumber value="${totales.importeVentas}" minFractionDigits="2" maxFractionDigits="2"/> vendidos, incluso consumos pendientes</span></div>
        <div><span>Importe cobrado</span><strong>S/ <fmt:formatNumber value="${totales.importeCobros}" minFractionDigits="2" maxFractionDigits="2"/></strong>
            <span>${totales.cobrosReservas} cobros de reserva, más ventas directas pagadas</span></div>
    </div>
    <div class="cg-resumen-acciones">
        <a class="cg-v2-button" href="${pageContext.request.contextPath}/admin/agenda">Abrir agenda</a>
        <a class="cg-v2-button cg-v2-secondary" href="${pageContext.request.contextPath}/admin/pos">Abrir punto de venta</a>
        <a class="cg-v2-button cg-v2-secondary" href="${pageContext.request.contextPath}/admin/ventas">Ver ventas y caja</a>
        <a class="cg-v2-button cg-v2-secondary" href="${pageContext.request.contextPath}/admin/cierre-caja?fecha=${fecha}">Cerrar caja</a>
    </div>
    <jsp:include page="../includes/footer-content.jsp" />
</main></div></body></html>
