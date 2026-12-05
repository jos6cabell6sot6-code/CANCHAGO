<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt"%>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>SportReserve - Panel Administrador</title>
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700;800&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0-beta3/css/all.min.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/styles.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/vistas/admin-1.css">
</head>
<body class="admin-body">

<div class="admin-container">
    <!-- Sidebar -->
    <aside class="admin-sidebar">
        <div class="sidebar-header">
            <i class="fas fa-futbol"></i>
            <h3>SportReserve</h3>
            <p>Panel Admin</p>
        </div>
        <nav class="sidebar-nav">
            <ul>
                <li><a href="${pageContext.request.contextPath}/admin/dashboard" class="active"><i class="fas fa-tachometer-alt"></i> <span>Dashboard</span></a></li>
                <li><a href="${pageContext.request.contextPath}/admin/listar-usuarios"><i class="fas fa-users"></i> <span>Usuarios</span></a></li>
                <li><a href="${pageContext.request.contextPath}/admin/listar-canchas"><i class="fas fa-table-tennis"></i> <span>Canchas</span></a></li>
                <li><a href="${pageContext.request.contextPath}/admin/reservas"><i class="fas fa-calendar-check"></i> <span>Reservas</span></a></li>
                <li><a href="${pageContext.request.contextPath}/admin/eventos"><i class="fas fa-calendar-alt"></i> <span>Eventos</span></a></li>
                <li><a href="${pageContext.request.contextPath}/admin/insertar-cancha"><i class="fas fa-plus-circle"></i> <span>Insertar Cancha</span></a></li>
                <li><a href="${pageContext.request.contextPath}/admin/insertar-usuario"><i class="fas fa-user-plus"></i> <span>Insertar Usuario</span></a></li>
                <li><a href="${pageContext.request.contextPath}/logout"><i class="fas fa-sign-out-alt"></i> <span>Cerrar Sesión</span></a></li>
            </ul>
        </nav>
    </aside>

    <!-- Main Content -->
    <main class="admin-main">
        <div class="admin-header">
            <h1><i class="fas fa-tachometer-alt"></i> Dashboard</h1>
            <div class="admin-user">
                <i class="fas fa-user-shield"></i>
                <span>${pageContext.request.userPrincipal.name}</span>
            </div>
        </div>

        <!-- Estadísticas -->
        <div class="stats-grid">
            <div class="stat-card">
                <div class="stat-icon"><i class="fas fa-users"></i></div>
                <div class="stat-info">
                    <h3 id="totalUsuarios">${totalUsuarios != null ? totalUsuarios : 0}</h3>
                    <p>Usuarios Registrados</p>
                </div>
            </div>
            <div class="stat-card">
                <div class="stat-icon"><i class="fas fa-table-tennis"></i></div>
                <div class="stat-info">
                    <h3 id="totalCanchas">${totalCanchas != null ? totalCanchas : 0}</h3>
                    <p>Canchas</p>
                </div>
            </div>
            <div class="stat-card">
                <div class="stat-icon"><i class="fas fa-calendar-check"></i></div>
                <div class="stat-info">
                    <h3 id="totalReservas">${totalReservas != null ? totalReservas : 0}</h3>
                    <p>Reservas Totales</p>
                </div>
            </div>
            <div class="stat-card">
                <div class="stat-icon"><i class="fas fa-clock"></i></div>
                <div class="stat-info">
                    <h3 id="reservasPendientes">${reservasPendientes != null ? reservasPendientes : 0}</h3>
                    <p>Reservas Pendientes</p>
                </div>
            </div>
        </div>

        <!-- Acciones Rápidas -->
        <div class="quick-actions">
            <h2><i class="fas fa-bolt"></i> Acciones Rápidas</h2>
            <div class="actions-grid">
                <a href="${pageContext.request.contextPath}/admin/insertar-cancha" class="action-btn">
                    <i class="fas fa-plus-circle"></i> <span>Agregar Cancha</span>
                </a>
                <a href="${pageContext.request.contextPath}/admin/insertar-usuario" class="action-btn">
                    <i class="fas fa-user-plus"></i> <span>Agregar Usuario</span>
                </a>
                <a href="${pageContext.request.contextPath}/admin/listar-usuarios" class="action-btn">
                    <i class="fas fa-users"></i> <span>Gestionar Usuarios</span>
                </a>
                <a href="${pageContext.request.contextPath}/admin/reservas" class="action-btn">
                    <i class="fas fa-eye"></i> <span>Ver Reservas</span>
                </a>
            </div>
        </div>

        <!-- Reservas Recientes -->
        <div class="recent-section">
            <h3><i class="fas fa-history"></i> Reservas Recientes</h3>
            <table class="recent-table">
                <thead>
                    <tr>
                        <th>ID</th>
                        <th>Cliente</th>
                        <th>Cancha</th>
                        <th>Fecha</th>
                        <th>Estado</th>
                    </tr>
                </thead>
                <tbody>
                    <c:forEach var="r" items="${reservasRecientes}" varStatus="status">
                        <c:if test="${status.index < 5}">
                            <tr>
                                <td>${r.id}</td>
                                <td>${r.usuario.nombres} ${r.usuario.apellidos}</td>
                                <td>${r.cancha.nombre}</td>
                                <td>${r.fechaReserva.dayOfMonth}/${r.fechaReserva.monthValue}/${r.fechaReserva.year}</td>
                                <td><span class="estado-badge estado-${r.estado}">${r.estado}</span></td>
                            </tr>
                        </c:if>
                    </c:forEach>
                    <c:if test="${empty reservasRecientes}">
                        <tr>
                            <td colspan="5" style="text-align:center;">No hay reservas recientes</td>
                        </tr>
                    </c:if>
                </tbody>
            </table>
            <div class="view-all">
                <a href="${pageContext.request.contextPath}/admin/reservas">Ver todas las reservas <i class="fas fa-arrow-right"></i></a>
            </div>
        </div>
    </main>
</div>

</body>
</html>
