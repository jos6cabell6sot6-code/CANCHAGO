<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>

<!DOCTYPE html>
<html lang="es">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>CANCHA LA 10 - Punto de Venta</title>

    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;500;600;700;800&display=swap"
          rel="stylesheet">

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
            width: 280px;
            background: #171717;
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
            border-bottom: 1px solid #303030;
        }

        .logo-circle {
            width: 58px;
            height: 58px;
            margin: auto;
            background: #ff1f3d;
            border-radius: 50%;

            display: flex;
            align-items: center;
            justify-content: center;

            color: white;
            font-size: 25px;

            margin-bottom: 15px;
        }

        .sidebar-header h3 {
            font-size: 22px;
            font-weight: 800;
            margin-bottom: 5px;
        }

        .sidebar-header h3 span {
            color: #ff1f3d;
        }

        .sidebar-header p {
            color: #b5b5b5;
            font-size: 13px;
        }

        /* MENU */

        .sidebar-nav {
            padding-top: 20px;
        }

        .sidebar-nav ul {
            list-style: none;
        }

        .sidebar-nav li {
            margin-bottom: 5px;
        }

        .sidebar-nav a {
            display: flex;
            align-items: center;
            gap: 16px;

            padding: 15px 25px;

            color: #e5e5e5;
            text-decoration: none;

            font-size: 14px;
            font-weight: 600;

            transition: 0.3s;
            margin: 0 10px;
            border-radius: 12px;
        }

        .sidebar-nav a i {
            width: 20px;
            text-align: center;
        }

        .sidebar-nav a:hover {
            background: #262626;
        }

        .sidebar-nav a.active {
            background: #ff1f3d;
            color: white;
        }

        .logout {
            margin-top: 25px;
        }

        .logout a {
            color: #ff4c62;
        }

        /* =========================
           CONTENIDO PRINCIPAL
        ========================= */

        .admin-main {
            margin-left: 280px;
            width: calc(100% - 280px);
            padding: 35px 45px;
        }

        /* HEADER */

        .admin-header {
            margin-bottom: 30px;
        }

        .admin-header h1 {
            font-size: 28px;
            font-weight: 800;

            display: flex;
            align-items: center;
            gap: 12px;

            border-bottom: 1px solid #e2e2e2;
            padding-bottom: 22px;
        }

        .admin-header h1 i {
            color: #ff1f3d;
        }

        /* =========================
           POS GRID
        ========================= */

        .pos-container {
            display: grid;
            grid-template-columns: 2fr 1fr;
            gap: 25px;
        }

        /* =========================
           PRODUCTOS
        ========================= */

        .productos-panel {
            background: white;
            border-radius: 20px;
            padding: 25px;

            box-shadow: 0 10px 30px rgba(0,0,0,0.05);
        }

        .panel-title {
            display: flex;
            align-items: center;
            gap: 10px;

            font-size: 17px;
            font-weight: 700;

            margin-bottom: 22px;
        }

        .panel-title i {
            color: #ff1f3d;
        }

        .grid-productos {
            display: grid;

            grid-template-columns:
                repeat(auto-fill, minmax(170px, 1fr));

            gap: 18px;
        }

        .producto-card {

            background: #fff;
            border: 1px solid #ececec;

            border-radius: 15px;

            padding: 20px;

            cursor: pointer;

            transition: 0.3s;

            text-align: center;
        }

        .producto-card:hover {

            transform: translateY(-5px);

            border-color: #ff1f3d;

            box-shadow:
                0 10px 25px rgba(255,31,61,0.12);
        }

        .producto-icon {

            width: 55px;
            height: 55px;

            background: #fff0f2;

            border-radius: 15px;

            margin: 0 auto 15px;

            display: flex;

            align-items: center;
            justify-content: center;

            color: #ff1f3d;

            font-size: 22px;
        }

        .producto-card h4 {

            font-size: 14px;

            margin-bottom: 8px;

            font-weight: 700;
        }

        .producto-precio {

            font-size: 17px;

            font-weight: 800;

            color: #ff1f3d;

            margin-bottom: 5px;
        }

        .producto-stock {

            font-size: 12px;

            color: #777;
        }

        /* =========================
           CARRITO
        ========================= */

        .carrito-panel {

            background: white;

            border-radius: 20px;

            padding: 25px;

            box-shadow:
                0 10px 30px rgba(0,0,0,0.05);

            display: flex;

            flex-direction: column;

            min-height: 650px;
        }

        .carrito-header {

            display: flex;

            justify-content: space-between;

            align-items: center;

            padding-bottom: 18px;

            border-bottom: 1px solid #eee;
        }

        .carrito-header h2 {

            font-size: 18px;

            display: flex;

            gap: 10px;

            align-items: center;
        }

        .carrito-header i {

            color: #ff1f3d;
        }

        .carrito-items {

            flex: 1;

            margin: 20px 0;

            overflow-y: auto;

            max-height: 320px;
        }

        /* ITEM */

        .cart-item {

            background: #fafafa;

            border-radius: 12px;

            padding: 12px;

            margin-bottom: 12px;

            display: flex;

            justify-content: space-between;

            align-items: center;
        }

        .cart-item-info {

            flex: 1;
        }

        .cart-item-name {

            font-size: 13px;

            font-weight: 700;
        }

        .cart-item-price {

            font-size: 12px;

            color: #777;

            margin-top: 3px;
        }

        .cart-item-actions {

            display: flex;

            align-items: center;

            gap: 8px;
        }

        .cart-item-actions span {

            font-weight: 700;

            min-width: 20px;

            text-align: center;
        }

        /* BOTONES */

        .btn {

            border: none;

            width: 28px;

            height: 28px;

            border-radius: 7px;

            cursor: pointer;

            font-weight: 700;

            transition: 0.2s;
        }

        .btn:hover {

            transform: scale(1.08);
        }

        .btn-plus {

            background: #e8fff1;

            color: #10a34a;
        }

        .btn-minus {

            background: #fff5e5;

            color: #f39c12;
        }

        .btn-remove {

            background: #fff0f2;

            color: #ff1f3d;
        }

        /* =========================
           CHECKOUT
        ========================= */

        .checkout-section {

            border-top: 1px solid #eee;

            padding-top: 20px;
        }

        .total-row {

            display: flex;

            justify-content: space-between;

            align-items: center;

            margin-bottom: 20px;

            padding: 15px;

            background: #fff0f2;

            border-radius: 12px;
        }

        .total-row span:first-child {

            font-size: 15px;

            font-weight: 600;
        }

        #cartTotal {

            font-size: 23px;

            font-weight: 800;

            color: #ff1f3d;
        }

        /* FORMULARIOS */

        .form-group {

            margin-bottom: 15px;
        }

        .form-group label {

            display: block;

            font-size: 13px;

            font-weight: 600;

            margin-bottom: 7px;
        }

        .form-group select {

            width: 100%;

            padding: 12px 15px;

            border-radius: 10px;

            border: 1px solid #ddd;

            font-family: 'Poppins';

            outline: none;

            background: white;
        }

        .form-group select:focus {

            border-color: #ff1f3d;
        }

        /* BOTON PROCESAR */

        .btn-checkout {

            width: 100%;

            padding: 15px;

            border: none;

            border-radius: 10px;

            background: #16a34a;

            color: white;

            font-family: 'Poppins';

            font-size: 14px;

            font-weight: 700;

            cursor: pointer;

            transition: 0.3s;
        }

        .btn-checkout:hover {

            background: #138a3e;

            transform: translateY(-2px);
        }

        /* CARRITO VACIO */

        .empty-cart {

            text-align: center;

            color: #aaa;

            padding: 50px 10px;
        }

        .empty-cart i {

            font-size: 40px;

            margin-bottom: 15px;

            color: #ddd;
        }

        /* RESPONSIVE */

        @media(max-width: 1100px) {

            .pos-container {

                grid-template-columns: 1fr;
            }

            .carrito-panel {

                min-height: auto;
            }
        }

        @media(max-width: 768px) {

            .admin-sidebar {

                width: 80px;
            }

            .sidebar-header h3,
            .sidebar-header p,
            .sidebar-nav span {

                display: none;
            }

            .admin-main {

                margin-left: 80px;

                width: calc(100% - 80px);

                padding: 25px 20px;
            }

            .grid-productos {

                grid-template-columns:
                    repeat(auto-fill, minmax(140px, 1fr));
            }
        }

    </style>

