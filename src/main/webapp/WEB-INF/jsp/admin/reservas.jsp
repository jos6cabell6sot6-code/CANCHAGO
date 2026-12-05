<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<!doctype html><html lang="es"><head><meta charset="UTF-8"><meta name="viewport" content="width=device-width,initial-scale=1">
<title>Reservas | CanchaGO</title><link rel="stylesheet" href="${pageContext.request.contextPath}/css/canchago-ui.css"></head>
<body class="cg-admin"><div class="admin-container"><jsp:include page="../includes/admin-nav.jsp" />
<main class="admin-main">
<header class="cg-operacion-hero"><p class="cg-admin-kicker">OPERACIÓN</p><h1>Reservas</h1><p>Consulta turnos por fecha, revisa sus pagos y registra la asistencia.</p></header>
<c:if test="${not empty mensajeAgenda}"><p class="cg-caja-aviso" role="status"><c:out value="${mensajeAgenda}"/></p></c:if>
<c:if test="${not empty errorAgenda}"><p class="cg-caja-aviso is-warning" role="alert"><c:out value="${errorAgenda}"/></p></c:if>
<form method="get" class="cg-reporte-fecha"><label>Fecha (Lima) <input type="date" name="fecha" value="${fecha}" required></label>
<button class="cg-v2-button">Consultar</button><a class="cg-v2-button cg-v2-secondary" href="${pageContext.request.contextPath}/admin/agenda?fecha=${fecha}">Ir a agenda</a></form>
<section class="cg-v2-card"><div class="cg-v2-table"><table>
<thead><tr><th>Turno</th><th>Cliente</th><th>Estado</th><th>Pagos recibidos</th><th>Acciones</th></tr></thead>
<tbody><c:forEach items="${reservas}" var="r"><tr>
<td><strong><c:out value="${r.cancha.nombre}"/></strong><br>#${r.id} · ${r.horaInicio}–${r.horaFin}</td>
<td><c:out value="${r.nombreCliente}"/></td>
<td><c:out value="${r.estadoVisible}"/><c:if test="${r.anulada}"><br><small><c:out value="${r.motivoAnulacion}"/></small></c:if></td>
<td>S/ <fmt:formatNumber value="${r.abonado}" minFractionDigits="2"/></td>
<td><div class="cg-turno-acciones">
<a class="cg-v2-button cg-v2-secondary" href="${pageContext.request.contextPath}/admin/ventas/reservas/${r.id}/revisar">Ver pagos</a>
<c:if test="${r.gestionableEnAgenda}"><a class="cg-v2-button cg-v2-secondary" href="${pageContext.request.contextPath}/admin/agenda/reservas/${r.id}/editar">Editar</a></c:if>
<c:if test="${r.cambiosCliente or (pageContext.request.isUserInRole('ADMIN') and r.puedeAnularAdmin)}">
<form method="post" action="${pageContext.request.contextPath}/admin/agenda/reservas/${r.id}/anular" onsubmit="return confirm('¿Anular esta reserva? Los pagos quedarán en el historial.')">
<input type="hidden" name="${_csrf.parameterName}" value="${_csrf.token}">
<input type="hidden" name="fecha" value="${fecha}"><input type="hidden" name="listado" value="true">
<c:if test="${not r.cambiosCliente}"><label>Motivo <input name="motivo" required maxlength="250"></label></c:if>
<button type="submit" class="cg-v2-button cg-agenda-anular">${r.cambiosCliente ? 'Anular' : 'Anular de forma forzada'}</button></form>
</c:if>
<c:if test="${r.puedeAsistencia}">
<form method="post" action="${pageContext.request.contextPath}/admin/agenda/reservas/${r.id}/asistencia">
<input type="hidden" name="${_csrf.parameterName}" value="${_csrf.token}"><input type="hidden" name="fecha" value="${fecha}">
<button class="cg-v2-button cg-v2-secondary" name="asistencia" value="PRESENTE">Marcar llegada</button>
<button class="cg-v2-button cg-v2-secondary" name="asistencia" value="NO_ASISTIO" onclick="return confirm('¿Confirmas que no asistió?')">No asistió</button>
</form></c:if></div></td>
</tr></c:forEach>
<c:if test="${empty reservas}"><tr><td colspan="5">No hay reservas visibles en esta fecha. Si eres cajero, verifica tu asignación de cancha.</td></tr></c:if>
</tbody></table></div></section><jsp:include page="../includes/footer-content.jsp" />
</main></div></body></html>
