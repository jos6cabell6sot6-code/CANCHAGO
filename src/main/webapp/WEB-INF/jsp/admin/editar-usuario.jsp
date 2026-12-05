<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!doctype html>
<html lang="es"><head><meta charset="UTF-8"><meta name="viewport" content="width=device-width,initial-scale=1">
<title>Editar usuario | CanchaGO</title>
<link rel="stylesheet" href="${pageContext.request.contextPath}/css/canchago-ui.css"></head>
<body class="cg-admin"><div class="admin-container">
<jsp:include page="../includes/admin-nav.jsp" />
<main class="admin-main">
    <header class="admin-header"><h1>Editar usuario</h1></header>
    <section class="cg-v2-card">
        <p>DNI: <c:out value="${editado.dni}"/> · Rol: <c:out value="${editado.rol}"/></p>
        <form class="cg-v2-form" method="post">
            <input type="hidden" name="${_csrf.parameterName}" value="${_csrf.token}">
            <label>Nombres <input required name="nombres" maxlength="100" value="<c:out value='${editado.nombres}'/>"></label>
            <label>Apellidos <input required name="apellidos" maxlength="100" value="<c:out value='${editado.apellidos}'/>"></label>
            <label>Correo <input required type="email" name="email" maxlength="100" value="<c:out value='${editado.email}'/>"></label>
            <label>Teléfono <input type="tel" name="telefono" maxlength="15" value="<c:out value='${editado.telefono}'/>"></label>
            <button class="cg-v2-button">Guardar cambios</button>
            <a href="${pageContext.request.contextPath}/admin/usuarios">Cancelar</a>
        </form>
    </section>
    <jsp:include page="../includes/footer-content.jsp" />
</main></div></body></html>
