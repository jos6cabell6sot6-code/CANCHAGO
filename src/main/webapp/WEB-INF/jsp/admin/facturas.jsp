<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<!DOCTYPE html>
<html lang="es">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>CANCHA LA 10 - Facturas</title>

    <!-- Google Fonts -->
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700;800&display=swap"
          rel="stylesheet">

    <!-- Font Awesome -->
    <link rel="stylesheet"
          href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0-beta3/css/all.min.css">

    <style>

        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            font-family: 'Poppins', sans-serif;
            background: #f4f5f7;
            color: #1f2937;
        }

        /* =========================
           CONTENEDOR PRINCIPAL
        ========================= */

        .admin-container {
            display: flex;
            min-height: 100vh;
        }

        /* =========================
           SIDEBAR
        ========================= */

        .admin-sidebar {
            width: 280px;
            background: #151515;
            color: white;
            min-height: 100vh;
            position: fixed;
            left: 0;
            top: 0;
            z-index: 1000;
        }

        .sidebar-header {
            text-align: center;
            padding: 32px 20px;
            border-bottom: 1px solid #2b2b2b;
        }

        .logo-circle {
            width: 58px;
            height: 58px;
            margin: auto;
            margin-bottom: 14px;
            border-radius: 50%;
            background: #ff1e3c;
            display: flex;
            justify-content: center;
            align-items: center;
            font-size: 25px;
            color: white;
        }

        .sidebar-header h3 {
            font-size: 20px;
            font-weight: 800;
            letter-spacing: 0.5px;
        }

        .sidebar-header h3 span {
            color: #ff1e3c;
        }

        .sidebar-header p {
            font-size: 12px;
            color: #a1a1a1;
            margin-top: 5px;
        }

        /* =========================
           MENÚ
        ========================= */

        .sidebar-nav {
            padding: 18px 12px;
        }

        .sidebar-nav ul {
            list-style: none;
        }

        .sidebar-nav li {
            margin-bottom: 7px;
        }

        .sidebar-nav a {
            display: flex;
            align-items: center;
            gap: 14px;
            padding: 14px 16px;
            text-decoration: none;
            color: #d1d1d1;
            border-radius: 12px;
            font-size: 14px;
            font-weight: 600;
            transition: 0.3s;
        }

        .sidebar-nav a i {
            width: 20px;
            text-align: center;
            font-size: 16px;
        }

        .sidebar-nav a:hover {
            background: #242424;
            color: white;
        }

        .sidebar-nav a.active {
            background: #ff1e3c;
            color: white;
        }

        .logout {
            margin-top: 25px;
            color: #ff4d63 !important;
        }

        .logout:hover {
            background: rgba(255, 30, 60, 0.12) !important;
        }

        /* =========================
           CONTENIDO
        ========================= */

        .admin-main {
            margin-left: 280px;
            width: calc(100% - 280px);
            padding: 32px 40px;
        }

        .page-header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 28px;
            padding-bottom: 20px;
            border-bottom: 1px solid #e5e7eb;
        }

        .page-title {
            display: flex;
            align-items: center;
            gap: 13px;
        }

        .page-title .icon {
            color: #ff1e3c;
            font-size: 25px;
        }

        .page-title h1 {
            font-size: 27px;
            font-weight: 800;
            color: #1f2937;
        }

        .page-title p {
            font-size: 13px;
            color: #8a8a8a;
            margin-top: 3px;
        }

        /* =========================
           TARJETA
        ========================= */

        .content-card {
            background: white;
            border-radius: 22px;
            padding: 24px;
            box-shadow: 0 8px 30px rgba(0,0,0,0.05);
        }

        /* =========================
           CABECERA DE TABLA
        ========================= */

        .table-title {
            display: flex;
            align-items: center;
            gap: 10px;
            margin-bottom: 22px;
            font-size: 16px;
            font-weight: 700;
            color: #1f2937;
        }

        .table-title i {
            color: #ff1e3c;
        }

        /* =========================
           TABLA
        ========================= */

        .table-responsive {
            overflow-x: auto;
        }

        table {
            width: 100%;
            border-collapse: collapse;
        }

        thead {
            background: #f8f8f8;
        }

        th {
            padding: 15px 14px;
            text-align: left;
            font-size: 11px;
            text-transform: uppercase;
            color: #4b5563;
            font-weight: 800;
            border-bottom: 1px solid #e5e7eb;
        }

        td {
            padding: 18px 14px;
            font-size: 13px;
            color: #4b5563;
            border-bottom: 1px solid #f0f0f0;
        }

        tbody tr {
            transition: 0.2s;
        }

        tbody tr:hover {
            background: #fff7f8;
        }

        /* =========================
           BADGES
        ========================= */

        .numero-factura {
            font-weight: 800;
            color: #374151;
        }

        .cliente {
            font-weight: 700;
            color: #374151;
        }

        .total {
            font-weight: 800;
            color: #1f2937;
        }

        .badge {
            display: inline-block;
            padding: 7px 14px;
            border-radius: 20px;
            font-size: 10px;
            font-weight: 800;
            text-transform: uppercase;
        }

        .badge-activa,
        .badge-emitida,
        .badge-pagada {
            background: #dcfce7;
            color: #16a34a;
        }

        .badge-pendiente {
            background: #fef3c7;
            color: #d97706;
        }

        .badge-anulada,
        .badge-cancelada {
            background: #fee2e2;
            color: #dc2626;
        }

        .badge-default {
            background: #e5e7eb;
            color: #6b7280;
        }

        /* =========================
           SIN FACTURAS
        ========================= */

        .empty-state {
            text-align: center;
            padding: 50px 20px;
            color: #9ca3af;
        }

        .empty-state i {
            font-size: 45px;
            color: #d1d5db;
            margin-bottom: 15px;
        }

        /* =========================
           RESPONSIVE
        ========================= */

        @media (max-width: 768px) {

            .admin-sidebar {
                width: 80px;
            }

            .sidebar-header h3,
            .sidebar-header p,
            .sidebar-nav span {
                display: none;
            }

            .sidebar-header {
                padding: 25px 10px;
            }

            .sidebar-nav a {
                justify-content: center;
                padding: 15px;
            }

            .admin-main {
                margin-left: 80px;
                width: calc(100% - 80px);
                padding: 25px 15px;
            }

            .page-title h1 {
                font-size: 21px;
            }

        }

    </style>

