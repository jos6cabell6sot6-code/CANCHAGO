<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!doctype html><html lang="es"><head><meta charset="UTF-8"><meta name="viewport" content="width=device-width,initial-scale=1">
<title>Estado de canchas | CanchaGO</title><link rel="stylesheet" href="${pageContext.request.contextPath}/css/canchago-ui.css"></head>
<body class="cg-admin"><div class="admin-container"><jsp:include page="../includes/admin-nav.jsp" />
<main class="admin-main"><header class="cg-operacion-hero"><p class="cg-admin-kicker">OPERACIÓN</p><h1>Canchas ahora</h1><p>Disponibilidad según agenda · ${fecha} · Hora de Lima</p>
<a class="cg-v2-button" href="${pageContext.request.contextPath}/admin/agenda">Consultar agenda</a></header>
<div class="cg-turnos-grid"><c:forEach items="${tarjetas}" var="t"><article class="cg-v2-card cg-turno-card">
<img class="cg-turno-foto" src="<c:out value='${pageContext.request.contextPath}${empty t.cancha.imagenUrl ? "/img/galeria/cancha-futbol.jpg" : t.cancha.imagenUrl}'/>" alt="" loading="lazy">
<p class="cg-turno-etiqueta"><c:out value="${t.estado}"/></p>
<h2><c:out value="${t.cancha.nombre}"/></h2>
<p><c:out value="${t.cancha.sede.nombre}"/></p>
<c:if test="${not empty t.siguiente}"><p>Próximo tramo libre: ${t.siguiente.inicio}–${t.siguiente.fin}</p>
<c:url var="agendar" value="/admin/agenda"><c:param name="fecha" value="${fecha}"/><c:param name="canchaId" value="${t.cancha.id}"/>
<c:param name="inicio" value="${t.siguiente.inicio}"/><c:param name="fin" value="${t.siguiente.fin}"/></c:url>
<a class="cg-v2-button" href="<c:out value='${agendar}'/>#reserva-presencial">Agendar este tramo</a></c:if>
</article></c:forEach></div>
<c:if test="${empty tarjetas}"><p class="cg-v2-card">No hay canchas visibles. Solicita la asignación a Administración si corresponde.</p></c:if>
<jsp:include page="../includes/footer-content.jsp" /></main></div></body></html>
