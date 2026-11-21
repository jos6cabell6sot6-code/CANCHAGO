
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>

<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>CanchaGO - Gestión de Eventos</title>

    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700;800&display=swap"
          rel="stylesheet">

    <link rel="stylesheet"
          href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">

    <link rel="stylesheet"
          href="${pageContext.request.contextPath}/css/styles.css">

    <link rel="stylesheet"
          href="${pageContext.request.contextPath}/css/admin/dashboard.css">

    <link rel="stylesheet"
          href="${pageContext.request.contextPath}/css/admin/eventos.css">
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
                    <a href="${pageContext.request.contextPath}/admin/reservas">
                        <i class="fas fa-calendar-check"></i>
                        <span>Reservas</span>
                    </a>
                </li>

                <li>
                    <a href="${pageContext.request.contextPath}/admin/eventos" class="active">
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
    <main class="admin-main eventos-page">

        <!-- ENCABEZADO -->
        <header class="eventos-page-header">
            <div>
                <h1>
                    <i class="fas fa-calendar-days"></i>
                    Gestión de Eventos
                </h1>
                <p>Administra y organiza los eventos deportivos de CanchaGO.</p>
            </div>

            <a href="${pageContext.request.contextPath}/admin/eventos/nuevo"
               class="btn-primary-evento">
                <i class="fas fa-plus"></i>
                Nuevo Evento
            </a>
        </header>

        <!-- RESUMEN -->
        <section class="eventos-summary">

            <div class="evento-summary-card">
                <div class="evento-summary-icon green">
                    <i class="fas fa-calendar-alt"></i>
                </div>
                <div>
                    <strong>${eventos.size()}</strong>
                    <span>Total de eventos</span>
                </div>
            </div>

            <div class="evento-summary-card">
                <div class="evento-summary-icon yellow">
                    <i class="fas fa-hourglass-start"></i>
                </div>
                <div>
                    <c:set var="proximos" value="0"/>
                    <c:forEach var="e" items="${eventos}">
                        <c:if test="${e.estado == 'PROXIMO'}">
                            <c:set var="proximos" value="${proximos + 1}"/>
                        </c:if>
                    </c:forEach>
                    <strong>${proximos}</strong>
                    <span>Próximos</span>
                </div>
            </div>

            <div class="evento-summary-card">
                <div class="evento-summary-icon blue">
                    <i class="fas fa-play-circle"></i>
                </div>
                <div>
                    <c:set var="enCurso" value="0"/>
                    <c:forEach var="e" items="${eventos}">
                        <c:if test="${e.estado == 'EN_CURSO'}">
                            <c:set var="enCurso" value="${enCurso + 1}"/>
                        </c:if>
                    </c:forEach>
                    <strong>${enCurso}</strong>
                    <span>En curso</span>
                </div>
            </div>

            <div class="evento-summary-card">
                <div class="evento-summary-icon red">
                    <i class="fas fa-ban"></i>
                </div>
                <div>
                    <c:set var="cancelados" value="0"/>
                    <c:forEach var="e" items="${eventos}">
                        <c:if test="${e.estado == 'CANCELADO'}">
                            <c:set var="cancelados" value="${cancelados + 1}"/>
                        </c:if>
                    </c:forEach>
                    <strong>${cancelados}</strong>
                    <span>Cancelados</span>
                </div>
            </div>

        </section>

        <!-- FILTROS -->
        <section class="eventos-filter-card">

            <div class="eventos-section-heading">
                <div>
                    <h2><i class="fas fa-filter"></i> Filtrar eventos</h2>
                    <p>Selecciona un estado para encontrar eventos específicos.</p>
                </div>
            </div>

            <div class="eventos-filters">
                <div class="evento-filter-group">
                    <label for="estadoFilter">Estado del evento</label>

                    <select id="estadoFilter">
                        <option value="todos">Todos los estados</option>
                        <option value="PROXIMO">Próximo</option>
                        <option value="EN_CURSO">En curso</option>
                        <option value="FINALIZADO">Finalizado</option>
                        <option value="CANCELADO">Cancelado</option>
                    </select>
                </div>

                <button type="button" class="evento-clear-btn" id="limpiarFiltro">
                    <i class="fas fa-rotate-left"></i>
                    Limpiar filtro
                </button>
            </div>

        </section>

        <!-- TABLA -->
        <section class="eventos-table-card">

            <div class="eventos-table-heading">
                <div>
                    <h2><i class="fas fa-list"></i> Listado de eventos</h2>
                    <p>Consulta y administra los eventos registrados.</p>
                </div>

                <span class="eventos-count">
                    <i class="fas fa-calendar-check"></i>
                    ${eventos.size()} registros
                </span>
            </div>

            <div class="eventos-table-container">
                <table class="eventos-table">

                    <thead>
                        <tr>
                            <th>ID</th>
                            <th>Título</th>
                            <th>Fecha</th>
                            <th>Ubicación</th>
                            <th>Capacidad</th>
                            <th>Estado</th>
                            <th>Acciones</th>
                        </tr>
                    </thead>

                    <tbody id="eventosTableBody">

                        <c:forEach var="e" items="${eventos}">
                            <tr data-estado="${e.estado}">

                                <td>
                                    <span class="evento-id">#${e.id}</span>
                                </td>

                                <td>
                                    <div class="evento-title">
                                        <i class="fas fa-calendar-day"></i>
                                        ${e.titulo}
                                    </div>
                                </td>

                                <td>
                                    <span class="evento-date">
                                        <i class="far fa-calendar"></i>
                                        ${e.fechaEvento.dayOfMonth}/${e.fechaEvento.monthValue}/${e.fechaEvento.year}
                                    </span>
                                </td>

                                <td>
                                    <span class="evento-location">
                                        <i class="fas fa-map-marker-alt"></i>
                                        ${e.ubicacion}
                                    </span>
                                </td>

                                <td>
                                    <span class="evento-capacity">
                                        <i class="fas fa-users"></i>
                                        ${e.capacidad} personas
                                    </span>
                                </td>

                                <td>
                                    <span class="badge-evento badge-${e.estado}">
                                        <c:choose>
                                            <c:when test="${e.estado == 'PROXIMO'}">
                                                <i class="fas fa-hourglass-start"></i>
                                            </c:when>
                                            <c:when test="${e.estado == 'EN_CURSO'}">
                                                <i class="fas fa-play-circle"></i>
                                            </c:when>
                                            <c:when test="${e.estado == 'FINALIZADO'}">
                                                <i class="fas fa-check-circle"></i>
                                            </c:when>
                                            <c:when test="${e.estado == 'CANCELADO'}">
                                                <i class="fas fa-ban"></i>
                                            </c:when>
                                        </c:choose>
                                        ${e.estado}
                                    </span>
                                </td>

                                <td>
                                    <div class="evento-actions">

                                        <a href="${pageContext.request.contextPath}/admin/eventos/editar/${e.id}"
                                           class="evento-action-btn edit"
                                           title="Editar evento">
                                            <i class="fas fa-pen"></i>
                                            Editar
                                        </a>

                                        <a href="${pageContext.request.contextPath}/admin/eventos/eliminar/${e.id}"
                                           class="evento-action-btn delete"
                                           title="Eliminar evento"
                                           onclick="return confirm('¿Eliminar este evento?')">
                                            <i class="fas fa-trash"></i>
                                            Eliminar
                                        </a>

                                    </div>
                                </td>

                            </tr>
                        </c:forEach>

                        <c:if test="${empty eventos}">
                            <tr>
                                <td colspan="7">
                                    <div class="eventos-empty">
                                        <i class="fas fa-calendar-xmark"></i>
                                        <h3>No hay eventos registrados</h3>
                                        <p>Cuando registres un evento, aparecerá en este listado.</p>

                                        <a href="${pageContext.request.contextPath}/admin/eventos/nuevo"
                                           class="btn-primary-evento">
                                            <i class="fas fa-plus"></i>
                                            Registrar primer evento
                                        </a>
                                    </div>
                                </td>
                            </tr>
                        </c:if>

                    </tbody>
                </table>
            </div>

            <div class="eventos-no-results" id="eventosNoResults" style="display:none;">
                <i class="fas fa-search"></i>
                <p>No se encontraron eventos con el estado seleccionado.</p>
            </div>

            <footer class="eventos-table-footer">
                <span>Panel administrativo CanchaGO</span>
                <span><i class="fas fa-shield-halved"></i> Gestión de eventos</span>
            </footer>

        </section>

    </main>
</div>

<!-- FILTRO DE EVENTOS -->
<script>
document.addEventListener('DOMContentLoaded', function () {

    const estadoFilter = document.getElementById('estadoFilter');
    const limpiarFiltro = document.getElementById('limpiarFiltro');
    const tableBody = document.getElementById('eventosTableBody');
    const noResults = document.getElementById('eventosNoResults');

    const rows = Array.from(tableBody.querySelectorAll('tr[data-estado]'));

    function filtrarEventos() {
        const estado = estadoFilter.value;
        let visibles = 0;

        rows.forEach(function (row) {
            const rowEstado = row.getAttribute('data-estado');
            const mostrar = estado === 'todos' || rowEstado === estado;

            row.style.display = mostrar ? '' : 'none';

            if (mostrar) {
                visibles++;
            }
        });

        noResults.style.display =
            rows.length > 0 && visibles === 0 ? 'flex' : 'none';
    }

    estadoFilter.addEventListener('change', filtrarEventos);

    limpiarFiltro.addEventListener('click', function () {
        estadoFilter.value = 'todos';
        filtrarEventos();
    });

});
</script>

</body>
</html>
