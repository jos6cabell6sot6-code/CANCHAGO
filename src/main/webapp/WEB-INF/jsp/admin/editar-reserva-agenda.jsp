<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!doctype html>
<html lang="es"><head><meta charset="UTF-8"><meta name="viewport" content="width=device-width,initial-scale=1">
<title>Modificar reserva | CanchaGO</title>
<link rel="stylesheet" href="${pageContext.request.contextPath}/css/canchago-ui.css">
<link rel="stylesheet" href="${pageContext.request.contextPath}/css/agenda-caja.css">
</head><body class="cg-admin"><div class="admin-container">
<jsp:include page="../includes/admin-nav.jsp" />
<main class="admin-main cg-agenda">
    <header class="cg-agenda-heading"><div><p class="cg-admin-kicker">AGENDA DE CANCHAS</p><h1>Modificar reserva #${reserva.id}</h1>
        <p>Cliente: <c:out value="${reserva.nombreCliente}"/></p></div></header>
    <c:if test="${not empty errorAgenda}"><p class="cg-agenda-aviso cg-agenda-error" role="alert"><c:out value="${errorAgenda}"/></p></c:if>
    <section class="cg-v2-card">
        <c:if test="${reserva.conAbono}"><p>Este turno ya tiene un abono. Puedes cambiar fecha y hora conservando cancha y duración.</p></c:if>
        <form method="post" class="cg-agenda-filtros" action="${pageContext.request.contextPath}/admin/agenda/reservas/${reserva.id}/editar">
            <input type="hidden" name="${_csrf.parameterName}" value="${_csrf.token}">
            <label for="r-fecha">Fecha<input id="r-fecha" type="date" name="fecha" value="${reserva.fechaReserva.toString()}" required></label>
            <c:choose>
                <c:when test="${reserva.conAbono}">
                    <input type="hidden" name="canchaId" value="${reserva.cancha.id}">
                    <label>Cancha<input type="text" readonly value="<c:out value='${reserva.cancha.nombre}'/>"></label>
                </c:when>
                <c:otherwise>
                    <label for="r-cancha">Cancha<select id="r-cancha" name="canchaId" required>
                        <c:forEach items="${canchas}" var="cancha">
                            <option value="${cancha.id}" ${cancha.id == reserva.cancha.id ? 'selected' : ''}><c:out value="${cancha.nombre}"/> · <c:out value="${cancha.sede.nombre}"/></option>
                        </c:forEach>
                    </select></label>
                </c:otherwise>
            </c:choose>
            <label for="r-inicio">Desde<input id="r-inicio" name="inicio" type="time" step="1" value="${reserva.horaInicio.toString()}" required></label>
            <label for="r-fin">Hasta<input id="r-fin" name="fin" type="time" step="1" value="${reserva.horaFin.toString()}" required></label>
            <c:if test="${reserva.presencial}">
                <label for="r-nombre">Nombre del cliente<input id="r-nombre" name="nombre" maxlength="120" value="<c:out value='${reserva.clientePresencial}'/>" required></label>
                <label for="r-telefono">Teléfono o celular<input id="r-telefono" name="telefono" type="tel" maxlength="25" value="<c:out value='${reserva.telefonoPresencial}'/>" required></label>
            </c:if>
            <button class="cg-v2-button" type="submit">Guardar cambios</button>
            <a class="cg-v2-button cg-v2-secondary" href="${pageContext.request.contextPath}/admin/agenda?fecha=${reserva.fechaReserva.toString()}&amp;canchaId=${reserva.cancha.id}">Volver a la agenda</a>
        </form>
    </section>
    <jsp:include page="../includes/footer-content.jsp" />
</main></div></body></html>
