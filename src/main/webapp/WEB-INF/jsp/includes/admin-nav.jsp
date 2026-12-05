<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<c:set var="adminBase" value="${pageContext.request.contextPath}" />
<c:set var="currentAdminPath" value="${empty requestScope['jakarta.servlet.forward.request_uri'] ? pageContext.request.requestURI : requestScope['jakarta.servlet.forward.request_uri']}" />
<c:set var="esAdmin" value="${pageContext.request.isUserInRole('ADMIN')}" />
<aside class="admin-sidebar cg-admin-nav">
    <a class="cg-admin-brand" href="${adminBase}/admin/${esAdmin ? 'dashboard' : 'mi-turno'}">
        <span class="cg-admin-mark" aria-hidden="true">CG</span>
        <span><strong>CanchaGO</strong><small>${esAdmin ? 'Administración' : 'Panel de caja'}</small></span>
    </a>
    <nav aria-label="Administración">
        <c:if test="${esAdmin}">
        <p class="cg-admin-group">OPERACIÓN</p>
        <c:forTokens items="dashboard:Resumen,canchas:Canchas,sedes:Sedes,horarios:Horarios,reservas:Reservas,usuarios:Usuarios,eventos:Eventos" delims="," var="item">
            <c:set var="parts" value="${item.split(':')}" />
            <c:set var="target" value="${adminBase}/admin/${parts[0]}" />
            <a href="${target}" class="${currentAdminPath == target || (currentAdminPath != null && currentAdminPath.startsWith(target.concat('/'))) ? 'is-current' : ''}"><c:out value="${parts[1]}" /></a>
        </c:forTokens>
        </c:if>
        <p class="cg-admin-group">DISPONIBILIDAD</p>
        <a href="${adminBase}/admin/agenda/canchas">Estado de canchas</a>
        <a href="${adminBase}/admin/agenda">Agenda de canchas</a>
        <c:if test="${not esAdmin}"><a href="${adminBase}/admin/reservas">Reservas</a></c:if>
        <p class="cg-admin-group">CAJA Y VENTAS</p>
        <c:forTokens items="${esAdmin ? 'cajeros:Actividad de cajeros,pos:Punto de venta,ventas:Ventas y caja,productos:Productos' : 'mi-turno:Mi turno,pos:Punto de venta,ventas:Ventas y caja,cierre-caja:Cierre de caja'}" delims="," var="item">
            <c:set var="parts" value="${item.split(':')}" />
            <c:set var="target" value="${adminBase}/admin/${parts[0]}" />
            <a href="${target}" class="${currentAdminPath == target || (currentAdminPath != null && currentAdminPath.startsWith(target.concat('/'))) ? 'is-current' : ''}"><c:out value="${parts[1]}" /></a>
        </c:forTokens>
    </nav>
    <div class="cg-admin-exit">
        <a href="${adminBase}/">Ver sitio público</a>
        <a href="${adminBase}/logout">Cerrar sesión</a>
    </div>
</aside>