</head>

<body>

<div class="admin-container">

    <!-- ================= SIDEBAR ================= -->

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
                    <a href="${pageContext.request.contextPath}/admin/pos"
                       class="active">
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

                <li class="logout">
                    <a href="${pageContext.request.contextPath}/logout">
                        <i class="fas fa-sign-out-alt"></i>
                        <span>Cerrar Sesión</span>
                    </a>
                </li>

            </ul>

        </nav>

    </aside>


    <!-- ================= CONTENIDO ================= -->

    <main class="admin-main">

        <div class="admin-header">

            <h1>
                <i class="fas fa-cash-register"></i>
                Punto de Venta
            </h1>

        </div>


        <div class="pos-container">


            <!-- ================= PRODUCTOS ================= -->

            <section class="productos-panel">

                <div class="panel-title">

                    <i class="fas fa-box-open"></i>

                    Productos Disponibles

                </div>


                <div class="grid-productos">

                    <c:forEach var="p" items="${productos}">

                        <div class="producto-card"
                             onclick="agregarAlCarrito(${p.id}, '${p.nombre}', ${p.precio}, ${p.stock})">

                            <div class="producto-icon">

                                <i class="fas fa-shopping-basket"></i>

                            </div>

                            <h4>${p.nombre}</h4>

                            <p class="producto-precio">
                                S/ ${p.precio}
                            </p>

                            <small class="producto-stock">

                                Stock:
                                <span id="stock-${p.id}">
                                    ${p.stock}
                                </span>

                            </small>

                        </div>

                    </c:forEach>

                </div>

            </section>


            <!-- ================= CARRITO ================= -->

            <aside class="carrito-panel">

                <div class="carrito-header">

                    <h2>

                        <i class="fas fa-shopping-cart"></i>

                        Carrito

                    </h2>

                </div>


                <div class="carrito-items" id="carritoItems">

                    <div class="empty-cart">

                        <i class="fas fa-shopping-cart"></i>

                        <p>Tu carrito está vacío</p>

                    </div>

                </div>


                <div class="checkout-section">


                    <!-- TOTAL -->

                    <div class="total-row">

                        <span>Total:</span>

                        <span id="cartTotal">
                            S/ 0.00
                        </span>

                    </div>


                    <!-- MODALIDAD -->

                    <div class="form-group">

                        <label>

                            <i class="fas fa-credit-card"></i>

                            Modalidad de Venta

                        </label>

                        <select id="modalidadSelect"
                                onchange="toggleReservaSelect()">

                            <option value="DIRECTA">

                                Venta Directa

                            </option>

                            <option value="CARGADA_A_CANCHA">

                                Cargar a Reserva

                            </option>

                        </select>

                    </div>


                    <!-- RESERVA -->

                    <div class="form-group"
                         id="reservaGroup"
                         style="display:none;">

                        <label>

                            <i class="fas fa-calendar"></i>

                            Seleccionar Reserva

                        </label>


                        <select id="reservaSelect">

                            <option value="">

                                -- Seleccione una reserva --

                            </option>


                            <c:forEach var="r" items="${reservas}">

                                <option value="${r.id}">

                                    Cancha ${r.cancha.nombre}
                                    -
                                    ${r.usuario.nombreCompleto}
                                    (${r.horaInicio})

                                </option>

                            </c:forEach>


                        </select>

                    </div>


                    <!-- PROCESAR -->

                    <button class="btn-checkout"
                            onclick="procesarCheckout()">

                        <i class="fas fa-check-circle"></i>

                        Procesar Venta

                    </button>


                </div>

            </aside>


        </div>

    </main>

