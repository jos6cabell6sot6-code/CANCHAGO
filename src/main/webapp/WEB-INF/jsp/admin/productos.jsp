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

    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/vistas/admin-productos-1.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/canchago-ui.css">
</head>

<body class="admin-body cg-admin">

<div class="admin-container">

    <!-- SIDEBAR -->
    <jsp:include page="../includes/admin-nav.jsp" />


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

        <jsp:include page="../includes/footer-content.jsp" />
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
