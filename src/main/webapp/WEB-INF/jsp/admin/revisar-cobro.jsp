<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<!doctype html><html lang="es"><head><meta charset="UTF-8"><meta name="viewport" content="width=device-width,initial-scale=1">
<title>Pagos de la reserva | CanchaGO</title><link rel="stylesheet" href="${pageContext.request.contextPath}/css/canchago-ui.css"></head>
<body class="cg-admin"><div class="admin-container"><jsp:include page="../includes/admin-nav.jsp" />
<main class="admin-main cg-resumen-caja">
<header class="cg-operacion-hero"><p class="cg-admin-kicker">RESERVA #${revision.id}</p><h1>Pagos de la reserva</h1></header>
<c:if test="${not empty mensaje}"><p class="cg-caja-aviso" role="status"><c:out value="${mensaje}"/></p></c:if>
<c:if test="${not empty errorRevision}"><p class="cg-caja-aviso is-warning" role="alert"><c:out value="${errorRevision}"/></p></c:if>
<article class="cg-v2-card cg-revision">
<h2><c:out value="${revision.cancha}"/></h2><p>${revision.fecha} · ${revision.horario} · <c:out value="${revision.cliente}"/></p>
<p class="cg-turno-etiqueta"><c:out value="${detalleReserva.estadoVisible}"/></p>
<dl><div><dt>Alquiler</dt><dd>S/ <fmt:formatNumber value="${revision.alquiler}" minFractionDigits="2"/></dd></div>
<div><dt>Consumos pendientes</dt><dd>S/ <fmt:formatNumber value="${revision.consumos}" minFractionDigits="2"/></dd></div>
<div><dt>Abonos recibidos</dt><dd>S/ <fmt:formatNumber value="${revision.abonado}" minFractionDigits="2"/></dd></div>
<c:if test="${revision.puedeCobrar}"><div class="cg-revision-total"><dt>Saldo a cobrar</dt><dd>S/ <fmt:formatNumber value="${revision.total}" minFractionDigits="2"/></dd></div></c:if></dl>
<c:if test="${detalleReserva.anulada and detalleReserva.conAbono}"><p>Reserva anulada. El pago se conserva en el historial y la devolución requiere revisión administrativa.</p></c:if>
<c:if test="${revision.soloConsumos and revision.puedeCobrar}"><p>Solo se pueden liquidar los consumos pendientes; el alquiler está excluido.</p></c:if>
<c:if test="${revision.puedeCobrar}">
<c:if test="${demo}"><p>Modo demostración: esta operación no mueve dinero real.</p></c:if>
<form class="cg-reporte-fecha" method="post" action="${pageContext.request.contextPath}/admin/ventas/reservas/${revision.id}/cobrar">
<input type="hidden" name="${_csrf.parameterName}" value="${_csrf.token}">
<input type="hidden" name="totalRevisado" value="${revision.total.toPlainString()}"><input type="hidden" name="clave" value="${clave}">
<c:if test="${not empty fechaAgenda}"><input type="hidden" name="fechaAgenda" value="${fechaAgenda}"></c:if>
<c:if test="${not empty canchaAgenda}"><input type="hidden" name="canchaAgenda" value="${canchaAgenda}"></c:if>
<label>Medio de pago <select name="metodo" required><option value="">Selecciona un medio</option>
<c:forEach items="${metodos}" var="m"><option value="${m}"><c:out value="${m.etiqueta}"/></option></c:forEach></select></label>
<c:if test="${revision.puedeAbonar}"><button class="cg-v2-button cg-v2-secondary" name="adelanto" value="true">Cobrar adelanto S/ <fmt:formatNumber value="${revision.adelanto}" minFractionDigits="2"/></button></c:if>
<button class="cg-v2-button" name="adelanto" value="false">Cobrar saldo completo</button></form>
</c:if>
<c:if test="${detalleReserva.conAbono}"><h2>Movimientos</h2><ul><c:forEach items="${detalleReserva.pagos}" var="p">
<c:if test="${p.estado == 'COMPLETADO'}"><li>Pago #${p.id} · ${p.fechaPago.toLocalDate()} · <c:out value="${p.metodoPago}"/> · S/ <fmt:formatNumber value="${p.monto}" minFractionDigits="2"/></li></c:if>
</c:forEach></ul></c:if>
<c:if test="${not empty detalleReserva.historial}"><details><summary>Historial del turno</summary><ul><c:forEach items="${detalleReserva.historial}" var="evento"><li><c:out value="${evento}"/></li></c:forEach></ul></details></c:if>
<p><a class="cg-v2-button cg-v2-secondary" href="${pageContext.request.contextPath}/admin/reservas?fecha=${revision.fecha}">Volver a reservas</a></p>
</article><jsp:include page="../includes/footer-content.jsp" /></main></div></body></html>
