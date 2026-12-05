<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<!doctype html>
<html lang="es"><head><meta charset="UTF-8"><meta name="viewport" content="width=device-width,initial-scale=1">
<title>Actividad de cajeros | CanchaGO</title>
<link rel="stylesheet" href="${pageContext.request.contextPath}/css/canchago-ui.css">
</head><body class="cg-admin"><div class="admin-container">
<jsp:include page="../includes/admin-nav.jsp" />
<main class="admin-main cg-resumen-caja">
    <header class="cg-operacion-hero"><p class="cg-admin-kicker">SUPERVISIÓN</p><h1>Actividad de cajeros</h1>
        <p>Organiza el personal por cancha, consulta su actividad y revisa los cierres de caja.</p></header>
    <c:if test="${not empty avisoFecha}"><p class="cg-caja-aviso" role="status"><c:out value="${avisoFecha}"/></p></c:if>
    <form method="get" class="cg-reporte-fecha"><label for="fecha">Fecha (Lima)</label>
        <input type="date" id="fecha" name="fecha" value="${fecha}" required>
        <label for="canchaFiltro">Cancha asignada</label>
        <select name="cancha" id="canchaFiltro">
            <option value="">Todas</option>
            <option value="0" ${canchaFiltro == 0 ? 'selected' : ''}>Sin asignar</option>
            <c:forEach items="${canchas}" var="c">
                <option value="${c.id}" ${canchaFiltro == c.id ? 'selected' : ''}><c:out value="${c.nombre}"/></option>
            </c:forEach>
        </select>
        <button class="cg-v2-button">Consultar</button></form>
    <section class="cg-v2-card">
        <div class="cg-v2-table"><table>
            <thead><tr><th scope="col">Cajero</th><th scope="col">Reservas / anuladas</th><th scope="col">Importe reservado</th>
                <th scope="col">Ventas POS</th><th scope="col">Importe vendido</th><th scope="col">Cobros de reserva</th><th scope="col">Total cobrado</th><th scope="col">Gestión</th></tr></thead>
            <tbody>
                <c:forEach items="${filas}" var="fila" varStatus="estado">
                    <c:if test="${estado.first or grupoAnterior != fila.canchaId}">
                        <tr class="cg-fila-grupo"><th colspan="8" scope="row"><c:out value="${fila.canchaNombre}"/></th></tr>
                    </c:if>
                    <c:set var="grupoAnterior" value="${fila.canchaId}"/>
                    <tr><th scope="row"><c:out value="${fila.nombre}"/></th>
                        <td>${fila.totales.reservas} / ${fila.totales.anuladas}</td>
                        <td>S/ <fmt:formatNumber value="${fila.totales.importeReservado}" minFractionDigits="2" maxFractionDigits="2"/></td>
                        <td>${fila.totales.ventas}</td>
                        <td>S/ <fmt:formatNumber value="${fila.totales.importeVentas}" minFractionDigits="2" maxFractionDigits="2"/></td>
                        <td>${fila.totales.cobrosReservas}</td>
                        <td>S/ <fmt:formatNumber value="${fila.totales.importeCobros}" minFractionDigits="2" maxFractionDigits="2"/></td>
                        <td><form class="cg-asignacion" method="post" action="${pageContext.request.contextPath}/admin/cajeros/${fila.id}/cancha">
                            <input type="hidden" name="${_csrf.parameterName}" value="${_csrf.token}">
                            <input type="hidden" name="fecha" value="${fecha}">
                            <label for="asignar-${fila.id}">Cancha asignada</label>
                            <select id="asignar-${fila.id}" name="canchaId">
                                <option value="">Sin asignar</option>
                                <c:forEach items="${canchas}" var="c">
                                    <option value="${c.id}" ${fila.canchaId == c.id ? 'selected' : ''}><c:out value="${c.nombre}"/></option>
                                </c:forEach>
                            </select>
                            <button class="cg-v2-button" type="submit">Guardar</button>
                        </form><a class="cg-enlace-cierre" href="${pageContext.request.contextPath}/admin/cajeros/${fila.id}/cierre?fecha=${fecha}">Consultar cierre</a></td></tr>
                </c:forEach>
                <c:if test="${empty filas}"><tr><td colspan="8">No hay cajeros para esta selección.</td></tr></c:if>
            </tbody>
        </table></div>
        <p class="cg-reporte-nota">Los grupos muestran la asignación actual. Los totales de la fecha siguen atribuidos a la cuenta que registró cada movimiento.</p>
        <p class="cg-reporte-nota">Reservado y vendido no se suman al dinero recibido. El cobro de reserva incluye sus consumos y no se cuenta dos veces.</p>
        <p class="cg-reporte-nota">Aparte: ${sinOperador.ventas} ventas y S/ <fmt:formatNumber value="${sinOperador.importeCobros}" minFractionDigits="2" maxFractionDigits="2"/> cobrados sin cajero identificado (registro anterior o cobro en línea). Las operaciones de administradores no se atribuyen a los cajeros.</p>
    </section>
    <jsp:include page="../includes/footer-content.jsp" />
</main></div></body></html>
