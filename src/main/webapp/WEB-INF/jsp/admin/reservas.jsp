
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>

<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>CanchaGO - Gestión de Reservas</title>

    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700;800&display=swap"
          rel="stylesheet">

    <link rel="stylesheet"
          href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">

    <link rel="stylesheet"
          href="${pageContext.request.contextPath}/css/styles.css">

    <link rel="stylesheet"
          href="${pageContext.request.contextPath}/css/admin/dashboard.css">

    <link rel="stylesheet"
          href="${pageContext.request.contextPath}/css/admin/reservas.css">
</head>

<body class="admin-body">

<div class="admin-container">

    <!-- MENÚ LATERAL -->
    <aside class="admin-sidebar">

        <div class="sidebar-header">
            <div class="logo-icon">
                <i class="fas fa-futbol"></i>
            </div>

            <h3>Cancha<span>GO</span></h3>
            <p>Panel Administrativo</p>
        </div>

        <nav class="sidebar-nav">
            <ul>
                <li>
                    <a href="${pageContext.request.contextPath}/admin/dashboard">
                        <i class="fas fa-chart-pie"></i>
                        <span>Dashboard</span>
                    </a>
                </li>

                <li>
                    <a href="${pageContext.request.contextPath}/admin/usuarios">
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
                    <a href="${pageContext.request.contextPath}/admin/horarios">
                        <i class="fas fa-clock"></i>
                        <span>Gestión de Horarios</span>
                    </a>
                </li>

                <li>
                    <a href="${pageContext.request.contextPath}/admin/reservas" class="active">
                        <i class="fas fa-calendar-check"></i>
                        <span>Reservas</span>
                    </a>
                </li>

                <li>
                    <a href="${pageContext.request.contextPath}/admin/eventos">
                        <i class="fas fa-calendar-alt"></i>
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

                <li class="logout-item">
                    <a href="${pageContext.request.contextPath}/logout">
                        <i class="fas fa-sign-out-alt"></i>
                        <span>Cerrar Sesión</span>
                    </a>
                </li>
            </ul>
        </nav>
    </aside>

    <!-- CONTENIDO PRINCIPAL -->
    <main class="admin-main reservas-page">

        <header class="reservas-header">
            <div class="reservas-heading">
                <h1>
                    <i class="fas fa-calendar-check"></i>
                    Gestión de Reservas
                </h1>
                <p>Consulta, administra y controla las reservas de CanchaGO.</p>
            </div>

            <div class="reservas-user">
                <i class="fas fa-user-circle"></i>
                Administrador
            </div>
        </header>

        <!-- RESUMEN -->
        <section class="reservas-summary-cards">

            <div class="reserva-summary-card">
                <div class="reserva-summary-icon green">
                    <i class="fas fa-calendar-alt"></i>
                </div>
                <div>
                    <strong>${reservas.size()}</strong>
                    <span>Total de reservas</span>
                </div>
            </div>

            <div class="reserva-summary-card">
                <div class="reserva-summary-icon yellow">
                    <i class="fas fa-hourglass-half"></i>
                </div>
                <div>
                    <strong>
                        <c:set var="pendientes" value="0"/>
                        <c:forEach var="r" items="${reservas}">
                            <c:if test="${r.estado == 'PENDIENTE'}">
                                <c:set var="pendientes" value="${pendientes + 1}"/>
                            </c:if>
                        </c:forEach>
                        ${pendientes}
                    </strong>
                    <span>Pendientes</span>
                </div>
            </div>

            <div class="reserva-summary-card">
                <div class="reserva-summary-icon blue">
                    <i class="fas fa-check-circle"></i>
                </div>
                <div>
                    <strong>
                        <c:set var="confirmadas" value="0"/>
                        <c:forEach var="r" items="${reservas}">
                            <c:if test="${r.estado == 'CONFIRMADA'}">
                                <c:set var="confirmadas" value="${confirmadas + 1}"/>
                            </c:if>
                        </c:forEach>
                        ${confirmadas}
                    </strong>
                    <span>Confirmadas</span>
                </div>
            </div>

            <div class="reserva-summary-card">
                <div class="reserva-summary-icon red">
                    <i class="fas fa-ban"></i>
                </div>
                <div>
                    <strong>
                        <c:set var="anuladas" value="0"/>
                        <c:forEach var="r" items="${reservas}">
                            <c:if test="${r.estado == 'ANULADA'}">
                                <c:set var="anuladas" value="${anuladas + 1}"/>
                            </c:if>
                        </c:forEach>
                        ${anuladas}
                    </strong>
                    <span>Anuladas</span>
                </div>
            </div>

        </section>

        <!-- FILTROS -->
        <section class="reservas-filters-card">

            <div class="reservas-section-title">
                <div>
                    <h2><i class="fas fa-filter"></i> Filtrar reservas</h2>
                    <p>Encuentra reservas por estado o fecha.</p>
                </div>
            </div>

            <div class="reservas-filters">

                <div class="reserva-filter-group">
                    <label for="estadoFilter">Estado de reserva</label>
                    <select id="estadoFilter">
                        <option value="todos">Todos los estados</option>
                        <option value="PENDIENTE">Pendiente</option>
                        <option value="CONFIRMADA">Confirmada</option>
                        <option value="FINALIZADA">Finalizada</option>
                        <option value="ANULADA">Anulada</option>
                    </select>
                </div>

                <div class="reserva-filter-group">
                    <label for="fechaFilter">Fecha de reserva</label>
                    <input type="date" id="fechaFilter">
                </div>

                <button type="button" class="reservas-clear-btn" id="limpiarFiltros">
                    <i class="fas fa-rotate-left"></i>
                    Limpiar filtros
                </button>

            </div>
        </section>

        <!-- TABLA DE RESERVAS -->
        <section class="reservas-table-card">

            <div class="reservas-table-heading">
                <div>
                    <h2><i class="fas fa-list"></i> Listado de reservas</h2>
                    <p>Administra las reservas registradas en el sistema.</p>
                </div>

                <span class="reservas-count">
                    <i class="fas fa-calendar-check"></i>
                    ${reservas.size()} registros
                </span>
            </div>

            <div class="reservas-table-container">
                <table class="reservas-table">

                    <thead>
                        <tr>
                            <th>ID</th>
                            <th>Cliente</th>
                            <th>Cancha</th>
                            <th>Fecha</th>
                            <th>Horario</th>
                            <th>Monto</th>
                            <th>Estado</th>
                            <th>Acciones</th>
                        </tr>
                    </thead>

                    <tbody id="reservasTableBody">

                        <c:forEach var="r" items="${reservas}">
                            <tr data-estado="${r.estado}"
                                data-fecha="${r.fechaReserva}">

                                <td>
                                    <span class="reserva-id">#${r.id}</span>
                                </td>

                                <td>
                                    <div class="reserva-client">
                                        <span class="reserva-client-name">
                                            ${r.usuario.nombres} ${r.usuario.apellidos}
                                        </span>
                                        <small>Cliente registrado</small>
                                    </div>
                                </td>

                                <td>
                                    <div class="reserva-court">
                                        <i class="fas fa-futbol"></i>
                                        ${r.cancha.nombre}
                                    </div>
                                </td>

                                <td>
                                    <span class="reserva-date">
                                        ${r.fechaReserva.dayOfMonth}/${r.fechaReserva.monthValue}/${r.fechaReserva.year}
                                    </span>
                                </td>

                                <td>
                                    <span class="reserva-time">
                                        <i class="far fa-clock"></i>
                                        ${r.horaInicio} - ${r.horaFin}
                                    </span>
                                </td>

                                <td>
                                    <strong class="reserva-amount">
                                        S/ ${r.montoTotal}
                                    </strong>
                                </td>

                                <td>
                                    <span class="badge-estado badge-${r.estado}">
                                        <c:choose>
                                            <c:when test="${r.estado == 'PENDIENTE'}">
                                                <i class="fas fa-hourglass-half"></i>
                                            </c:when>
                                            <c:when test="${r.estado == 'CONFIRMADA'}">
                                                <i class="fas fa-check-circle"></i>
                                            </c:when>
                                            <c:when test="${r.estado == 'FINALIZADA'}">
                                                <i class="fas fa-flag-checkered"></i>
                                            </c:when>
                                            <c:when test="${r.estado == 'ANULADA'}">
                                                <i class="fas fa-ban"></i>
                                            </c:when>
                                        </c:choose>
                                        ${r.estado}
                                    </span>
                                </td>

                                <td>
                                    <div class="reserva-actions">

                                        <form action="${pageContext.request.contextPath}/admin/reservas/estado/${r.id}"
                                              method="post"
                                              class="reserva-status-form">

                                            <label for="estado-${r.id}">Cambiar estado</label>

                                            <select id="estado-${r.id}"
                                                    name="estado"
                                                    class="select-estado"
                                                    onchange="this.form.submit()">

                                                <option value="PENDIENTE"
                                                    ${r.estado == 'PENDIENTE' ? 'selected' : ''}>
                                                    Pendiente
                                                </option>

                                                <option value="CONFIRMADA"
                                                    ${r.estado == 'CONFIRMADA' ? 'selected' : ''}>
                                                    Confirmada
                                                </option>

                                                <option value="FINALIZADA"
                                                    ${r.estado == 'FINALIZADA' ? 'selected' : ''}>
                                                    Finalizada
                                                </option>

                                                <option value="ANULADA"
                                                    ${r.estado == 'ANULADA' ? 'selected' : ''}>
                                                    Anulada
                                                </option>
                                            </select>
                                        </form>

                                        <div class="reserva-document-actions">
                                            <a href="${pageContext.request.contextPath}/admin/facturas/generar/${r.id}"
                                               class="reserva-document-btn invoice"
                                               title="Generar factura">
                                                <i class="fas fa-file-invoice"></i>
                                                Factura
                                            </a>

                                            <a href="${pageContext.request.contextPath}/admin/facturas/boleta/${r.id}"
                                               class="reserva-document-btn receipt"
                                               title="Generar boleta">
                                                <i class="fas fa-receipt"></i>
                                                Boleta
                                            </a>
                                        </div>

                                    </div>
                                </td>

                            </tr>
                        </c:forEach>

                        <c:if test="${empty reservas}">
                            <tr>
                                <td colspan="8">
                                    <div class="reservas-empty">
                                        <i class="fas fa-calendar-xmark"></i>
                                        <h3>No hay reservas registradas</h3>
                                        <p>Cuando se registren reservas, aparecerán en este listado.</p>
                                    </div>
                                </td>
                            </tr>
                        </c:if>

                    </tbody>
                </table>
            </div>

            <div class="reservas-no-results" id="reservasNoResults" style="display:none;">
                <i class="fas fa-search"></i>
                <p>No se encontraron reservas con los filtros seleccionados.</p>
            </div>

            <div class="reservas-table-footer">
                <span>Panel de administración CanchaGO</span>
                <span><i class="fas fa-shield-halved"></i> Gestión de reservas</span>
            </div>

        </section>

    </main>
