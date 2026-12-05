
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>${titulo} | CanchaGO</title>

    <link rel="stylesheet"
          href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">

    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/vistas/admin-form-sede-1.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/canchago-ui.css">
</head>

<body class="admin-body cg-admin"><div class="admin-container">

<!-- SIDEBAR -->
<jsp:include page="../includes/admin-nav.jsp" />

<!-- CONTENIDO PRINCIPAL -->
<main class="main">

    <div class="topbar">
        <div>
            <h1>Gestión de Sedes</h1>
            <p>Registra y administra las sedes de CanchaGO.</p>
        </div>

        <div class="admin-user">
            <i class="fas fa-user-circle"></i>
            <span>Administrador</span>
        </div>
    </div>

    <div class="breadcrumb">
        <a href="${pageContext.request.contextPath}/admin/sedes">
            Sedes
        </a>
        <i class="fas fa-chevron-right"></i>
        ${titulo}
    </div>

    <div class="form-card">

        <div class="form-header">
            <div class="form-header-icon">
                <i class="fas fa-building"></i>
            </div>

            <div>
                <h2>
                    <c:out value="${titulo}"/>
                </h2>
                <p>Completa los datos correspondientes a la sede.</p>
            </div>
        </div>

        <!-- MENSAJE DE ERROR -->
        <c:if test="${not empty error}">
            <div class="alert-error">
                <i class="fas fa-exclamation-circle"></i>
                <c:out value="${error}"/>
            </div>
        </c:if>

        <!-- FORMULARIO -->
        <form
            action="${pageContext.request.contextPath}/admin/sedes/${empty sede.id ? 'guardar' : 'actualizar/'.concat(sede.id)}"
            method="post">

            <!-- TOKEN CSRF -->
            <c:if test="${_csrf != null}">
                <input type="hidden"
                       name="${_csrf.parameterName}"
                       value="${_csrf.token}"/>
            </c:if>

            <h3 class="section-title">
                <i class="fas fa-info-circle"></i>
                Información general
            </h3>

            <div class="form-grid">

                <!-- NOMBRE -->
                <div class="form-group">
                    <label for="nombre">
                        Nombre de la sede <span>*</span>
                    </label>

                    <input type="text"
                           id="nombre"
                           name="nombre"
                           value="<c:out value='${sede.nombre}'/>"
                           placeholder="Ej. Sede Principal"
                           maxlength="100"
                           required>
                </div>

                <!-- DIRECCIÓN -->
                <div class="form-group">
                    <label for="direccion">
                        Dirección <span>*</span>
                    </label>

                    <input type="text"
                           id="direccion"
                           name="direccion"
                           value="<c:out value='${sede.direccion}'/>"
                           placeholder="Ej. Av. Principal 123"
                           maxlength="200"
                           required>
                </div>

                <!-- TELÉFONO -->
                <div class="form-group">
                    <label for="telefono">
                        Teléfono de contacto
                    </label>

                    <input type="tel"
                           id="telefono"
                           name="telefono"
                           value="<c:out value='${sede.telefono}'/>"
                           placeholder="Ej. 987654321"
                           maxlength="20">
                </div>

                <!-- CORREO -->
                <div class="form-group">
                    <label for="correo">
                        Correo electrónico
                    </label>

                    <input type="email"
                           id="correo"
                           name="correo"
                           value="<c:out value='${sede.correo}'/>"
                           placeholder="contacto@canchala10.com"
                           maxlength="150">
                </div>

                <!-- DESCRIPCIÓN -->
                <div class="form-group full">
                    <label for="descripcion">
                        Descripción de la sede
                    </label>

                    <textarea id="descripcion"
                              name="descripcion"
                              maxlength="2000"
                              placeholder="Describe las instalaciones, ubicación o características de la sede..."><c:out value="${sede.descripcion}"/></textarea>

                    <span class="help-text">
                        Puedes agregar información adicional sobre las instalaciones.
                    </span>
                </div>

                <!-- ESTADO: SOLO EN EDICIÓN -->
                <c:if test="${not empty sede.id}">
                    <div class="form-group">
                        <label for="estado">
                            Estado de la sede
                        </label>

                        <select id="estado" name="estado">
                            <option value="ACTIVA"
                                ${sede.estado == 'ACTIVA' ? 'selected' : ''}>
                                Activa
                            </option>

                            <option value="INACTIVA"
                                ${sede.estado == 'INACTIVA' ? 'selected' : ''}>
                                Inactiva
                            </option>
                        </select>
                    </div>
                </c:if>

            </div>

            <p class="required-note">
                <span style="color:#ef233c">*</span>
                Los campos marcados son obligatorios.
            </p>

            <!-- BOTONES -->
            <div class="form-actions">

                <a href="${pageContext.request.contextPath}/admin/sedes"
                   class="btn btn-secondary">
                    <i class="fas fa-arrow-left"></i>
                    Cancelar
                </a>

                <button type="submit" class="btn btn-primary">
                    <i class="fas fa-save"></i>

                    <c:choose>
                        <c:when test="${empty sede.id}">
                            Registrar sede
                        </c:when>
                        <c:otherwise>
                            Guardar cambios
                        </c:otherwise>
                    </c:choose>
                </button>

            </div>

        </form>

    </div>

    <jsp:include page="../includes/footer-content.jsp" />
</main>

</div></body>
</html>
