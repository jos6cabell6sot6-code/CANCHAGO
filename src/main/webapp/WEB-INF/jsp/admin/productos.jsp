<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>

<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>Cancha La 10 - Inventario</title>

    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700;800&display=swap"
          rel="stylesheet">

    <link rel="stylesheet"
          href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0-beta3/css/all.min.css">

    <style>

        * {
            box-sizing: border-box;
        }

        body {
            margin: 0;
            font-family: 'Poppins', sans-serif;
            background: #f4f5f7;
            color: #222;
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
            width: 245px;
            background: #171717;
            color: white;
            position: fixed;
            height: 100vh;
            left: 0;
            top: 0;
        }

        .sidebar-header {
            text-align: center;
            padding: 32px 20px;
            border-bottom: 1px solid #333;
        }

        .logo-icon {
            width: 58px;
            height: 58px;
            background: #ff1f3d;
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            margin: auto;
            margin-bottom: 15px;
        }

        .logo-icon i {
            font-size: 26px;
            color: white;
        }

        .sidebar-header h3 {
            margin: 0;
            font-size: 21px;
            font-weight: 800;
        }

        .sidebar-header h3 span {
            color: #ff1f3d;
        }

        .sidebar-header p {
            margin-top: 5px;
            color: #aaa;
            font-size: 12px;
        }

        /* =========================
           MENU
        ========================= */

        .sidebar-nav {
            padding-top: 15px;
        }

        .sidebar-nav ul {
            list-style: none;
            padding: 0;
            margin: 0;
        }

        .sidebar-nav li {
            margin-bottom: 6px;
        }

        .sidebar-nav a {
            display: flex;
            align-items: center;
            gap: 15px;
            padding: 15px 25px;
            color: #ddd;
            text-decoration: none;
            font-size: 14px;
            font-weight: 500;
            transition: 0.3s;
        }

        .sidebar-nav a i {
            width: 20px;
            font-size: 16px;
        }

        .sidebar-nav a:hover {
            background: #222;
            color: white;
        }

        .sidebar-nav a.active {
            background: #ff1f3d;
            color: white;
            border-radius: 12px;
            margin: 0 10px;
            padding-left: 15px;
        }

        .logout {
            margin-top: 25px;
            color: #ff5267 !important;
        }

        /* =========================
           CONTENIDO
        ========================= */

        .admin-main {
            margin-left: 245px;
            width: calc(100% - 245px);
            padding: 32px 40px;
        }

        .admin-header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            border-bottom: 1px solid #e5e5e5;
            padding-bottom: 20px;
            margin-bottom: 28px;
        }

        .admin-header h1 {
            margin: 0;
            font-size: 26px;
            font-weight: 800;
            display: flex;
            align-items: center;
            gap: 12px;
        }

        .admin-header h1 i {
            color: #ff1f3d;
        }

        /* =========================
           BOTONES
        ========================= */

        .btn {
            border: none;
            cursor: pointer;
            text-decoration: none;
            font-family: inherit;
            font-weight: 600;
            transition: 0.3s;
        }

        .btn-primary {
            background: #ff1f3d;
            color: white;
            padding: 12px 20px;
            border-radius: 10px;
        }

        .btn-primary:hover {
            background: #df102b;
            transform: translateY(-2px);
        }

        .btn-warning {
            background: #f0f0f0;
            color: #333;
            padding: 10px 15px;
            border-radius: 8px;
        }

        .btn-warning:hover {
            background: #ddd;
        }

        .btn-danger {
            background: #ffe1e5;
            color: #e31b36;
            padding: 8px 12px;
            border-radius: 8px;
        }

        /* =========================
           ALERTA
        ========================= */

        .alert-success {
            background: #dff8e7;
            color: #138a42;
            padding: 15px 20px;
            border-radius: 12px;
            margin-bottom: 20px;
        }

        /* =========================
           CONTENEDOR TABLA
        ========================= */

        .table-container {
            background: white;
            border-radius: 20px;
            padding: 22px;
            box-shadow: 0 8px 30px rgba(0,0,0,0.06);
            overflow-x: auto;
        }

        .table {
            width: 100%;
            border-collapse: collapse;
        }

        .table th {
            background: #fafafa;
            color: #555;
            padding: 15px 12px;
            font-size: 12px;
            text-transform: uppercase;
            text-align: left;
        }

        .table td {
            padding: 17px 12px;
            border-bottom: 1px solid #eee;
            font-size: 13px;
        }

        .table tbody tr {
            transition: 0.2s;
        }

        .table tbody tr:hover {
            background: #fff8f8;
        }

        /* =========================
           BADGES
        ========================= */

        .stock-badge {
            display: inline-block;
            padding: 6px 13px;
            border-radius: 20px;
            font-weight: 700;
            font-size: 12px;
        }

        .stock-ok {
            background: #dff8e7;
            color: #168a45;
        }

        .stock-low {
            background: #ffe3e6;
            color: #e31b36;
        }

        .status-badge {
            padding: 6px 13px;
            border-radius: 20px;
            font-size: 11px;
            font-weight: 700;
        }

        .status-active {
            background: #dff8e7;
            color: #168a45;
        }

        .status-inactive {
            background: #ffe3e6;
            color: #e31b36;
        }

        /* =========================
           BOTONES TABLA
        ========================= */

        .action-buttons {
            display: flex;
            gap: 8px;
        }

        .btn-edit {
            background: #fff3d8;
            color: #d68a00;
            padding: 8px 11px;
            border-radius: 8px;
        }

        .btn-edit:hover {
            background: #ffe6ad;
        }

        .btn-toggle {
            background: #ffe1e5;
            color: #e31b36;
            padding: 8px 11px;
            border-radius: 8px;
        }

        .btn-toggle.activate {
            background: #dff8e7;
            color: #168a45;
        }

        /* =========================
           MODAL
        ========================= */

        .modal {
            display: none;
            position: fixed;
            z-index: 9999;
            left: 0;
            top: 0;
            width: 100%;
            height: 100%;
            background: rgba(0,0,0,0.55);
            align-items: center;
            justify-content: center;
        }

        .modal-content {
            background: white;
            width: 430px;
            max-width: 90%;
            border-radius: 20px;
            padding: 28px;
            box-shadow: 0 20px 60px rgba(0,0,0,0.25);
            animation: modalShow 0.3s ease;
        }

        @keyframes modalShow {
            from {
                opacity: 0;
                transform: translateY(-20px);
            }
            to {
                opacity: 1;
                transform: translateY(0);
            }
        }

        .modal-header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 20px;
        }

        .modal-header h3 {
            margin: 0;
            font-size: 20px;
        }

        .close {
            border: none;
            background: #f3f3f3;
            width: 35px;
            height: 35px;
            border-radius: 50%;
            cursor: pointer;
            font-size: 20px;
        }

        /* =========================
           FORMULARIO
        ========================= */

        .form-group {
            margin-bottom: 17px;
        }

        .form-group label {
            display: block;
            margin-bottom: 7px;
            font-size: 13px;
            font-weight: 600;
        }

        .form-group input,
        .form-group select {
            width: 100%;
            padding: 12px 14px;
            border: 1px solid #ddd;
            border-radius: 9px;
            outline: none;
            font-family: inherit;
        }

        .form-group input:focus,
        .form-group select:focus {
            border-color: #ff1f3d;
            box-shadow: 0 0 0 3px rgba(255,31,61,0.1);
        }

        .btn-save {
            width: 100%;
            background: #ff1f3d;
            color: white;
            padding: 13px;
            border-radius: 10px;
            font-size: 14px;
        }

        /* =========================
           RESPONSIVE
        ========================= */

        @media (max-width: 768px) {

            .admin-sidebar {
                width: 75px;
            }

            .sidebar-header h3,
            .sidebar-header p,
            .sidebar-nav span {
                display: none;
            }

            .sidebar-nav a {
                justify-content: center;
                padding: 17px;
            }

            .sidebar-nav a.active {
                margin: 0 8px;
                padding-left: 17px;
            }

            .admin-main {
                margin-left: 75px;
                width: calc(100% - 75px);
                padding: 20px;
            }

            .admin-header h1 {
                font-size: 20px;
            }

            .table th,
            .table td {
                white-space: nowrap;
            }

        }

    </style>
