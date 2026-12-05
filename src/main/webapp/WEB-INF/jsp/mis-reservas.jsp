<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<jsp:include page="includes/header.jsp" />
<main class="cg-v2-page cg-mis-reservas">
<header class="cg-operacion-hero"><p class="cg-eyebrow">MI CUENTA</p><h1>Mis reservas</h1><p>Consulta tus turnos, pagos y documentos.</p>
<a class="cg-v2-button" href="${pageContext.request.contextPath}/reservas">Nueva reserva</a></header>
<c:if test="${not empty success}"><p class="cg-caja-aviso" role="status"><c:out value="${success}"/></p></c:if>
<c:if test="${not empty error}"><p class="cg-caja-aviso is-warning" role="alert"><c:out value="${error}"/></p></c:if>
<c:if test="${empty reservas}"><section class="cg-v2-card"><h2>Todavía no tienes reservas</h2><p>Elige una cancha y consulta los horarios disponibles.</p></section></c:if>
<div class="cg-turnos-grid">
<c:forEach items="${reservas}" var="r">
<article class="cg-v2-card cg-turno-card cg-fase-${r.estiloEstado}">
<p class="cg-turno-etiqueta"><c:out value="${r.estadoVisible}"/></p>
<h2><c:out value="${r.cancha.nombre}"/></h2>
<p class="cg-turno-meta">#${r.id} · ${r.fechaReserva} · ${r.horaInicio}–${r.horaFin}</p>
<c:if test="${r.asistencia == 'NO_ASISTIO'}"><p class="cg-turno-meta">No asistió · pago conservado</p></c:if>
<dl><div><dt>Alquiler</dt><dd>S/ <fmt:formatNumber value="${r.montoTotal}" minFractionDigits="2"/></dd></div>
<div><dt>Abonado</dt><dd>S/ <fmt:formatNumber value="${r.abonado}" minFractionDigits="2"/></dd></div>
<c:if test="${r.activa and r.asistencia != 'NO_ASISTIO'}"><div><dt>Saldo de alquiler</dt><dd>S/ <fmt:formatNumber value="${r.saldoAlquiler}" minFractionDigits="2"/></dd></div></c:if></dl>
<c:if test="${r.anulada and r.conAbono}"><p>El pago queda en el historial; no se ha procesado una devolución automática.</p></c:if>
<c:if test="${not empty r.venceEn and r.activa}"><p>Anticipo hasta ${r.venceEn.toLocalDate()} a las ${r.venceEn.toLocalTime().withNano(0)} (Lima).</p></c:if>
<c:if test="${r.cambiosCliente}"><p>Puedes modificar o anular hasta ${r.limiteCambios.toLocalDate()} a las ${r.limiteCambios.toLocalTime()} (Lima).</p></c:if>
<div class="cg-turno-acciones">
<a class="cg-v2-button" href="${pageContext.request.contextPath}/pago/${r.id}">Pagos y documentos</a>
<c:if test="${r.cambiosCliente}">
<a class="cg-v2-button cg-v2-secondary" href="${pageContext.request.contextPath}/reservas/${r.id}/editar">Modificar</a>
<form method="post" action="${pageContext.request.contextPath}/reservas/cancelar/${r.id}" onsubmit="return confirm('¿Anular la reserva? Si abonaste, la devolución no es automática.')">
<input type="hidden" name="${_csrf.parameterName}" value="${_csrf.token}">
<button class="cg-v2-button cg-agenda-anular" type="submit">Anular</button></form>
</c:if>
</div></article>
</c:forEach>
</div>
</main><jsp:include page="includes/footer.jsp" />