</div>


<!-- ================= JAVASCRIPT ================= -->

<script>

    let carrito = {};


    function agregarAlCarrito(id, nombre, precio, maxStock) {

        if (carrito[id]) {

            if (carrito[id].cantidad < maxStock) {

                carrito[id].cantidad++;

            } else {

                alert('No hay más stock disponible');

            }

        } else {

            if (maxStock > 0) {

                carrito[id] = {

                    id,
                    nombre,
                    precio,
                    cantidad: 1,
                    maxStock

                };

            } else {

                alert('Producto agotado');

            }

        }

        renderizarCarrito();

    }


    function modificarCantidad(id, delta) {

        if (carrito[id]) {

            const nuevaCantidad =
                carrito[id].cantidad + delta;


            if (
                nuevaCantidad > 0 &&
                nuevaCantidad <= carrito[id].maxStock
            ) {

                carrito[id].cantidad =
                    nuevaCantidad;

            }

            else if (nuevaCantidad === 0) {

                delete carrito[id];

            }


            renderizarCarrito();

        }

    }


    function eliminarItem(id) {

        delete carrito[id];

        renderizarCarrito();

    }


    function renderizarCarrito() {

        const container =
            document.getElementById('carritoItems');


        container.innerHTML = '';


        let total = 0;


        const items =
            Object.values(carrito);


        if (items.length === 0) {

            container.innerHTML = `

                <div class="empty-cart">

                    <i class="fas fa-shopping-cart"></i>

                    <p>Tu carrito está vacío</p>

                </div>

            `;

        }


        items.forEach(item => {

            const subtotal =
                item.precio * item.cantidad;


            total += subtotal;


            container.innerHTML += `

                <div class="cart-item">

                    <div class="cart-item-info">

                        <div class="cart-item-name">

                            \${item.nombre}

                        </div>


                        <div class="cart-item-price">

                            S/ \${item.precio.toFixed(2)}

                        </div>

                    </div>


                    <div class="cart-item-actions">


                        <button
                            class="btn btn-minus"
                            onclick="modificarCantidad(\${item.id}, -1)">

                            -

                        </button>


                        <span>

                            \${item.cantidad}

                        </span>


                        <button
                            class="btn btn-plus"
                            onclick="modificarCantidad(\${item.id}, 1)">

                            +

                        </button>


                        <button
                            class="btn btn-remove"
                            onclick="eliminarItem(\${item.id})">

                            <i class="fas fa-trash"></i>

                        </button>


                    </div>

                </div>

            `;

        });


        document.getElementById('cartTotal').innerText =
            'S/ ' + total.toFixed(2);

    }


    function toggleReservaSelect() {

        const modalidad =
            document.getElementById(
                'modalidadSelect'
            ).value;


        document.getElementById(
            'reservaGroup'
        ).style.display =

            modalidad === 'CARGADA_A_CANCHA'
                ? 'block'
                : 'none';

    }


    function procesarCheckout() {

        const items =
            Object.values(carrito)
                .map(i => ({

                    productoId: i.id,

                    cantidad: i.cantidad

                }));


        if (items.length === 0) {

            alert('El carrito está vacío');

            return;

        }


        const modalidad =
            document.getElementById(
                'modalidadSelect'
            ).value;


        const reservaId =
            document.getElementById(
                'reservaSelect'
            ).value;


        if (
            modalidad === 'CARGADA_A_CANCHA'
            &&
            !reservaId
        ) {

            alert(
                'Seleccione una reserva a la cual cargar la cuenta'
            );

            return;

        }


        const payload = {

            modalidad: modalidad,

            reservaId:

                modalidad === 'CARGADA_A_CANCHA'

                    ? parseInt(reservaId)

                    : null,

            items: items

        };


        fetch(
            '${pageContext.request.contextPath}/api/pos/checkout',
            {

                method: 'POST',

                headers: {

                    'Content-Type':
                        'application/json'

                },

                body:
                    JSON.stringify(payload)

            }
        )

        .then(res => res.json())

        .then(data => {

            if (data.success) {

                alert(
                    '¡Venta procesada con éxito!'
                );

                window.location.reload();

            } else {

                alert(
                    'Error: ' + data.message
                );

            }

        })

        .catch(error => {

            console.error(error);

            alert(
                'Error de conexión al procesar la venta'
            );

        });

    }

</script>

</body>

</html>