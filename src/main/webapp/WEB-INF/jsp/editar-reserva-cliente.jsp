<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<jsp:include page="includes/header.jsp" />
<main class="cg-v2-page"><article class="cg-v2-card">
<p class="cg-eyebrow">RESERVA #${reserva.id}</p><h1>Modificar mi turno</h1>
<p><c:out value="${reserva.cancha.nombre}"/>. El nuevo turno debe comenzar como mínimo en seis horas. Si ya abonaste, conserva la duración.</p>
<form class="cg-turno-acciones" method="post" action="${pageContext.request.contextPath}/reservas/${reserva.id}/editar">
<input type="hidden" name="${_csrf.parameterName}" value="${_csrf.token}">
<label>Fecha <input type="date" name="fecha" value="${reserva.fechaReserva}" required></label>
<label>Inicio <input type="time" name="inicio" value="${reserva.horaInicio}" required></label>
<label>Fin <input type="time" name="fin" value="${reserva.horaFin}" required></label>
<button type="submit" class="cg-v2-button">Guardar cambios</button>
<a class="cg-v2-button cg-v2-secondary" href="${pageContext.request.contextPath}/mis-reservas">Volver</a></form>
</article></main><jsp:include page="includes/footer.jsp" />
