<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>

<!DOCTYPE html>
<html lang="es">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>CanchaGO - Punto de Venta</title>

    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;500;600;700;800&display=swap"
          rel="stylesheet">

    <link rel="stylesheet"
          href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0-beta3/css/all.min.css">

    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/vistas/admin-pos-1.css">

    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/canchago-ui.css">
</head>

<body class="admin-body cg-admin">

<div class="admin-container">

    <!-- ================= SIDEBAR ================= -->

    <jsp:include page="../includes/admin-nav.jsp" />


    <!-- ================= CONTENIDO ================= -->

    <main class="admin-main">
        <c:if test="${sinAsignacion}"><p class="cg-caja-aviso is-warning" role="alert">No tienes una cancha asignada. Solicita la asignación a Administración antes de registrar ventas.</p></c:if>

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

                        <div class="producto-card" role="button" tabindex="0"
                             data-id="${p.id}" data-nombre="<c:out value='${p.nombre}'/>"
                             data-precio="${p.precio}" data-stock="${p.stock}"
                             onclick="productoClick(this)"
                             onkeydown="if (event.key === 'Enter' || event.key === ' ') { event.preventDefault(); productoClick(this); }">

                            <div class="producto-icon">

                                <i class="fas fa-shopping-basket"></i>

                            </div>

                            <h4><c:out value="${p.nombre}"/></h4>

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


                    <div class="form-group" id="metodoCajaGroup">
                        <label for="metodoCajaSelect">Medio de pago de la venta directa</label>
                        <select id="metodoCajaSelect" onchange="operacion = null">
                            <option value="">Selecciona un medio</option>
                            <option value="EFECTIVO">Efectivo</option><option value="YAPE_PLIN">Yape / Plin</option>
                            <option value="TRANSFERENCIA">Transferencia</option><option value="TARJETA">Tarjeta</option>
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


                        <select id="reservaSelect" onchange="operacion = null">

                            <option value="">

                                -- Seleccione una reserva --

                            </option>


                            <c:forEach var="r" items="${reservas}">

                                <option value="${r.id}">

                                    Cancha ${r.cancha.nombre}
                                    -
                                    <c:out value="${r.nombreCliente}"/>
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

        <jsp:include page="../includes/footer-content.jsp" />
</main>

</div>


<!-- ================= JAVASCRIPT ================= -->

<script>

    let carrito = {};
    let operacion = null;
    let enviando = false;
    function productoClick(elemento) {
        const p = elemento.dataset;
        agregarAlCarrito(Number(p.id), p.nombre, Number(p.precio), Number(p.stock));
    }

    function textoSeguro(texto) {
        const nodo = document.createElement('span');
        nodo.textContent = texto;
        return nodo.innerHTML;
    }


    function agregarAlCarrito(id, nombre, precio, maxStock) {
        if (enviando) return;
        operacion = null;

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
        if (enviando) return;
        operacion = null;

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
        if (enviando) return;
        operacion = null;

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

                            \${textoSeguro(item.nombre)}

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
        operacion = null;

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
        document.getElementById('metodoCajaGroup').hidden = modalidad !== 'DIRECTA';

    }


    function procesarCheckout() {
        if (enviando) return;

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


        const metodoCaja = document.getElementById('metodoCajaSelect').value;
        if (modalidad === 'DIRECTA' && !metodoCaja) {
            alert('Selecciona el medio de pago de la venta directa');
            return;
        }
        if (!operacion) operacion = crypto.randomUUID();
        enviando = true;
        const payload = {
            claveOperacion: operacion,

            modalidad: modalidad,
            metodoCaja: modalidad === 'DIRECTA' ? metodoCaja : null,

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

                    'Content-Type': 'application/json',
                    '${_csrf.headerName}': '${_csrf.token}'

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

                window.location.assign('${pageContext.request.contextPath}/admin/ventas');

            } else {

                alert(
                    'Error: ' + (data.message || 'no se pudo registrar')
                );

            }

        })

        .catch(error => {

            console.error(error);

            alert(
                'Error de conexión al procesar la venta'
            );

        }).finally(() => { enviando = false; });

    }

</script>

</body>

</html>
