<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<jsp:include page="includes/header.jsp" />
<main class="cg-v2-page">
<article class="cg-v2-card cg-revision">
<p class="cg-eyebrow">RESERVA #${reserva.id}</p><h1>Pagos y documentos</h1>
<p><c:out value="${reserva.cancha.nombre}"/> · ${reserva.fechaReserva} · ${reserva.horaInicio}–${reserva.horaFin}</p>
<p class="cg-turno-etiqueta"><c:out value="${reserva.estadoVisible}"/></p>
<c:if test="${not empty success}"><p class="cg-caja-aviso" role="status"><c:out value="${success}"/></p></c:if>
<c:if test="${not empty error}"><p class="cg-caja-aviso is-warning" role="alert"><c:out value="${error}"/></p></c:if>
<dl>
<div><dt>Alquiler</dt><dd>S/ <fmt:formatNumber value="${revision.alquiler}" minFractionDigits="2"/></dd></div>
<div><dt>Consumos pendientes</dt><dd>S/ <fmt:formatNumber value="${revision.consumos}" minFractionDigits="2"/></dd></div>
<div><dt>Importe recibido</dt><dd>S/ <fmt:formatNumber value="${revision.abonado}" minFractionDigits="2"/></dd></div>
<c:if test="${revision.puedeCobrar}"><div class="cg-revision-total"><dt>Saldo actual</dt><dd>S/ <fmt:formatNumber value="${revision.total}" minFractionDigits="2"/></dd></div></c:if>
</dl>
<c:if test="${not empty reserva.venceEn and reserva.activa}"><p class="cg-caja-aviso">Plazo para el adelanto: ${reserva.venceEn.toLocalDate()} a las ${reserva.venceEn.toLocalTime().withNano(0)} (Lima), seis horas antes del turno. Sin abono, el horario se libera.</p></c:if>
<c:if test="${not empty reserva.tipoComprobante}"><p><strong>Comprobante elegido:</strong> ${reserva.tipoComprobante == 'BOLETA' ? 'Boleta' : 'Factura'}. Se habilita al completar el pago.</p></c:if>
<c:if test="${revision.puedeCobrar}">
<c:choose><c:when test="${demo}">
<p>Demostración: la confirmación es simulada y no solicita datos de tarjeta ni dinero real.</p>
<form class="cg-form-pago" method="post" action="${pageContext.request.contextPath}/pago/procesar">
<input type="hidden" name="${_csrf.parameterName}" value="${_csrf.token}">
<input type="hidden" name="reservaId" value="${reserva.id}">
<input type="hidden" name="totalRevisado" value="${revision.total.toPlainString()}">
<input type="hidden" name="clave" value="${clave}">
<label for="medioPago">Forma de pago</label>
<select id="medioPago" name="medio" required><option value="">Selecciona un medio</option>
<option value="TARJETA">Tarjeta</option><option value="YAPE">Yape</option><option value="PLIN">Plin</option>
<option value="TRANSFERENCIA">Transferencia</option></select>
<c:choose><c:when test="${empty reserva.tipoComprobante}">
<fieldset><legend>¿Qué comprobante deseas al completar el pago?</legend>
<label><input type="radio" name="tipoComprobante" value="BOLETA" required> Boleta</label>
<label><input type="radio" name="tipoComprobante" value="FACTURA" required> Factura</label></fieldset>
</c:when><c:otherwise><input type="hidden" name="tipoComprobante" value="${reserva.tipoComprobante}"></c:otherwise></c:choose>
<div class="cg-turno-acciones">
<c:if test="${revision.puedeAbonar}"><button class="cg-v2-button cg-v2-secondary" name="adelanto" value="true">Simular adelanto de S/ <fmt:formatNumber value="${revision.adelanto}" minFractionDigits="2"/></button></c:if>
<button class="cg-v2-button" name="adelanto" value="false">${reserva.conAbono ? 'Simular pago del saldo' : 'Simular pago completo'}</button></div></form>
</c:when><c:otherwise><p>No hay pasarela activa. Consulta en caja para abonar o liquidar el saldo.</p></c:otherwise></c:choose>
</c:if>
<c:if test="${reserva.activa and empty reserva.tipoComprobante and (not demo or not revision.puedeCobrar)}">
<form class="cg-form-pago" method="post" action="${pageContext.request.contextPath}/pago/comprobante">
<input type="hidden" name="${_csrf.parameterName}" value="${_csrf.token}">
<input type="hidden" name="reservaId" value="${reserva.id}">
<fieldset><legend>Elige un comprobante</legend>
<label><input type="radio" name="tipoComprobante" value="BOLETA" required> Boleta</label>
<label><input type="radio" name="tipoComprobante" value="FACTURA" required> Factura</label></fieldset>
<button class="cg-v2-button" type="submit">Guardar elección</button></form>
</c:if>
<c:if test="${reserva.conAbono}">
<h2>Movimientos</h2>
<ul><c:forEach items="${reserva.pagos}" var="p"><c:if test="${p.estado == 'COMPLETADO'}">
<li>Pago #${p.id} · <c:out value="${p.metodoPago}"/> · S/ <fmt:formatNumber value="${p.monto}" minFractionDigits="2"/></li>
</c:if></c:forEach></ul>
<div class="cg-turno-acciones">
<c:if test="${ticketDisponible}"><a class="cg-v2-button cg-v2-secondary" href="${pageContext.request.contextPath}/pago/${reserva.id}/documento?tipo=ticket">Abrir ticket de adelanto</a></c:if>
<c:if test="${demo and reserva.activa and reserva.asistencia != 'NO_ASISTIO' and reserva.cobrada and revision.consumos == 0 and not empty reserva.tipoComprobante}">
<c:set var="boleta" value="${reserva.tipoComprobante == 'BOLETA'}"/>
<a class="cg-v2-button" href="${pageContext.request.contextPath}/pago/${reserva.id}/documento?tipo=${boleta ? 'boleta' : 'factura'}">Abrir ${boleta ? 'boleta' : 'factura'} demo</a></c:if>
</div><p>Los PDF se pueden guardar o imprimir. Los documentos de demostración no tienen validez tributaria.</p>
</c:if>
<p><a href="${pageContext.request.contextPath}/mis-reservas">Volver a mis reservas</a></p>
</article></main><jsp:include page="includes/footer.jsp" />
