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
    <style>
        .admin-body {
            background: linear-gradient(135deg, #0a0f1e 0%, #0f172a 100%);
            min-height: 100vh;
        }
        .admin-container {
            display: flex;
            min-height: 100vh;
        }
        /* Sidebar */
        .admin-sidebar {
            width: 280px;
            background: rgba(10, 20, 40, 0.95);
            backdrop-filter: blur(10px);
            border-right: 1px solid rgba(0, 255, 255, 0.2);
            position: fixed;
            height: 100vh;
            overflow-y: auto;
            transition: all 0.3s ease;
        }
        .sidebar-header {
            text-align: center;
            padding: 1.5rem;
            border-bottom: 1px solid rgba(0, 255, 255, 0.2);
        }
        .sidebar-header i {
            font-size: 2.5rem;
            color: #0ff;
        }
        .sidebar-header h3 {
            margin-top: 0.5rem;
            font-size: 1.2rem;
        }
        .sidebar-header p {
            font-size: 0.8rem;
            color: #0ff;
            opacity: 0.8;
        }
        .sidebar-nav ul {
            list-style: none;
            padding: 1rem 0;
        }
        .sidebar-nav ul li a {
            display: flex;
            align-items: center;
            gap: 1rem;
            padding: 0.8rem 1.5rem;
            color: #fff;
            text-decoration: none;
            transition: all 0.3s ease;
            border-left: 3px solid transparent;
        }
        .sidebar-nav ul li a:hover {
            background: rgba(0, 255, 255, 0.1);
            border-left-color: #0ff;
        }
        .sidebar-nav ul li a.active {
            background: rgba(0, 255, 255, 0.15);
            border-left-color: #0ff;
            color: #0ff;
        }
        .sidebar-nav ul li a i {
            width: 25px;
            font-size: 1.1rem;
        }
        /* Main Content */
        .admin-main {
            flex: 1;
            margin-left: 280px;
            padding: 1.5rem;
        }
        .admin-header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 2rem;
            padding-bottom: 1rem;
            border-bottom: 1px solid rgba(0, 255, 255, 0.2);
        }
        .admin-header h1 {
            font-size: 1.8rem;
            display: flex;
            align-items: center;
            gap: 0.8rem;
        }
        .admin-header h1 i {
            color: #0ff;
        }
        .admin-user {
            display: flex;
            align-items: center;
            gap: 0.8rem;
            background: rgba(0, 255, 255, 0.1);
            padding: 0.5rem 1rem;
            border-radius: 30px;
        }
        .admin-user i {
            color: #0ff;
        }
        /* Stats Grid */
        .stats-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(240px, 1fr));
            gap: 1.5rem;
            margin-bottom: 2rem;
        }
        .stat-card {
            background: rgba(20, 30, 55, 0.7);
            backdrop-filter: blur(10px);
            border-radius: 25px;
            padding: 1.5rem;
            display: flex;
            align-items: center;
            gap: 1rem;
            border: 1px solid rgba(0, 255, 255, 0.2);
            transition: all 0.3s ease;
        }
        .stat-card:hover {
            transform: translateY(-5px);
            border-color: rgba(0, 255, 255, 0.5);
        }
        .stat-icon {
            width: 60px;
            height: 60px;
            background: rgba(0, 255, 255, 0.15);
            border-radius: 20px;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 1.8rem;
            color: #0ff;
        }
        .stat-info h3 {
            font-size: 1.8rem;
            margin-bottom: 0.2rem;
        }
        .stat-info p {
            color: #aaa;
            font-size: 0.9rem;
        }
        /* Quick Actions */
        .quick-actions {
            margin-top: 2rem;
        }
        .quick-actions h2 {
            font-size: 1.2rem;
            margin-bottom: 1rem;
            display: flex;
            align-items: center;
            gap: 0.5rem;
        }
        .quick-actions h2 i {
            color: #0ff;
        }
        .actions-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(200px, 1fr));
            gap: 1rem;
        }
        .action-btn {
            display: flex;
            align-items: center;
            gap: 0.8rem;
            padding: 1rem;
            background: rgba(0, 0, 0, 0.3);
            border-radius: 20px;
            text-decoration: none;
            color: #fff;
            transition: all 0.3s ease;
            border: 1px solid rgba(0, 255, 255, 0.2);
        }
        .action-btn:hover {
            background: rgba(0, 255, 255, 0.1);
            transform: translateY(-3px);
            border-color: rgba(0, 255, 255, 0.5);
        }
        .action-btn i {
            font-size: 1.3rem;
            color: #0ff;
        }
        /* Recent Reservations */
        .recent-section {
            margin-top: 2rem;
            background: rgba(20, 30, 55, 0.7);
            backdrop-filter: blur(10px);
            border-radius: 25px;
            padding: 1.5rem;
            border: 1px solid rgba(0, 255, 255, 0.2);
        }
        .recent-section h3 {
            margin-bottom: 1rem;
            display: flex;
            align-items: center;
            gap: 0.5rem;
        }
        .recent-section h3 i {
            color: #0ff;
        }
        .recent-table {
            width: 100%;
            border-collapse: collapse;
        }
        .recent-table th, .recent-table td {
            padding: 0.8rem;
            text-align: left;
            border-bottom: 1px solid rgba(255, 255, 255, 0.05);
        }
        .recent-table th {
            color: #0ff;
            font-weight: 600;
        }
        .estado-badge {
            display: inline-block;
            padding: 4px 12px;
            border-radius: 20px;
            font-size: 0.7rem;
            font-weight: 600;
        }
        .estado-PENDIENTE { background: rgba(255,193,7,0.2); color: #ffc107; }
        .estado-CONFIRMADA { background: rgba(0,123,255,0.2); color: #007bff; }
        .estado-PAGADA { background: rgba(40,167,69,0.2); color: #28a745; }
        .estado-CANCELADA { background: rgba(220,53,69,0.2); color: #dc3545; }
        .view-all {
            text-align: center;
            margin-top: 1rem;
        }
        .view-all a {
            color: #0ff;
            text-decoration: none;
        }
        .view-all a:hover {
            text-decoration: underline;
        }
        @media (max-width: 768px) {
            .admin-sidebar {
                width: 80px;
            }
            .admin-sidebar .sidebar-header h3,
            .admin-sidebar .sidebar-header p,
            .sidebar-nav ul li a span {
                display: none;
            }
            .sidebar-nav ul li a {
                justify-content: center;
                padding: 0.8rem;
            }
            .sidebar-nav ul li a i {
                margin: 0;
            }
            .admin-main {
                margin-left: 80px;
            }
            .stats-grid {
                grid-template-columns: 1fr;
            }
            .actions-grid {
                grid-template-columns: 1fr;
            }
            .recent-table th, .recent-table td {
                padding: 0.5rem;
                font-size: 0.8rem;
            }
        }
    </style>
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