<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<!doctype html>
<html lang="es"><head><meta charset="UTF-8"><meta name="viewport" content="width=device-width,initial-scale=1">
<title>Agenda de canchas | CanchaGO</title>
<link rel="stylesheet" href="${pageContext.request.contextPath}/css/canchago-ui.css">
<link rel="stylesheet" href="${pageContext.request.contextPath}/css/agenda-caja.css">
<script defer src="${pageContext.request.contextPath}/js/agenda-caja.js"></script>
</head>
<body class="cg-admin"><div class="admin-container">
<jsp:include page="../includes/admin-nav.jsp" />
<main class="admin-main cg-agenda">
    <header class="cg-agenda-heading cg-operacion-hero">
        <div><p class="cg-admin-kicker">OPERACIÓN DE MOSTRADOR</p><h1>Agenda de canchas</h1>
        <p>Consulta los turnos por fecha y separa una cancha para un cliente sin cuenta.</p></div>
        <a class="cg-v2-button" href="${pageContext.request.contextPath}${esCaja ? '/admin/mi-turno' : '/admin/dashboard'}">${esCaja ? 'Volver a caja' : 'Volver a Administración'}</a>
    </header>
    <c:if test="${not empty mensajeAgenda}"><p class="cg-agenda-aviso" role="status"><c:out value="${mensajeAgenda}"/></p></c:if>
    <c:if test="${not empty errorAgenda}"><p class="cg-agenda-aviso cg-agenda-error" role="alert"><c:out value="${errorAgenda}"/></p></c:if>
    <c:if test="${sinAsignacion}"><p class="cg-agenda-aviso cg-agenda-error" role="alert">Tu cuenta aún no tiene cancha asignada. Pide al administrador que la asigne desde Actividad de cajeros.</p></c:if>

    <c:if test="${not sinAsignacion}">
    <section class="cg-v2-card">
        <p class="cg-paso">PASO 1 · CONSULTAR</p>
        <h2>Buscar disponibilidad</h2>
        <form method="get" class="cg-agenda-filtros">
            <label for="f-dia">Fecha (hora de Lima)<input type="date" id="f-dia" name="fecha" value="${fecha}" required></label>
            <label for="f-cancha">Cancha<select name="canchaId" id="f-cancha">
                <c:if test="${not esCaja}"><option value="">Todas las canchas</option></c:if>
                <c:forEach items="${canchas}" var="c">
                    <option value="${c.id}" ${canchaId == c.id ? 'selected' : ''}><c:out value="${c.nombre}"/> · <c:out value="${c.sede.nombre}"/></option>
                </c:forEach>
            </select></label>
            <button class="cg-v2-button">Consultar</button>
        </form>
    </section>
    </c:if>

    <c:if test="${empty jornadas and not sinAsignacion}"><p>No hay canchas para mostrar con este filtro.</p></c:if>
    <c:forEach items="${jornadas}" var="j">
        <section class="cg-v2-card">
            <div class="cg-agenda-cancha">
                <img src="${pageContext.request.contextPath}${empty j.cancha.imagenUrl ? '/img/galeria/cancha-futbol.jpg' : j.cancha.imagenUrl}"
                     alt="" width="124" height="76" loading="lazy">
                <div><p class="cg-paso">PASO 2 · ELEGIR TURNO</p>
                    <h2><c:out value="${j.cancha.nombre}"/> <small><c:out value="${j.cancha.sede.nombre}"/></small></h2></div>
            </div>
            <c:if test="${not j.operativa}"><p>Cancha fuera de servicio.</p></c:if>
            <c:if test="${empty j.franjas}"><p>Sin horario de atención configurado para este día.</p></c:if>
            <ul class="cg-agenda-turnos" aria-label="Turnos de la cancha">
                <c:forEach items="${j.franjas}" var="f">
                    <li class="turno-${f.estado}">
                        <c:choose>
                            <c:when test="${f.estado == 'Libre'}">
                                <button type="button" class="cg-agenda-elegir" data-cancha="${j.cancha.id}"
                                        data-nombre="<c:out value='${j.cancha.nombre}'/>"
                                        data-fecha="${fecha}" data-inicio="${f.inicio}" data-fin="${f.fin}">
                                    <strong>${f.inicio}–${f.fin}</strong> <span>Libre · Elegir</span>
                                </button>
                            </c:when>
                            <c:otherwise><strong>${f.inicio}–${f.fin}</strong> <span>${f.estado}</span></c:otherwise>
                        </c:choose>
                    </li>
                </c:forEach>
            </ul>
            <c:if test="${not empty j.reservas}">
                <div class="cg-v2-table"><table>
                    <caption>Reservas del día</caption>
                    <thead><tr><th>Horario</th><th>Cliente</th><th>Contacto de mostrador</th><th>Reserva y cobro</th><th>Importe de cancha</th><th>Acción</th></tr></thead>
                    <tbody><c:forEach items="${j.reservas}" var="r">
                        <tr><td>${r.horaInicio}–${r.horaFin}</td>
                            <td><c:out value="${r.nombreCliente}"/> <c:if test="${r.presencial}"><small>· Mostrador</small></c:if></td>
                            <td><c:out value="${r.telefonoPresencial}" default="—"/></td>
                            <td>#${r.id} · <c:out value="${r.estadoVisible}"/></td>
                            <td>S/ <fmt:formatNumber value="${r.montoTotal}" minFractionDigits="2" maxFractionDigits="2"/></td>
                            <td>
                                <a class="cg-v2-button cg-v2-secondary" href="${pageContext.request.contextPath}/admin/ventas/reservas/${r.id}/revisar?fechaAgenda=${fecha}&amp;canchaAgenda=${j.cancha.id}">Ver pagos</a>
                                <c:if test="${r.gestionableEnAgenda}"><a class="cg-v2-button cg-v2-secondary" href="${pageContext.request.contextPath}/admin/agenda/reservas/${r.id}/editar">Editar</a></c:if>
                                <a href="${pageContext.request.contextPath}/admin/reservas?fecha=${fecha}">Gestionar reserva</a>
                            </td></tr>
                    </c:forEach></tbody>
                </table></div>
            </c:if>
        </section>
    </c:forEach>
    <c:if test="${not empty canchas}"><section class="cg-v2-card" id="reserva-presencial" aria-labelledby="r-titulo">
        <p class="cg-paso">PASO 3 · RESERVAR</p>
        <h2 id="r-titulo">Nueva reserva presencial</h2>
        <p>Elige primero un turno libre en la agenda o ingresa los datos de forma manual. El nombre y el teléfono son obligatorios.</p>
        <p id="r-seleccion" class="cg-agenda-aviso" role="status" hidden></p>
        <form method="post" class="cg-agenda-filtros" action="${pageContext.request.contextPath}/admin/agenda/reservar">
            <input type="hidden" name="${_csrf.parameterName}" value="${_csrf.token}">
            <label for="r-fecha">Fecha<input type="date" id="r-fecha" name="fecha" value="${fecha}" required></label>
            <label for="r-cancha">Cancha<select name="canchaId" id="r-cancha" required>
                <option value="">Selecciona una cancha</option>
                <c:forEach items="${canchas}" var="c">
                    <option value="${c.id}" ${canchaId == c.id ? 'selected' : ''}><c:out value="${c.nombre}"/> · <c:out value="${c.sede.nombre}"/></option>
                </c:forEach>
            </select></label>
            <label for="r-inicio">Desde<input id="r-inicio" name="inicio" type="time" value="${inicioSugerido}" required></label>
            <label for="r-fin">Hasta<input id="r-fin" name="fin" type="time" value="${finSugerido}" required></label>
            <label for="r-nombre">Nombre del cliente<input id="r-nombre" name="nombre" maxlength="120" required></label>
            <label for="r-telefono">Teléfono o celular<input id="r-telefono" name="telefono" type="tel" maxlength="25" required></label>
            <button class="cg-v2-button">Separar cancha</button>
        </form>
    </section></c:if>
    <jsp:include page="../includes/footer-content.jsp" />
</main></div></body></html>
