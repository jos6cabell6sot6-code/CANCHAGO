
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt"%>

<!DOCTYPE html>
<html lang="es">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>CanchaGO - Panel Administrador</title>

    <!-- FUENTE POPPINS -->
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700;800&display=swap"
          rel="stylesheet">

    <!-- FONT AWESOME -->
    <link rel="stylesheet"
          href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0-beta3/css/all.min.css">

    <!-- CSS GENERAL -->
    <link rel="stylesheet"
          href="${pageContext.request.contextPath}/css/styles.css">

    <!-- CSS DEL DASHBOARD -->
    <link rel="stylesheet"
          href="${pageContext.request.contextPath}/css/admin/dashboard.css">

</head>

<body class="admin-body">

<div class="admin-container">

    <!-- =========================================
         MENÚ LATERAL ADMINISTRATIVO
    ========================================== -->

    <aside class="admin-sidebar">

        <!-- LOGOTIPO -->

        <div class="sidebar-header">

            <i class="fas fa-futbol"></i>

            <h3>Cancha<span>GO</span></h3>

            <p>Panel Administrativo</p>

        </div>

        <!-- NAVEGACIÓN -->

        <nav class="sidebar-nav">

            <ul>

                <!-- DASHBOARD -->

                <li>
                    <a href="${pageContext.request.contextPath}/admin/dashboard"
                       class="active">
                        <i class="fas fa-tachometer-alt"></i>
                        <span>Dashboard</span>
                    </a>
                </li>

                <!-- USUARIOS -->

                <li>
                    <a href="${pageContext.request.contextPath}/admin/usuarios">
                        <i class="fas fa-users"></i>
                        <span>Usuarios</span>
                    </a>
                </li>

                <!-- CANCHAS -->

                <li>
                    <a href="${pageContext.request.contextPath}/admin/canchas">
                        <i class="fas fa-futbol"></i>
                        <span>Canchas</span>
                    </a>
                </li>

                <!-- SEDES -->

                <li>
                    <a href="${pageContext.request.contextPath}/admin/sedes"
                       class="menu-sedes">
                        <i class="fas fa-building"></i>
                        <span>Sedes</span>
                    </a>
                </li>

                <!-- RESERVAS -->

                <li>
                    <a href="${pageContext.request.contextPath}/admin/reservas">
                        <i class="fas fa-calendar-check"></i>
                        <span>Reservas</span>
                    </a>
                </li>

                <!-- HORARIOS -->

                <li>
                    <a href="${pageContext.request.contextPath}/admin/horarios"
                       class="menu-horarios">
                        <i class="fas fa-clock"></i>
                        <span>Gestión de Horarios</span>
                    </a>
                </li>

                <!-- EVENTOS -->

                <li>
                    <a href="${pageContext.request.contextPath}/admin/eventos">
                        <i class="fas fa-calendar-alt"></i>
                        <span>Eventos</span>
                    </a>
                </li>

                <!-- INSERTAR CANCHA -->

                <li>
                    <a href="${pageContext.request.contextPath}/admin/canchas/nueva">
                        <i class="fas fa-plus-circle"></i>
                        <span>Insertar Cancha</span>
                    </a>
                </li>

                <!-- INSERTAR USUARIO -->

                <li>
                    <a href="${pageContext.request.contextPath}/registro">
                        <i class="fas fa-user-plus"></i>
                        <span>Insertar Usuario</span>
                    </a>
                </li>

                <!-- CERRAR SESIÓN -->

                <li>
                    <a href="${pageContext.request.contextPath}/logout">
                        <i class="fas fa-sign-out-alt"></i>
                        <span>Cerrar Sesión</span>
                    </a>
                </li>

            </ul>

        </nav>

    </aside>


    <!-- =========================================
         CONTENIDO PRINCIPAL
    ========================================== -->

    <main class="admin-main">

        <!-- ENCABEZADO -->

        <header class="admin-header">

            <h1>
                <i class="fas fa-tachometer-alt"></i>
                Dashboard
            </h1>

            <div class="admin-user">

                <i class="fas fa-user-shield"></i>

                <span>
                    <c:out value="${pageContext.request.userPrincipal.name}" />
                </span>

            </div>

        </header>


        <!-- =====================================
             ESTADÍSTICAS GENERALES
        ====================================== -->

        <section class="stats-grid">

            <!-- USUARIOS -->

            <div class="stat-card">

                <div class="stat-icon">
                    <i class="fas fa-users"></i>
                </div>

                <div class="stat-info">

                    <h3>
                        <c:out value="${totalUsuarios}" />
                    </h3>

                    <p>Usuarios Registrados</p>

                </div>

            </div>


            <!-- CANCHAS -->

            <div class="stat-card">

                <div class="stat-icon">
                    <i class="fas fa-futbol"></i>
                </div>

                <div class="stat-info">

                    <h3>
                        <c:out value="${totalCanchas}" />
                    </h3>

                    <p>Canchas</p>

                </div>

            </div>


            <!-- RESERVAS TOTALES -->

            <div class="stat-card">

                <div class="stat-icon">
                    <i class="fas fa-calendar-check"></i>
                </div>

                <div class="stat-info">

                    <h3>
                        <c:out value="${totalReservas}" />
                    </h3>

                    <p>Reservas Totales</p>

                </div>

            </div>


            <!-- RESERVAS PENDIENTES -->

            <div class="stat-card">

                <div class="stat-icon">
                    <i class="fas fa-clock"></i>
                </div>

                <div class="stat-info">

                    <h3>
                        <c:out value="${reservasPendientes}" />
                    </h3>

                    <p>Reservas Pendientes</p>

                </div>

            </div>

        </section>


        <!-- =====================================
             ACCIONES RÁPIDAS
        ====================================== -->

        <section class="quick-actions">

            <h2>
                <i class="fas fa-bolt"></i>
                Acciones Rápidas
            </h2>

            <div class="actions-grid">

                <!-- AGREGAR CANCHA -->

                <a href="${pageContext.request.contextPath}/admin/canchas/nueva"
                   class="action-btn">

                    <i class="fas fa-plus-circle"></i>

                    <span>Agregar Cancha</span>

                </a>


                <!-- AGREGAR USUARIO -->

                <a href="${pageContext.request.contextPath}/registro"
                   class="action-btn">

                    <i class="fas fa-user-plus"></i>

                    <span>Agregar Usuario</span>

                </a>


                <!-- GESTIONAR USUARIOS -->

                <a href="${pageContext.request.contextPath}/admin/usuarios"
                   class="action-btn">

                    <i class="fas fa-users"></i>

                    <span>Gestionar Usuarios</span>

                </a>


                <!-- VER RESERVAS -->

                <a href="${pageContext.request.contextPath}/admin/reservas"
                   class="action-btn">

                    <i class="fas fa-eye"></i>

                    <span>Ver Reservas</span>

                </a>


                <!-- GESTIONAR HORARIOS -->

                <a href="${pageContext.request.contextPath}/admin/horarios"
                   class="action-btn action-horarios">

                    <i class="fas fa-clock"></i>

                    <span>Gestionar Horarios</span>

                </a>


                <!-- GESTIONAR SEDES -->

                <a href="${pageContext.request.contextPath}/admin/sedes"
                   class="action-btn action-sedes">

                    <i class="fas fa-building"></i>

                    <span>Gestionar Sedes</span>

                </a>

            </div>

        </section>

    </main>

</div>

</body>

</html>
