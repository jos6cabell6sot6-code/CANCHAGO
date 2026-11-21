<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>

<jsp:include page="includes/header.jsp" />

<main>

    <section class="section-card">

        <div class="glass-card">

            <!-- TÍTULO -->

            <h2>
                <i class="fas fa-dollar-sign"></i>
                Lista de Precios
            </h2>


            <!-- DESCRIPCIÓN -->

            <p class="precios-descripcion">
                Consulta nuestras tarifas y elige la cancha ideal para disfrutar tu partido.
            </p>


            <!-- TABLA DE PRECIOS -->

            <div class="precios-tabla">

                <table class="tabla-precios">

                    <thead>

                        <tr>
                            <th>
                                <i class="fas fa-futbol"></i>
                                Cancha
                            </th>

                            <th>
                                <i class="fas fa-tag"></i>
                                Tipo
                            </th>

                            <th>
                                <i class="fas fa-money-bill-wave"></i>
                                Precio x Hora
                            </th>

                            <th>
                                <i class="fas fa-users"></i>
                                Capacidad
                            </th>
                        </tr>

                    </thead>


                    <tbody>

                        <c:forEach var="cancha" items="${canchas}">

                            <tr>

                                <!-- NOMBRE -->

                                <td>
                                    <div class="nombre-cancha">

                                        <i class="fas fa-futbol"></i>

                                        <strong>${cancha.nombre}</strong>

                                    </div>
                                </td>


                                <!-- TIPO -->

                                <td>

                                    <span class="badge-tipo">
                                        ${cancha.tipo}
                                    </span>

                                </td>


                                <!-- PRECIO -->

                                <td>

                                    <span class="precio">

                                        <i class="fas fa-money-bill-wave"></i>

                                        S/ ${cancha.precioHora}

                                    </span>

                                </td>


                                <!-- CAPACIDAD -->

                                <td>

                                    <span class="capacidad">

                                        <i class="fas fa-users"></i>

                                        ${cancha.capacidad} personas

                                    </span>

                                </td>

                            </tr>

                        </c:forEach>


                        <!-- SI NO HAY CANCHAS -->

                        <c:if test="${empty canchas}">

                            <tr>

                                <td colspan="4">

                                    <div class="sin-precios">

                                        <i class="fas fa-info-circle"></i>

                                        <p>
                                            No hay precios disponibles en este momento.
                                        </p>

                                    </div>

                                </td>

                            </tr>

                        </c:if>

                    </tbody>

                </table>

            </div>


            <!-- INFORMACIÓN ADICIONAL -->

            <div class="info-precios">

                <div class="info-precio-card">

                    <div class="info-precio-icon">
                        <i class="fas fa-clock"></i>
                    </div>

                    <div>
                        <h4>Reserva por horas</h4>

                        <p>
                            Elige el horario que mejor se adapte a tu disponibilidad.
                        </p>
                    </div>

                </div>


                <div class="info-precio-card">

                    <div class="info-precio-icon">
                        <i class="fas fa-calendar-check"></i>
                    </div>

                    <div>
                        <h4>Reserva fácil</h4>

                        <p>
                            Selecciona tu cancha, fecha y horario desde nuestra plataforma.
                        </p>
                    </div>

                </div>


                <div class="info-precio-card">

                    <div class="info-precio-icon">
                        <i class="fas fa-credit-card"></i>
                    </div>

                    <div>
                        <h4>Pago seguro</h4>

                        <p>
                            Contamos con diferentes métodos para realizar tu pago.
                        </p>
                    </div>

                </div>

            </div>


            <!-- BOTÓN -->

            <div class="precios-accion">

                <a href="${pageContext.request.contextPath}/reservas"
                   class="btn-reservar">

                    <i class="fas fa-calendar-plus"></i>

                    Reservar una cancha

                </a>

            </div>

        </div>

    </section>

</main>


<style>

/* ==========================================
   CANCHA LA 10 - PÁGINA DE PRECIOS
========================================== */

:root {

    --rojo: #f22635;
    --rojo-hover: #d91c2b;
    --rojo-suave: #fff0f1;

    --negro: #151515;

    --gris-texto: #707070;
    --gris-claro: #f5f6f8;

    --blanco: #ffffff;

    --borde: #e7e7e7;

}


/* ==========================================
   FONDO
========================================== */

body {

    background: var(--gris-claro);

}


/* ==========================================
   CONTENEDOR PRINCIPAL
========================================== */

.section-card {

    width: min(1200px, 92%);

    margin: 38px auto 80px;

}


.glass-card {

    background: var(--blanco);

    border: 1px solid var(--borde);

    border-radius: 20px;

    padding: 30px;

    box-shadow:
        0 15px 45px rgba(0, 0, 0, 0.07);

}


/* ==========================================
   TÍTULO
========================================== */

.glass-card h2 {

    display: flex;

    align-items: center;

    gap: 10px;

    margin: 0 0 12px;

    padding-left: 14px;

    border-left: 4px solid var(--rojo);

    color: var(--negro);

    font-size: 28px;

    font-weight: 800;

}


.glass-card h2 i {

    color: var(--rojo);

}


/* ==========================================
   DESCRIPCIÓN
========================================== */

.precios-descripcion {

    margin: 0 0 28px;

    color: var(--gris-texto);

    font-size: 15px;

}


/* ==========================================
   TABLA
========================================== */

.precios-tabla {

    width: 100%;

    overflow-x: auto;

    border-radius: 16px;

    border: 1px solid var(--borde);

}