</div>

<!-- FILTROS DE RESERVAS -->
<script>
document.addEventListener('DOMContentLoaded', function () {

    const estadoFilter = document.getElementById('estadoFilter');
    const fechaFilter = document.getElementById('fechaFilter');
    const limpiarFiltros = document.getElementById('limpiarFiltros');
    const tableBody = document.getElementById('reservasTableBody');
    const noResults = document.getElementById('reservasNoResults');

    const rows = Array.from(tableBody.querySelectorAll('tr[data-estado]'));

    function filterRows() {
        const estado = estadoFilter.value;
        const fecha = fechaFilter.value;
        let visibles = 0;

        rows.forEach(function (row) {
            const rowEstado = row.getAttribute('data-estado');
            const rowFecha = row.getAttribute('data-fecha');

            const coincideEstado = estado === 'todos' || rowEstado === estado;
            const coincideFecha = !fecha || rowFecha === fecha;
            const mostrar = coincideEstado && coincideFecha;

            row.style.display = mostrar ? '' : 'none';

            if (mostrar) {
                visibles++;
            }
        });

        noResults.style.display =
            rows.length > 0 && visibles === 0 ? 'flex' : 'none';
    }

    estadoFilter.addEventListener('change', filterRows);
    fechaFilter.addEventListener('change', filterRows);

    limpiarFiltros.addEventListener('click', function () {
        estadoFilter.value = 'todos';
        fechaFilter.value = '';
        filterRows();
    });

});
</script>

</body>
</html>
