
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt"%>

<!DOCTYPE html>
<html lang="es">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>CanchaGO - Gestión de Usuarios</title>

    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700;800&display=swap"
          rel="stylesheet">

    <link rel="stylesheet"
          href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0-beta3/css/all.min.css">

    <link rel="stylesheet"
          href="${pageContext.request.contextPath}/css/styles.css">

    <!-- Estilos compartidos del panel administrativo -->
    <link rel="stylesheet"
          href="${pageContext.request.contextPath}/css/admin/dashboard.css">

    <!-- Estilos exclusivos de Gestión de Usuarios -->
    <link rel="stylesheet"
          href="${pageContext.request.contextPath}/css/admin/usuarios.css">
</head>

<body class="admin-body">

<div class="admin-container">

    <!-- BARRA LATERAL -->
    <aside class="admin-sidebar">

        <div class="sidebar-header">
            <i class="fas fa-futbol"></i>
            <h3>Cancha<span>GO</span></h3>
            <p>Panel Administrativo</p>
        </div>

        <nav class="sidebar-nav">
            <ul>

                <li>
                    <a href="${pageContext.request.contextPath}/admin/dashboard">
                        <i class="fas fa-gauge-high"></i>
                        <span>Dashboard</span>
                    </a>
                </li>

                <li>
                    <a href="${pageContext.request.contextPath}/admin/usuarios" class="active">
                        <i class="fas fa-users"></i>
                        <span>Usuarios</span>
                    </a>
                </li>

                <li>
                    <a href="${pageContext.request.contextPath}/admin/canchas">
                        <i class="fas fa-futbol"></i>
                        <span>Canchas</span>
                    </a>
                </li>

                <li>
                    <a href="${pageContext.request.contextPath}/admin/sedes">
                        <i class="fas fa-building"></i>
                        <span>Sedes</span>
                    </a>
                </li>

                <li>
                    <a href="${pageContext.request.contextPath}/admin/reservas">
                        <i class="fas fa-calendar-check"></i>
                        <span>Reservas</span>
                    </a>
                </li>

                <li>
                    <a href="${pageContext.request.contextPath}/admin/horarios">
                        <i class="fas fa-clock"></i>
                        <span>Gestión de Horarios</span>
                    </a>
                </li>

                <li>
                    <a href="${pageContext.request.contextPath}/admin/eventos">
                        <i class="fas fa-calendar-days"></i>
                        <span>Eventos</span>
                    </a>
                </li>

                <li>
                    <a href="${pageContext.request.contextPath}/admin/pos">
                        <i class="fas fa-cash-register"></i>
                        <span>Punto de Venta (POS)</span>
                    </a>
                </li>

                <li>
                    <a href="${pageContext.request.contextPath}/admin/productos">
                        <i class="fas fa-box"></i>
                        <span>Inventario</span>
                    </a>
                </li>

                <li>
                    <a href="${pageContext.request.contextPath}/admin/canchas/nueva">
                        <i class="fas fa-circle-plus"></i>
                        <span>Insertar Cancha</span>
                    </a>
                </li>

                <li>
                    <a href="${pageContext.request.contextPath}/registro">
                        <i class="fas fa-user-plus"></i>
                        <span>Insertar Usuario</span>
                    </a>
                </li>

                <li>
                    <a href="${pageContext.request.contextPath}/logout">
                        <i class="fas fa-right-from-bracket"></i>
                        <span>Cerrar Sesión</span>
                    </a>
                </li>

            </ul>
        </nav>

    </aside>

    <!-- CONTENIDO PRINCIPAL -->
    <main class="admin-main users-page">

        <!-- ENCABEZADO -->
        <header class="admin-header">

            <h1>
                <i class="fas fa-users"></i>
                Gestión de Usuarios
            </h1>

            <a href="${pageContext.request.contextPath}/registro"
               class="btn-primary">

                <i class="fas fa-user-plus"></i>
                Nuevo Usuario

            </a>

        </header>

        <!-- CONTENIDO DE USUARIOS -->
        <section class="users-content">

            <div class="users-section-heading">
                <div>
                    <h2>Usuarios registrados</h2>
                    <p>Administra los usuarios y sus estados dentro de CanchaGO.</p>
                </div>

                <div class="users-heading-icon">
                    <i class="fas fa-user-group"></i>
                </div>
            </div>

            <div class="table-container users-table-container">

                <!-- BUSCADOR -->
                <div class="search-box">

                    <div class="search-box-input">
                        <i class="fas fa-search"></i>

                        <input
                            type="text"
                            id="searchInput"
                            placeholder="Buscar por DNI, nombre o correo..."
                            autocomplete="off">
                    </div>

                </div>

                <!-- TABLA -->
                <div class="users-table-wrapper">

                    <table class="users-table">

                        <thead>
                            <tr>
                                <th>ID</th>
                                <th>DNI</th>
                                <th>Nombres</th>
                                <th>Email</th>
                                <th>Teléfono</th>
                                <th>Rol</th>
                                <th>Estado</th>
                                <th>Acciones</th>
                            </tr>
                        </thead>

                        <tbody id="userTableBody">

                            <c:forEach var="u" items="${usuarios}">

                                <tr>

                                    <td>
                                        <span class="user-id">#${u.id}</span>
                                    </td>

                                    <td>${u.dni}</td>

                                    <td>
                                        <div class="user-name-cell">
                                            <span class="user-avatar">
                                                <i class="fas fa-user"></i>
                                            </span>

                                            <strong>
                                                ${u.nombres} ${u.apellidos}
                                            </strong>
                                        </div>
                                    </td>

                                    <td>${u.email}</td>

                                    <td>${u.telefono}</td>

                                    <!-- ROL -->
                                    <td>
                                        <span class="badge-${u.rol}">
                                            ${u.rol}
                                        </span>
                                    </td>

                                    <!-- ESTADO -->
                                    <td>
                                        <span class="badge-${u.activo ? 'activo' : 'inactivo'}">
                                            <i class="fas ${u.activo ? 'fa-circle-check' : 'fa-circle-xmark'}"></i>
                                            ${u.activo ? 'Activo' : 'Inactivo'}
                                        </span>
                                    </td>

                                    <!-- ACCIONES -->
                                    <td class="user-actions">

                                        <c:if test="${u.activo}">
                                            <a
                                                href="${pageContext.request.contextPath}/admin/usuarios/desactivar/${u.id}"
                                                class="btn-action btn-disable"
                                                onclick="return confirm('¿Desactivar este usuario?')">

                                                <i class="fas fa-ban"></i>
                                                Desactivar
                                            </a>
                                        </c:if>

                                        <c:if test="${not u.activo}">
                                            <a
                                                href="${pageContext.request.contextPath}/admin/usuarios/activar/${u.id}"
                                                class="btn-action btn-edit"
                                                onclick="return confirm('¿Activar este usuario?')">

                                                <i class="fas fa-check-circle"></i>
                                                Activar
                                            </a>
                                        </c:if>

                                    </td>

                                </tr>

                            </c:forEach>

                            <!-- CUANDO NO HAY USUARIOS -->
                            <c:if test="${empty usuarios}">
                                <tr class="empty-row">
                                    <td colspan="8">

                                        <div class="empty-users">
                                            <i class="fas fa-users"></i>
                                            <h3>No hay usuarios registrados</h3>
                                            <p>Cuando se registren usuarios, aparecerán en esta tabla.</p>

                                            <a href="${pageContext.request.contextPath}/registro"
                                               class="btn-primary">
                                                <i class="fas fa-user-plus"></i>
                                                Registrar usuario
                                            </a>
                                        </div>

                                    </td>
                                </tr>
                            </c:if>

                        </tbody>

                    </table>

                </div>

                <div id="noSearchResults" class="no-search-results" style="display: none;">
                    <i class="fas fa-search"></i>
                    <p>No se encontraron usuarios con esa búsqueda.</p>
                </div>

            </div>

        </section>

    </main>

</div>

<!-- BUSCADOR DE USUARIOS -->
<script>
document.addEventListener('DOMContentLoaded', function () {

    const searchInput = document.getElementById('searchInput');
    const tableBody = document.getElementById('userTableBody');
    const noResults = document.getElementById('noSearchResults');

    if (!searchInput || !tableBody) {
        return;
    }

    searchInput.addEventListener('input', function () {

        const filter = this.value.toLowerCase().trim();
        const rows = tableBody.querySelectorAll('tr:not(.empty-row)');

        let visibleRows = 0;

        rows.forEach(function (row) {

            const text = row.textContent.toLowerCase();
            const matches = text.includes(filter);

            row.style.display = matches ? '' : 'none';

            if (matches) {
                visibleRows++;
            }

        });

        if (noResults) {
            noResults.style.display =
                rows.length > 0 && visibleRows === 0 ? 'block' : 'none';
        }

    });

});
</script>

</body>
</html>
