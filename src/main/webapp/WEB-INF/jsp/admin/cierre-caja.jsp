<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<!doctype html>
<html lang="es"><head><meta charset="UTF-8"><meta name="viewport" content="width=device-width,initial-scale=1">
<title>Cierre de caja | CanchaGO</title>
<link rel="stylesheet" href="${pageContext.request.contextPath}/css/canchago-ui.css">
<script defer src="${pageContext.request.contextPath}/js/cierre-caja.js"></script>
</head><body class="cg-admin"><div class="admin-container">
<jsp:include page="../includes/admin-nav.jsp" />
<main class="admin-main cg-resumen-caja">
    <header class="cg-operacion-hero"><p class="cg-admin-kicker">CIERRE DE TURNO</p><h1>${supervision ? 'Consulta de cierre' : 'Cierre de caja'}</h1>
        <c:choose><c:when test="${supervision}">
            <p><c:out value="${cajero}"/> · Solo lectura. El cajero registra su propio cierre.</p>
            <a class="cg-v2-button" href="${pageContext.request.contextPath}/admin/cajeros?fecha=${fecha}">Volver a actividad</a>
        </c:when><c:otherwise>
            <p>Compara lo registrado por tu cuenta con el efectivo contado y los abonos que verificaste.</p>
        </c:otherwise></c:choose></header>
    <c:if test="${not empty avisoCierre}"><p class="cg-caja-aviso" role="status"><c:out value="${avisoCierre}"/></p></c:if>
    <c:if test="${not empty errorCierre}"><p class="cg-caja-aviso is-warning" role="alert"><c:out value="${errorCierre}"/></p></c:if>
    <form method="get" class="cg-reporte-fecha"><label for="fecha">Fecha (Lima)</label>
        <input type="date" id="fecha" name="fecha" value="${fecha}" required>
        <button class="cg-v2-button">Consultar</button></form>
    <section class="cg-v2-card">
        <c:if test="${not empty resumen.cierre}">
            <p><strong>Cierre guardado</strong> · ${resumen.cierre.cerradoEn.toLocalDate()} a las ${resumen.cierre.cerradoEn.toLocalTime().withNano(0)}.</p>
            <c:if test="${resumen.desactualizado}"><p class="cg-caja-aviso is-warning" role="status">Hay movimientos posteriores al cierre. Esta tabla conserva los importes que se guardaron en ese momento.</p></c:if>
        </c:if>
        <c:if test="${fechaFutura}"><p>La fecha es futura; solo está disponible la consulta.</p></c:if>
        <c:if test="${supervision and empty resumen.cierre}"><p>El cajero aún no ha registrado un cierre para este día.</p></c:if>
        <form method="post" action="${pageContext.request.contextPath}/admin/cierre-caja/guardar">
            <input type="hidden" name="${_csrf.parameterName}" value="${_csrf.token}">
            <input type="hidden" name="fecha" value="${fecha}">
            <div class="cg-v2-table"><table class="cg-cierre-tabla">
                <thead><tr><th scope="col">Medio</th><th scope="col">Registrado (S/)</th>
                    <th scope="col">Verificado (S/)</th><th scope="col">Diferencia (S/)</th></tr></thead>
                <tbody><c:forEach items="${resumen.filas}" var="fila"><tr>
                    <th scope="row"><c:out value="${fila.metodo.etiqueta}"/></th>
                    <td><fmt:formatNumber value="${fila.registrado}" minFractionDigits="2" maxFractionDigits="2"/></td>
                    <td><c:choose>
                        <c:when test="${not empty resumen.cierre}"><fmt:formatNumber value="${fila.declarado}" minFractionDigits="2" maxFractionDigits="2"/></c:when>
                        <c:when test="${fechaFutura or supervision}">—</c:when>
                        <c:otherwise><input type="number" name="${fila.metodo}" aria-label="Importe verificado por ${fila.metodo.etiqueta}"
                                            data-registrado="${fila.registrado.toPlainString()}"
                                            min="0" max="9999999999.99" step="0.01" inputmode="decimal" placeholder="0.00" required></c:otherwise>
                    </c:choose></td>
                    <td class="${not empty resumen.cierre and fila.diferencia != 0 ? 'cg-diferencia' : ''}" data-diferencia>
                        <c:choose><c:when test="${not empty resumen.cierre}">
                            <fmt:formatNumber value="${fila.diferencia}" minFractionDigits="2" maxFractionDigits="2"/>
                        </c:when><c:otherwise>—</c:otherwise></c:choose></td>
                </tr></c:forEach></tbody>
            </table></div>
            <c:if test="${empty resumen.cierre and not fechaFutura and not supervision}"><p>Ingresa <strong>0</strong> si no hubo cobros por un medio. Guarda al terminar tu turno.</p>
                <button class="cg-v2-button" type="submit">Guardar cierre del día</button></c:if>
        </form>
        <c:set var="sinMedio" value="${empty resumen.cierre ? resumen.sinMedio : resumen.cierre.sinMedio}"/>
        <c:if test="${sinMedio > 0}"><p class="cg-reporte-nota">Histórico sin medio identificado: S/ <fmt:formatNumber value="${sinMedio}" minFractionDigits="2" maxFractionDigits="2"/>. Se muestra aparte.</p></c:if>
    </section>
    <jsp:include page="../includes/footer-content.jsp" />
</main></div></body></html>
