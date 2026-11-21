
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>${titulo} | CANCHA LA 10</title>

    <link rel="stylesheet"
          href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">

    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: 'Segoe UI', Arial, sans-serif;
        }

        body {
            background: #f3f4f6;
            color: #222;
        }

        .sidebar {
            width: 250px;
            height: 100vh;
            background: #151515;
            color: white;
            position: fixed;
            top: 0;
            left: 0;
            padding: 25px 18px;
            overflow-y: auto;
        }

        .logo {
            text-align: center;
            font-size: 23px;
            font-weight: 800;
            margin-bottom: 35px;
        }

        .logo span {
            color: #ef233c;
        }

        .sidebar h4 {
            color: #999;
            font-size: 11px;
            margin: 22px 10px 12px;
            text-transform: uppercase;
            letter-spacing: 1px;
        }

        .sidebar a {
            display: flex;
            align-items: center;
            gap: 12px;
            padding: 13px 12px;
            color: #ccc;
            text-decoration: none;
            border-radius: 8px;
            margin-bottom: 5px;
            font-size: 14px;
            transition: .3s;
        }

        .sidebar a:hover,
        .sidebar a.active {
            background: #ef233c;
            color: white;
        }

        .sidebar a i {
            width: 20px;
            text-align: center;
        }

        .main {
            margin-left: 250px;
            padding: 30px;
        }

        .topbar {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 28px;
            flex-wrap: wrap;
            gap: 15px;
        }

        .topbar h1 {
            font-size: 26px;
            color: #191919;
        }

        .topbar p {
            color: #777;
            margin-top: 5px;
            font-size: 14px;
        }

        .admin-user {
            background: white;
            padding: 10px 16px;
            border-radius: 10px;
            display: flex;
            align-items: center;
            gap: 10px;
            box-shadow: 0 2px 10px rgba(0,0,0,.05);
        }

        .admin-user i {
            color: #ef233c;
            font-size: 20px;
        }

        .breadcrumb {
            margin-bottom: 20px;
            font-size: 13px;
            color: #888;
        }

        .breadcrumb a {
            color: #ef233c;
            text-decoration: none;
        }

        .form-card {
            background: white;
            max-width: 900px;
            margin: 0 auto;
            padding: 30px;
            border-radius: 14px;
            box-shadow: 0 3px 15px rgba(0,0,0,.05);
        }

        .form-header {
            display: flex;
            align-items: center;
            gap: 15px;
            margin-bottom: 28px;
            padding-bottom: 20px;
            border-bottom: 1px solid #eee;
        }

        .form-header-icon {
            width: 55px;
            height: 55px;
            border-radius: 12px;
            background: #fff0f1;
            color: #ef233c;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 23px;
        }

        .form-header h2 {
            font-size: 21px;
        }

        .form-header p {
            font-size: 13px;
            color: #888;
            margin-top: 5px;
        }

        .section-title {
            font-size: 15px;
            font-weight: 700;
            margin: 25px 0 18px;
            padding-left: 10px;
            border-left: 4px solid #ef233c;
        }

        .form-grid {
            display: grid;
            grid-template-columns: repeat(2, 1fr);
            gap: 20px;
        }

        .form-group {
            display: flex;
            flex-direction: column;
        }

        .form-group.full {
            grid-column: 1 / -1;
        }

        label {
            font-size: 13px;
            font-weight: 600;
            margin-bottom: 8px;
            color: #333;
        }

        label span {
            color: #ef233c;
        }

        input,
        textarea,
        select {
            width: 100%;
            padding: 12px 13px;
            border: 1px solid #ddd;
            border-radius: 8px;
            outline: none;
            font-size: 13px;
            background: white;
            transition: .3s;
        }

        input:focus,
        textarea:focus,
        select:focus {
            border-color: #ef233c;
            box-shadow: 0 0 0 3px rgba(239,35,60,.08);
        }

        textarea {
            resize: vertical;
            min-height: 110px;
        }

        .help-text {
            font-size: 11px;
            color: #999;
            margin-top: 6px;
        }

        .form-actions {
            display: flex;
            justify-content: flex-end;
            gap: 12px;
            margin-top: 30px;
            padding-top: 22px;
            border-top: 1px solid #eee;
            flex-wrap: wrap;
        }

        .btn {
            border: none;
            padding: 12px 20px;
            border-radius: 8px;
            font-size: 13px;
            font-weight: 600;
            cursor: pointer;
            text-decoration: none;
            display: inline-flex;
            align-items: center;
            gap: 8px;
        }

        .btn-primary {
            background: #ef233c;
            color: white;
        }

        .btn-primary:hover {
            background: #d71932;
        }

        .btn-secondary {
            background: #eee;
            color: #333;
        }

        .btn-secondary:hover {
            background: #ddd;
        }

        .alert-error {
            background: #fee2e2;
            color: #991b1b;
            padding: 13px 16px;
            border-radius: 8px;
            margin-bottom: 20px;
            font-size: 13px;
        }

        .required-note {
            font-size: 12px;
            color: #888;
            margin-top: 18px;
        }

        @media (max-width: 900px) {
            .sidebar {
                width: 210px;
            }

            .main {
                margin-left: 210px;
                padding: 20px;
            }
        }

        @media (max-width: 650px) {
            .sidebar {
                position: relative;
                width: 100%;
                height: auto;
            }

            .main {
                margin-left: 0;
                padding: 15px;
            }

            .form-card {
                padding: 20px;
            }

            .form-grid {
                grid-template-columns: 1fr;
            }

            .form-group.full {
                grid-column: auto;
            }
        }
    </style>
</head>

<body>

<!-- SIDEBAR -->
<aside class="sidebar">

    <div class="logo">
        CANCHA <span>LA 10</span>
    </div>

    <h4>Principal</h4>

    <a href="${pageContext.request.contextPath}/admin/dashboard">
        <i class="fas fa-chart-pie"></i> Dashboard
    </a>

    <h4>Administración</h4>

    <a href="${pageContext.request.contextPath}/admin/usuarios">
        <i class="fas fa-users"></i> Usuarios
    </a>

    <a href="${pageContext.request.contextPath}/admin/canchas">
        <i class="fas fa-futbol"></i> Canchas
    </a>

    <a href="${pageContext.request.contextPath}/admin/sedes" class="active">
        <i class="fas fa-building"></i> Sedes
    </a>

    <a href="${pageContext.request.contextPath}/admin/horarios">
        <i class="fas fa-clock"></i> Horarios
    </a>

    <a href="${pageContext.request.contextPath}/admin/reservas">
        <i class="fas fa-calendar-check"></i> Reservas
    </a>

    <a href="${pageContext.request.contextPath}/admin/eventos">
        <i class="fas fa-calendar-days"></i> Eventos
    </a>

    <h4>Operaciones</h4>

    <a href="${pageContext.request.contextPath}/admin/pos">
        <i class="fas fa-cash-register"></i> POS
    </a>

    <a href="${pageContext.request.contextPath}/admin/inventario">
        <i class="fas fa-boxes-stacked"></i> Inventario
    </a>

    <h4>Cuenta</h4>

    <a href="${pageContext.request.contextPath}/logout">
        <i class="fas fa-sign-out-alt"></i> Cerrar sesión
    </a>

</aside>

<!-- CONTENIDO PRINCIPAL -->
<main class="main">

    <div class="topbar">
        <div>
            <h1>Gestión de Sedes</h1>
            <p>Registra y administra las sedes de CANCHA LA 10.</p>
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

</main>

</body>
</html>