.tabla-precios {

    width: 100%;

    border-collapse: collapse;

    background: var(--blanco);

    overflow: hidden;

}


/* ==========================================
   ENCABEZADO
========================================== */

.tabla-precios thead {

    background: var(--negro);

}


.tabla-precios th {

    padding: 18px;

    text-align: center;

    color: var(--blanco);

    font-size: 14px;

    font-weight: 750;

}


.tabla-precios th i {

    color: var(--rojo);

    margin-right: 6px;

}


/* ==========================================
   FILAS
========================================== */

.tabla-precios tbody tr {

    background: var(--blanco);

    transition:
        background 0.25s ease,
        transform 0.25s ease;

}


.tabla-precios tbody tr:nth-child(even) {

    background: #fafafa;

}


.tabla-precios tbody tr:hover {

    background: var(--rojo-suave);

}


/* ==========================================
   CELDAS
========================================== */

.tabla-precios td {

    padding: 20px 18px;

    text-align: center;

    color: var(--negro);

    font-size: 15px;

    border-bottom: 1px solid #eeeeee;

}


.tabla-precios tbody tr:last-child td {

    border-bottom: none;

}


/* ==========================================
   NOMBRE CANCHA
========================================== */

.nombre-cancha {

    display: flex;

    align-items: center;

    justify-content: center;

    gap: 10px;

    font-size: 16px;

    color: var(--negro);

}


.nombre-cancha i {

    color: var(--rojo);

}


/* ==========================================
   BADGE TIPO
========================================== */

.badge-tipo {

    display: inline-flex;

    align-items: center;

    justify-content: center;

    padding: 8px 16px;

    border-radius: 30px;

    background: var(--rojo-suave);

    color: var(--rojo);

    font-size: 13px;

    font-weight: 700;

}


/* ==========================================
   PRECIO
========================================== */

.precio {

    display: inline-flex;

    align-items: center;

    gap: 8px;

    color: var(--rojo);

    font-size: 17px;

    font-weight: 850;

}


.precio i {

    font-size: 14px;

}


/* ==========================================
   CAPACIDAD
========================================== */

.capacidad {

    display: inline-flex;

    align-items: center;

    gap: 8px;

    color: var(--negro);

    font-weight: 700;

}


.capacidad i {

    color: var(--rojo);

}


/* ==========================================
   SIN PRECIOS
========================================== */

.sin-precios {

    padding: 40px;

    text-align: center;

    color: var(--gris-texto);

}


.sin-precios i {

    color: var(--rojo);

    font-size: 28px;

}


/* ==========================================
   INFORMACIÓN ADICIONAL
========================================== */

.info-precios {

    display: grid;

    grid-template-columns:
        repeat(3, 1fr);

    gap: 18px;

    margin-top: 30px;

}


.info-precio-card {

    display: flex;

    align-items: center;

    gap: 15px;

    padding: 20px;

    background: #fafafa;

    border: 1px solid var(--borde);

    border-radius: 14px;

    transition:
        transform 0.25s ease,
        box-shadow 0.25s ease;

}


.info-precio-card:hover {

    transform: translateY(-4px);

    box-shadow:
        0 10px 25px rgba(0, 0, 0, 0.08);

}


.info-precio-icon {

    min-width: 48px;

    height: 48px;

    display: flex;

    align-items: center;

    justify-content: center;

    border-radius: 12px;

    background: var(--rojo-suave);

    color: var(--rojo);

    font-size: 19px;

}


.info-precio-card h4 {

    margin: 0 0 6px;

    color: var(--negro);

    font-size: 15px;

}


.info-precio-card p {

    margin: 0;

    color: var(--gris-texto);

    font-size: 13px;

    line-height: 1.5;

}


/* ==========================================
   BOTÓN
========================================== */

.precios-accion {

    display: flex;

    justify-content: center;

    margin-top: 30px;

}


.btn-reservar {

    display: inline-flex;

    align-items: center;

    justify-content: center;

    gap: 9px;

    padding: 14px 28px;

    border-radius: 10px;

    background: var(--rojo);

    color: var(--blanco);

    text-decoration: none;

    font-size: 14px;

    font-weight: 750;

    transition:
        background 0.25s ease,
        transform 0.25s ease,
        box-shadow 0.25s ease;

}


.btn-reservar:hover {

    background: var(--rojo-hover);

    color: var(--blanco);

    transform: translateY(-3px);

    box-shadow:
        0 8px 20px rgba(242, 38, 53, 0.25);

}


/* ==========================================
   RESPONSIVE
========================================== */

@media (max-width: 900px) {

    .info-precios {

        grid-template-columns: 1fr;

    }

}


@media (max-width: 768px) {

    .section-card {

        width: 94%;

        margin: 30px auto 50px;

    }


    .glass-card {

        padding: 22px 18px;

    }


    .glass-card h2 {

        font-size: 24px;

    }


    .precios-descripcion {

        font-size: 14px;

    }


    .tabla-precios {

        min-width: 700px;

    }


    .precios-tabla {

        overflow-x: auto;

    }


    .tabla-precios th,
    .tabla-precios td {

        padding: 15px;

    }

}


@media (max-width: 480px) {

    .glass-card h2 {

        font-size: 22px;

    }


    .btn-reservar {

        width: 100%;

    }


    .precios-accion {

        width: 100%;

    }

}

</style>


<jsp:include page="includes/footer.jsp" />