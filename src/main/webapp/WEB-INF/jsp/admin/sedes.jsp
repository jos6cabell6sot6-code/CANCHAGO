
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<!DOCTYPE html>
<html lang="es">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>CanchaGO - Gestión de Sedes</title>

    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700;800&display=swap"
          rel="stylesheet">

    <link rel="stylesheet"
          href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">

    <!-- Estilos generales -->
    <link rel="stylesheet"
          href="${pageContext.request.contextPath}/css/styles.css">

    <!-- Estilos compartidos del administrador -->
    <link rel="stylesheet"
          href="${pageContext.request.contextPath}/css/admin/dashboard.css">

    <!-- Estilos exclusivos de Gestión de Sedes -->
    <link rel="stylesheet"
          href="${pageContext.request.contextPath}/css/admin/sedes.css">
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
                    <a href="${pageContext.request.contextPath}/admin/sedes" class="active">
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
                    <a href="${pageContext.request.contextPath}/admin/inventario">
                        <i class="fas fa-boxes-stacked"></i>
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
    <main class="admin-main sedes-page">

        <!-- ENCABEZADO -->
        <header class="admin-header">

            <h1>
                <i class="fas fa-building"></i>
                Gestión de Sedes
            </h1>

            <div class="sedes-admin-user">
                <i class="fas fa-user-circle"></i>
                <span>Administrador</span>
            </div>

        </header>

        <!-- MENSAJES -->
        <c:if test="${not empty mensaje}">
            <div class="sedes-alert sedes-alert-success">
                <i class="fas fa-check-circle"></i>
                <c:out value="${mensaje}"/>
            </div>
        </c:if>

        <c:if test="${not empty error}">
            <div class="sedes-alert sedes-alert-error">
                <i class="fas fa-exclamation-circle"></i>
                <c:out value="${error}"/>
            </div>
        </c:if>

        <!-- INTRODUCCIÓN -->
        <section class="sedes-heading">

            <div>
                <h2>Administración de sedes</h2>
                <p>Gestiona las ubicaciones y los datos de contacto de CanchaGO.</p>
            </div>

            <div class="sedes-heading-icon">
                <i class="fas fa-map-location-dot"></i>
            </div>

        </section>

        <!-- ESTADÍSTICAS -->
        <section class="sedes-stats">

            <!-- TOTAL -->
            <article class="sedes-stat-card">

                <div class="sedes-stat-icon">
                    <i class="fas fa-building"></i>
                </div>

                <div class="sedes-stat-info">
                    <h3>${sedes.size()}</h3>
                    <p>Total de sedes</p>
                </div>

            </article>

            <!-- ACTIVAS -->
            <article class="sedes-stat-card">

                <div class="sedes-stat-icon">
                    <i class="fas fa-circle-check"></i>
                </div>

                <div class="sedes-stat-info">
                    <h3>
                        <c:set var="activas" value="0"/>

                        <c:forEach items="${sedes}" var="s">
                            <c:if test="${s.estado == 'ACTIVA'}">
                                <c:set var="activas" value="${activas + 1}"/>
                            </c:if>
                        </c:forEach>

                        ${activas}
                    </h3>
                    <p>Sedes activas</p>
                </div>

            </article>

            <!-- INACTIVAS -->
            <article class="sedes-stat-card">

                <div class="sedes-stat-icon">
                    <i class="fas fa-ban"></i>
                </div>

                <div class="sedes-stat-info">
                    <h3>
                        <c:set var="inactivas" value="0"/>

                        <c:forEach items="${sedes}" var="s">
                            <c:if test="${s.estado == 'INACTIVA'}">
                                <c:set var="inactivas" value="${inactivas + 1}"/>
                            </c:if>
                        </c:forEach>

                        ${inactivas}
                    </h3>
                    <p>Sedes inactivas</p>
                </div>

            </article>

        </section>

        <!-- LISTADO DE SEDES -->
        <section class="sedes-content-card">

            <div class="sedes-content-header">

                <div>
                    <h2>
                        <i class="fas fa-list"></i>
                        Listado de sedes
                    </h2>

                    <p>Consulta y administra las sedes registradas.</p>
                </div>

                <a href="${pageContext.request.contextPath}/admin/sedes/nueva"
                   class="sedes-btn-primary">

                    <i class="fas fa-plus"></i>
                    Nueva sede

                </a>

            </div>

            <!-- BUSCADOR -->
            <div class="sedes-search">

                <i class="fas fa-search"></i>

                <input
                    type="text"
                    id="buscarSede"
                    placeholder="Buscar sede por nombre, dirección o correo..."
                    autocomplete="off">

            </div>

            <!-- TABLA -->
            <div class="sedes-table-wrapper">

                <table class="sedes-table" id="tablaSedes">

                    <thead>
                        <tr>
                            <th>ID / Sede</th>
                            <th>Dirección</th>
                            <th>Teléfono</th>
                            <th>Correo</th>
                            <th>Estado</th>
                            <th>Acciones</th>
                        </tr>
                    </thead>

                    <tbody>

                        <c:forEach items="${sedes}" var="sede">

                            <tr>

                                <!-- NOMBRE -->
                                <td>
                                    <div class="sede-name-cell">
                                        <span class="sede-avatar">
                                            <i class="fas fa-building"></i>
                                        </span>

                                        <div>
                                            <div class="sede-name">
                                                <c:out value="${sede.nombre}"/>
                                            </div>

                                            <div class="sede-id">
                                                Código: #${sede.id}
                                            </div>
                                        </div>
                                    </div>
                                </td>

                                <!-- DIRECCIÓN -->
                                <td>
                                    <div class="sede-data-cell">
                                        <i class="fas fa-location-dot"></i>
                                        <c:out value="${sede.direccion}"/>
                                    </div>
                                </td>

                                <!-- TELÉFONO -->
                                <td>
                                    <div class="sede-data-cell">
                                        <i class="fas fa-phone"></i>
                                        <c:out value="${sede.telefono}"/>
                                    </div>
                                </td>

                                <!-- CORREO -->
                                <td>
                                    <div class="sede-data-cell">
                                        <i class="fas fa-envelope"></i>
                                        <c:out value="${sede.correo}"/>
                                    </div>
                                </td>

                                <!-- ESTADO -->
                                <td>
                                    <c:choose>

                                        <c:when test="${sede.estado == 'ACTIVA'}">
                                            <span class="sedes-badge sedes-badge-active">
                                                <i class="fas fa-circle-check"></i>
                                                ACTIVA
                                            </span>
                                        </c:when>

                                        <c:otherwise>
                                            <span class="sedes-badge sedes-badge-inactive">
                                                <i class="fas fa-circle-xmark"></i>
                                                INACTIVA
                                            </span>
                                        </c:otherwise>

                                    </c:choose>
                                </td>

                                <!-- ACCIONES -->
                                <td>

                                    <div class="sedes-actions">

                                        <!-- EDITAR -->
                                        <a href="${pageContext.request.contextPath}/admin/sedes/editar/${sede.id}"
                                           class="sedes-action-btn sedes-btn-edit"
                                           title="Editar sede">

                                            <i class="fas fa-pen"></i>

                                        </a>

                                        <!-- CAMBIAR ESTADO -->
                                        <form action="${pageContext.request.contextPath}/admin/sedes/cambiar-estado/${sede.id}"
                                              method="post">

                                            <c:if test="${_csrf != null}">
                                                <input type="hidden"
                                                       name="${_csrf.parameterName}"
                                                       value="${_csrf.token}"/>
                                            </c:if>

                                            <c:choose>

                                                <c:when test="${sede.estado == 'ACTIVA'}">

                                                    <input type="hidden"
                                                           name="estado"
                                                           value="INACTIVA"/>

                                                    <button type="submit"
                                                            class="sedes-action-btn sedes-btn-status"
                                                            title="Desactivar sede"
                                                            onclick="return confirm('¿Deseas desactivar esta sede?')">

                                                        <i class="fas fa-toggle-on"></i>

                                                    </button>

                                                </c:when>

                                                <c:otherwise>

                                                    <input type="hidden"
                                                           name="estado"
                                                           value="ACTIVA"/>

                                                    <button type="submit"
                                                            class="sedes-action-btn sedes-btn-status"
                                                            title="Activar sede">

                                                        <i class="fas fa-toggle-off"></i>

                                                    </button>

                                                </c:otherwise>

                                            </c:choose>

                                        </form>

                                        <!-- ELIMINAR -->
                                        <form action="${pageContext.request.contextPath}/admin/sedes/eliminar/${sede.id}"
                                              method="post"
                                              onsubmit="return confirm('¿Estás seguro de eliminar esta sede?')">

                                            <c:if test="${_csrf != null}">
                                                <input type="hidden"
                                                       name="${_csrf.parameterName}"
                                                       value="${_csrf.token}"/>
                                            </c:if>

                                            <button type="submit"
                                                    class="sedes-action-btn sedes-btn-delete"
                                                    title="Eliminar sede">

                                                <i class="fas fa-trash"></i>

                                            </button>

                                        </form>

                                    </div>

                                </td>

                            </tr>

                        </c:forEach>

                        <!-- SIN SEDES -->
                        <c:if test="${empty sedes}">

                            <tr class="sedes-empty-row">
                                <td colspan="6">

                                    <div class="sedes-empty">

                                        <i class="fas fa-building"></i>

                                        <h3>No hay sedes registradas</h3>

                                        <p>Registra tu primera sede para comenzar.</p>

                                        <a href="${pageContext.request.contextPath}/admin/sedes/nueva"
                                           class="sedes-btn-primary">

                                            <i class="fas fa-plus"></i>
                                            Registrar sede

                                        </a>

                                    </div>

                                </td>
                            </tr>

                        </c:if>

                    </tbody>

                </table>

            </div>

            <!-- SIN RESULTADOS DE BÚSQUEDA -->
            <div id="noSedesResults" class="sedes-no-results" style="display: none;">

                <i class="fas fa-search"></i>

                <h3>No se encontraron sedes</h3>

                <p>Prueba con otro nombre, dirección o correo.</p>

            </div>

        </section>

    </main>

</div>

<!-- BUSCADOR -->
<script>
document.addEventListener('DOMContentLoaded', function () {

    const buscarSede = document.getElementById('buscarSede');
    const tablaSedes = document.getElementById('tablaSedes');
    const noResults = document.getElementById('noSedesResults');

    if (!buscarSede || !tablaSedes) {
        return;
    }

    buscarSede.addEventListener('input', function () {

        const filtro = this.value.toLowerCase().trim();

        const filas = tablaSedes.querySelectorAll('tbody tr:not(.sedes-empty-row)');

        let visibles = 0;

        filas.forEach(function (fila) {

            const contenido = fila.textContent.toLowerCase();
            const coincide = contenido.includes(filtro);

            fila.style.display = coincide ? '' : 'none';

            if (coincide) {
                visibles++;
            }

        });

        if (noResults) {
            noResults.style.display =
                filas.length > 0 && visibles === 0 ? 'flex' : 'none';
        }

    });

});
</script>

</body>
</html>