</head>

<body>

<div class="admin-container">

    <!-- =========================
         SIDEBAR
    ========================== -->

    <aside class="admin-sidebar">

        <div class="sidebar-header">

            <div class="logo-circle">
                <i class="fas fa-futbol"></i>
            </div>

            <h3>CANCHA <span>LA 10</span></h3>

            <p>Panel Administrador</p>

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
                    <a href="${pageContext.request.contextPath}/admin/reservas">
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
                        <span>Punto de Venta</span>
                    </a>
                </li>

                <li>
                    <a href="${pageContext.request.contextPath}/admin/productos">
                        <i class="fas fa-box"></i>
                        <span>Inventario</span>
                    </a>
                </li>

                <li>
                    <a href="#" class="active">
                        <i class="fas fa-file-invoice"></i>
                        <span>Facturas</span>
                    </a>
                </li>

                <li>
                    <a href="${pageContext.request.contextPath}/logout"
                       class="logout">
                        <i class="fas fa-sign-out-alt"></i>
                        <span>Cerrar Sesión</span>
                    </a>
                </li>

            </ul>

        </nav>

    </aside>


    <!-- =========================
         CONTENIDO
    ========================== -->

    <main class="admin-main">

        <div class="page-header">

            <div class="page-title">

                <i class="fas fa-file-invoice-dollar icon"></i>

                <div>
                    <h1>Facturas Emitidas</h1>
                    <p>Consulta y gestiona las facturas registradas</p>
                </div>

            </div>

        </div>


        <!-- TARJETA -->

        <div class="content-card">

            <div class="table-title">

                <i class="fas fa-list"></i>

                <span>Listado de Facturas</span>

            </div>


            <div class="table-responsive">

                <table>

                    <thead>

                    <tr>

                        <th>Número</th>
                        <th>Cliente</th>
                        <th>Fecha</th>
                        <th>Total</th>
                        <th>Estado</th>

                    </tr>

                    </thead>


                    <tbody>

                    <c:forEach var="f" items="${facturas}">

                        <tr>

                            <td class="numero-factura">
                                ${f.numero}
                            </td>

                            <td class="cliente">
                                ${f.cliente}
                            </td>

                            <td>
                                <i class="far fa-calendar-alt"
                                   style="color:#ff1e3c; margin-right:6px;">
                                </i>

                                ${f.fecha}
                            </td>

                            <td class="total">
                                S/ ${f.total}
                            </td>

                            <td>

                                <span class="badge
                                    <c:choose>
                                        <c:when test="${f.estado == 'PAGADA'}">
                                            badge-pagada
                                        </c:when>

                                        <c:when test="${f.estado == 'EMITIDA'}">
                                            badge-emitida
                                        </c:when>

                                        <c:when test="${f.estado == 'PENDIENTE'}">
                                            badge-pendiente
                                        </c:when>

                                        <c:when test="${f.estado == 'ANULADA'}">
                                            badge-anulada
                                        </c:when>

                                        <c:otherwise>
                                            badge-default
                                        </c:otherwise>
                                    </c:choose>
                                ">
                                    ${f.estado}
                                </span>

                            </td>

                        </tr>

                    </c:forEach>


                    <!-- CUANDO NO HAY FACTURAS -->

                    <c:if test="${empty facturas}">

                        <tr>

                            <td colspan="5">

                                <div class="empty-state">

                                    <i class="fas fa-file-invoice"></i>

                                    <h3>No hay facturas registradas</h3>

                                    <p>
                                        Las facturas emitidas aparecerán aquí.
                                    </p>

                                </div>

                            </td>

                        </tr>

                    </c:if>

                    </tbody>

                </table>

            </div>

        </div>

    </main>

</div>

</body>
</html>