<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<!doctype html>
<html lang="es"><head><meta charset="UTF-8"><meta name="viewport" content="width=device-width,initial-scale=1">
<title>Ventas y caja | CanchaGO</title>
<link rel="stylesheet" href="${pageContext.request.contextPath}/css/canchago-ui.css"></head>
<body class="cg-admin"><div class="admin-container">
<jsp:include page="../includes/admin-nav.jsp" />
<main class="admin-main">
    <c:if test="${esCajero}"><p class="cg-reporte-nota">Ves las reservas de tu cancha asignada y las ventas directas registradas por tu cuenta.</p></c:if>
    <header class="admin-header"><div><span class="cg-admin-kicker">COMERCIAL</span><h1>Ventas y caja</h1></div>
        <a class="cg-v2-button" href="${pageContext.request.contextPath}/admin/pos">Nueva venta</a></header>
    <c:if test="${not empty mensaje}"><p role="status"><c:out value="${mensaje}"/></p></c:if>
    <div class="cg-caja-kpis">
        <div><span>Cobrado en ventas · fecha elegida</span><strong>S/ <fmt:formatNumber value="${caja.ventasCobradas}" minFractionDigits="2"/></strong></div>
        <div><span>Ventas pendientes · todas las fechas</span><strong>S/ <fmt:formatNumber value="${caja.ventasPendientes}" minFractionDigits="2"/></strong></div>
        <div><span>Operaciones registradas en la fecha</span><strong>${ventas.size()}</strong></div>
        <div><span>Cobros de turnos anulados o sin asistencia · aparte</span><strong>S/ <fmt:formatNumber value="${caja.importesAnuladosOInasistencias}" minFractionDigits="2"/></strong></div>
    </div>
    <section class="cg-v2-card">
        <h2>Historial de ventas</h2>
        <form method="get"><label for="fecha">Fecha de venta (Lima)</label>
            <input type="date" id="fecha" name="fecha" value="${fecha}"><button class="cg-v2-button">Ver fecha</button>
        </form>
        <div class="cg-v2-table"><table><thead><tr><th>Venta</th><th>Registrada</th><th>Modalidad</th><th>Estado</th><th>Importe</th><th>Acciones</th></tr></thead>
        <tbody>
        <c:forEach items="${ventas}" var="v"><tr>
            <td>#${v.id}</td><td><c:out value="${v.fechaVenta.toLocalTime()}"/></td>
            <td>${v.modalidad == 'DIRECTA' ? 'Directa' : 'Consumo de reserva'} <c:if test="${not empty v.reserva}">#${v.reserva.id}</c:if></td>
            <td><span class="cg-v2-pill">${v.estado == 'PAGADA' ? 'Cobrada' : 'Pendiente'}</span></td>
            <td>S/ <fmt:formatNumber value="${v.total}" minFractionDigits="2"/></td>
            <td>
                <c:if test="${demo && v.estado == 'PAGADA'}">
                    <a href="${pageContext.request.contextPath}/admin/ventas/${v.id}/comprobante?tipo=boleta">Boleta demo</a> ·
                    <a href="${pageContext.request.contextPath}/admin/ventas/${v.id}/comprobante?tipo=factura">Factura demo</a>
                </c:if>
                <c:if test="${v.estado == 'PENDIENTE_PAGO' && not empty v.reserva}">
                    <a class="cg-v2-button" href="${pageContext.request.contextPath}/admin/ventas/reservas/${v.reserva.id}/revisar">Revisar cobro</a>
                </c:if>
            </td>
        </tr></c:forEach>
        <c:if test="${empty ventas}"><tr><td colspan="6">No hay ventas registradas en esta fecha.</td></tr></c:if>
        </tbody></table></div>
    </section>
    <jsp:include page="../includes/footer-content.jsp" />
</main></div></body></html>