</head>

<body>

<div class="admin-container">

    <!-- SIDEBAR -->
    <aside class="admin-sidebar">

        <div class="sidebar-header">

            <div class="logo-icon">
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
                    <a href="${pageContext.request.contextPath}/admin/productos" class="active">
                        <i class="fas fa-box"></i>
                        <span>Inventario</span>
                    </a>
                </li>

                <li>
                    <a href="${pageContext.request.contextPath}/logout" class="logout">
                        <i class="fas fa-sign-out-alt"></i>
                        <span>Cerrar Sesión</span>
                    </a>
                </li>

            </ul>
        </nav>

    </aside>


    <!-- CONTENIDO -->
    <main class="admin-main">

        <div class="admin-header">

            <h1>
                <i class="fas fa-boxes"></i>
                Gestión de Inventario
            </h1>

            <button class="btn btn-primary" onclick="openModal()">
                <i class="fas fa-plus"></i>
                Nuevo Producto
            </button>

        </div>


        <!-- MENSAJE -->
        <c:if test="${not empty success}">
            <div class="alert-success">
                <i class="fas fa-check-circle"></i>
                ${success}
            </div>
        </c:if>


        <!-- TABLA -->
        <div class="table-container">

            <table class="table">

                <thead>
                    <tr>
                        <th>ID</th>
                        <th>Producto</th>
                        <th>Categoría</th>
                        <th>Precio</th>
                        <th>Stock</th>
                        <th>Estado</th>
                        <th>Acciones</th>
                    </tr>
                </thead>

                <tbody>

                    <c:forEach var="p" items="${productos}">

                        <tr>

                            <td><strong>#${p.id}</strong></td>

                            <td>
                                <strong>${p.nombre}</strong>
                            </td>

                            <td>${p.categoria}</td>

                            <td>
                                <strong>S/ ${p.precio}</strong>
                            </td>

                            <td>

                                <c:choose>

                                    <c:when test="${p.stock <= 5}">

                                        <span class="stock-badge stock-low">
                                            <i class="fas fa-exclamation-triangle"></i>
                                            ${p.stock} unidades
                                        </span>

                                    </c:when>

                                    <c:otherwise>

                                        <span class="stock-badge stock-ok">
                                            <i class="fas fa-check-circle"></i>
                                            ${p.stock} unidades
                                        </span>

                                    </c:otherwise>

                                </c:choose>

                            </td>

                            <td>

                                <c:choose>

                                    <c:when test="${p.estado}">

                                        <span class="status-badge status-active">
                                            ACTIVO
                                        </span>

                                    </c:when>

                                    <c:otherwise>

                                        <span class="status-badge status-inactive">
                                            INACTIVO
                                        </span>

                                    </c:otherwise>

                                </c:choose>

                            </td>

                            <td>

                                <div class="action-buttons">

                                    <button
                                        class="btn btn-edit"
                                        onclick="editProduct(
                                            ${p.id},
                                            '${p.nombre}',
                                            ${p.precio},
                                            ${p.stock},
                                            '${p.categoria}'
                                        )">

                                        <i class="fas fa-edit"></i>

                                    </button>


                                    <a
                                        href="${pageContext.request.contextPath}/admin/productos/desactivar/${p.id}"
                                        class="btn btn-toggle ${p.estado ? '' : 'activate'}"
                                        title="${p.estado ? 'Desactivar producto' : 'Activar producto'}">

                                        <i class="fas ${p.estado ? 'fa-ban' : 'fa-check'}"></i>

                                    </a>

                                </div>

                            </td>

                        </tr>

                    </c:forEach>

                    <c:if test="${empty productos}">

                        <tr>
                            <td colspan="7" style="text-align:center; padding:40px;">

                                <i class="fas fa-box-open"
                                   style="font-size:40px; color:#ccc;"></i>

                                <br><br>

                                No hay productos registrados.

                            </td>
                        </tr>

                    </c:if>

                </tbody>

            </table>

        </div>

    </main>

</div>


<!-- =========================
     MODAL PRODUCTO
========================= -->

<div id="productModal" class="modal">

    <div class="modal-content">

        <div class="modal-header">

            <h3 id="modalTitle">
                <i class="fas fa-box"></i>
                Nuevo Producto
            </h3>

            <button class="close" onclick="closeModal()">
                &times;
            </button>

        </div>


        <form
            action="${pageContext.request.contextPath}/admin/productos/guardar"
            method="post">

            <input
                type="hidden"
                name="id"
                id="prodId">


            <div class="form-group">

                <label>
                    Nombre del Producto
                </label>

                <input
                    type="text"
                    name="nombre"
                    id="prodNombre"
                    placeholder="Ej: Gatorade"
                    required>

            </div>


            <div class="form-group">

                <label>
                    Categoría
                </label>

                <select
                    name="categoria"
                    id="prodCategoria"
                    required>

                    <option value="Bebida">
                        Bebida
                    </option>

                    <option value="Snack">
                        Snack
                    </option>

                    <option value="Alquiler">
                        Alquiler
                    </option>

                    <option value="Otro">
                        Otro
                    </option>

                </select>

            </div>


            <div class="form-group">

                <label>
                    Precio (S/)
                </label>

                <input
                    type="number"
                    step="0.10"
                    min="0"
                    name="precio"
                    id="prodPrecio"
                    placeholder="0.00"
                    required>

            </div>


            <div class="form-group">

                <label>
                    Stock
                </label>

                <input
                    type="number"
                    min="0"
                    name="stock"
                    id="prodStock"
                    placeholder="0"
                    required>

            </div>


            <button
                type="submit"
                class="btn btn-save">

                <i class="fas fa-save"></i>
                Guardar Producto

            </button>

        </form>

    </div>

</div>


<script>

    const modal = document.getElementById('productModal');


    function openModal() {

        document.getElementById('modalTitle').innerHTML =
            '<i class="fas fa-box"></i> Nuevo Producto';

        document.getElementById('prodId').value = '';
        document.getElementById('prodNombre').value = '';
        document.getElementById('prodPrecio').value = '';
        document.getElementById('prodStock').value = '';
        document.getElementById('prodCategoria').value = 'Bebida';

        modal.style.display = 'flex';

    }


    function closeModal() {

        modal.style.display = 'none';

    }


    function editProduct(id, nombre, precio, stock, categoria) {

        document.getElementById('modalTitle').innerHTML =
            '<i class="fas fa-edit"></i> Editar Producto';

        document.getElementById('prodId').value = id;

        document.getElementById('prodNombre').value = nombre;

        document.getElementById('prodPrecio').value = precio;

        document.getElementById('prodStock').value = stock;

        document.getElementById('prodCategoria').value = categoria;

        modal.style.display = 'flex';

    }


    window.onclick = function(event) {

        if (event.target === modal) {

            closeModal();

        }

    }

</script>

</body>
</html>