<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt"%>

<jsp:include page="includes/header.jsp" />

<main>

    <section class="section-card">

        <div class="glass-card">

            <!-- TÍTULO -->

            <div class="pago-header">

                <div class="titulo-linea"></div>

                <h2>
                    <i class="fas fa-receipt"></i>
                    Sistema de Pago
                </h2>

            </div>


            <c:if test="${not empty reserva}">

                <!-- =========================================
                     RESUMEN DE LA RESERVA
                ========================================== -->

                <div class="resumen-pago">

                    <h3>
                        <i class="fas fa-calendar-check"></i>
                        Resumen de tu reserva
                    </h3>


                    <div class="resumen-linea">

                        <span>
                            <i class="fas fa-user"></i>
                            Cliente
                        </span>

                        <strong>
                            ${reserva.usuario.nombres}
                            ${reserva.usuario.apellidos}
                        </strong>

                    </div>


                    <div class="resumen-linea">

                        <span>
                            <i class="fas fa-futbol"></i>
                            Cancha
                        </span>

                        <strong>
                            ${reserva.cancha.nombre}
                        </strong>

                    </div>


                    <div class="resumen-linea">

                        <span>
                            <i class="fas fa-calendar-day"></i>
                            Fecha
                        </span>

                        <strong>
                            ${reserva.fechaReserva.dayOfMonth}/
                            ${reserva.fechaReserva.monthValue}/
                            ${reserva.fechaReserva.year}
                        </strong>

                    </div>


                    <div class="resumen-linea">

                        <span>
                            <i class="fas fa-clock"></i>
                            Horario
                        </span>

                        <strong>
                            ${reserva.horaInicio}
                            -
                            ${reserva.horaFin}
                        </strong>

                    </div>


                    <!-- TOTAL -->

                    <div class="resumen-linea total">

                        <span>
                            <i class="fas fa-money-bill-wave"></i>
                            Monto a pagar
                        </span>

                        <strong>
                            S/ ${reserva.montoTotal}
                        </strong>

                    </div>

                </div>



                <!-- =========================================
                     MÉTODOS DE PAGO
                ========================================== -->

                <div class="pago-opciones">

                    <h3 class="subtitulo-pago">
                        Selecciona un método de pago
                    </h3>


                    <form action="${pageContext.request.contextPath}/pago/procesar"
                          method="post">

                        <input type="hidden"
                               name="reservaId"
                               value="${reserva.id}">


                        <div class="metodos-pago">


                            <!-- TARJETA -->

                            <label class="metodo-pago">

                                <input type="radio"
                                       name="metodoPago"
                                       value="TARJETA_CREDITO"
                                       required>

                                <span class="metodo-icono">
                                    <i class="far fa-credit-card"></i>
                                </span>

                                <span class="metodo-texto">

                                    <strong>
                                        Tarjeta de Crédito o Débito
                                    </strong>

                                    <small>
                                        Pago seguro con tarjeta
                                    </small>

                                </span>

                                <span class="metodo-check">
                                    <i class="fas fa-check"></i>
                                </span>

                            </label>



                            <!-- YAPE -->

                            <label class="metodo-pago">

                                <input type="radio"
                                       name="metodoPago"
                                       value="YAPE">

                                <span class="metodo-icono">
                                    <i class="fas fa-mobile-alt"></i>
                                </span>

                                <span class="metodo-texto">

                                    <strong>Yape</strong>

                                    <small>
                                        Paga rápidamente con Yape
                                    </small>

                                </span>

                                <span class="metodo-check">
                                    <i class="fas fa-check"></i>
                                </span>

                            </label>



                            <!-- PLIN -->

                            <label class="metodo-pago">

                                <input type="radio"
                                       name="metodoPago"
                                       value="PLIN">

                                <span class="metodo-icono">
                                    <i class="fas fa-mobile-alt"></i>
                                </span>

                                <span class="metodo-texto">

                                    <strong>Plin</strong>

                                    <small>
                                        Realiza tu pago mediante Plin
                                    </small>

                                </span>

                                <span class="metodo-check">
                                    <i class="fas fa-check"></i>
                                </span>

                            </label>



                            <!-- EFECTIVO -->

                            <label class="metodo-pago">

                                <input type="radio"
                                       name="metodoPago"
                                       value="EFECTIVO">

                                <span class="metodo-icono">
                                    <i class="fas fa-money-bill-wave"></i>
                                </span>

                                <span class="metodo-texto">

                                    <strong>
                                        Efectivo en sede
                                    </strong>

                                    <small>
                                        Paga directamente en nuestras instalaciones
                                    </small>

                                </span>

                                <span class="metodo-check">
                                    <i class="fas fa-check"></i>
                                </span>

                            </label>



                            <!-- TRANSFERENCIA -->

                            <label class="metodo-pago">

                                <input type="radio"
                                       name="metodoPago"
                                       value="TRANSFERENCIA">

                                <span class="metodo-icono">
                                    <i class="fas fa-university"></i>
                                </span>

                                <span class="metodo-texto">

                                    <strong>
                                        Transferencia bancaria
                                    </strong>

                                    <small>
                                        Realiza una transferencia bancaria
                                    </small>

                                </span>

                                <span class="metodo-check">
                                    <i class="fas fa-check"></i>
                                </span>

                            </label>


                        </div>



                        <!-- =========================================
                             QR YAPE
                        ========================================== -->

                        <div id="qrYape"
                             class="informacion-pago"
                             style="display:none;">

                            <h4>
                                <i class="fas fa-qrcode"></i>
                                Pago con Yape
                            </h4>

                            <img src="${pageContext.request.contextPath}/img/qr-yape.jpg"
                                 alt="Código QR Yape"
                                 class="codigo-qr">

                            <p>
                                Escanea el código QR desde tu aplicación Yape
                            </p>

                            <strong>
                                Número: 987 654 321
                            </strong>

                        </div>



                        <!-- =========================================
                             QR PLIN
                        ========================================== -->

                        <div id="qrPlin"
                             class="informacion-pago"
                             style="display:none;">

                            <h4>
                                <i class="fas fa-qrcode"></i>
                                Pago con Plin
                            </h4>

                            <img src="${pageContext.request.contextPath}/img/qr-plin.jpg"
                                 alt="Código QR Plin"
                                 class="codigo-qr">

                            <p>
                                Escanea el código QR desde tu aplicación Plin
                            </p>

                            <strong>
                                Número: 987 654 321
                            </strong>

                        </div>



                        <!-- =========================================
                             DATOS BANCARIOS
                        ========================================== -->

                        <div id="datosBancarios"
                             class="informacion-pago"
                             style="display:none;">

                            <h4>
                                <i class="fas fa-university"></i>
                                Datos para transferencia
                            </h4>

                            <div class="dato-banco">

                                <span>Banco</span>

                                <strong>BCP</strong>

                            </div>

                            <div class="dato-banco">

                                <span>Cuenta Corriente</span>

                                <strong>
                                    123-4567890-123
                                </strong>

                            </div>

                            <div class="dato-banco">

                                <span>CCI</span>

                                <strong>
                                    002-123-456789012345-12
                                </strong>

                            </div>

                            <div class="dato-banco">

                                <span>Titular</span>

                                <strong>
                                    CANCHA LA 10
                                </strong>

                            </div>

                        </div>



                        <!-- BOTÓN PAGAR -->

                        <button type="submit"
                                class="btn-pagar-final">

                            <i class="fas fa-lock"></i>

                            Confirmar y pagar

                        </button>


                        <p class="pago-seguro">

                            <i class="fas fa-shield-alt"></i>

                            Tus datos están protegidos y tu pago es seguro

                        </p>


                    </form>

                </div>

            </c:if>

        </div>

    </section>

</main>



<!-- =========================================
     ESTILOS CANCHA LA 10
========================================= -->

<style>

:root {

    --rojo: #f22635;
    --rojo-hover: #d91c2b;
    --rojo-suave: #fff1f2;

    --negro: #171717;
    --gris: #707070;

    --fondo: #f5f6f8;
    --blanco: #ffffff;

    --borde: #e7e7e7;

}


/* CONTENIDO */

body {

    background: var(--fondo);

}


.section-card {

    width: min(1050px, 92%);

    margin: 60px auto 80px;

}


.glass-card {

    background: var(--blanco);

    border: 1px solid var(--borde);

    border-radius: 20px;

    padding: 32px;

    box-shadow:
        0 15px 45px rgba(0, 0, 0, 0.07);

}


/* =========================================
   TÍTULO
========================================= */

.pago-header {

    display: flex;

    align-items: center;

    gap: 12px;

    margin-bottom: 25px;

}


.titulo-linea {

    width: 5px;

    height: 40px;

    border-radius: 10px;

    background: var(--rojo);

}


.pago-header h2 {

    margin: 0;

    color: var(--negro);

    font-size: 28px;

    font-weight: 800;

}


.pago-header h2 i {

    color: var(--rojo);

    margin-right: 8px;

}


/* =========================================
   RESUMEN
========================================= */

.resumen-pago {

    background: #ffffff;

    border: 1px solid var(--borde);

    border-radius: 16px;

    padding: 25px;

    margin-bottom: 30px;

}


.resumen-pago h3 {

    margin: 0 0 20px;

    color: var(--negro);

    font-size: 19px;

    font-weight: 800;

}


.resumen-pago h3 i {

    color: var(--rojo);

    margin-right: 7px;

}


.resumen-linea {

    display: flex;

    align-items: center;

    justify-content: space-between;

    padding: 13px 0;

    border-bottom: 1px solid #f0f0f0;

    color: var(--gris);

}


.resumen-linea span {

    display: flex;

    align-items: center;

    gap: 9px;

}


.resumen-linea span i {

    color: var(--rojo);

    width: 18px;

}


.resumen-linea strong {

    color: var(--negro);

    text-align: right;

}


.resumen-linea.total {

    margin-top: 10px;

    padding-top: 20px;

    border-top: 2px solid var(--rojo);

    border-bottom: none;

    color: var(--rojo);

    font-size: 19px;

    font-weight: 800;

}


.resumen-linea.total span {

    color: var(--negro);

}


.resumen-linea.total strong {

    color: var(--rojo);

    font-size: 22px;

}


/* =========================================
   MÉTODOS DE PAGO
========================================= */

.subtitulo-pago {

    color: var(--negro);

    font-size: 19px;

    margin-bottom: 20px;

}


.metodos-pago {

    display: flex;

    flex-direction: column;

    gap: 12px;

    margin-bottom: 25px;

}


.metodo-pago {

    position: relative;

    display: flex;

    align-items: center;

    gap: 15px;

    padding: 16px 18px;

    background: #ffffff;

    border: 1px solid #e4e4e4;

    border-radius: 14px;

    cursor: pointer;

    transition:
        transform 0.2s ease,
        border-color 0.2s ease,
        box-shadow 0.2s ease,
        background 0.2s ease;

}


.metodo-pago:hover {

    transform: translateY(-2px);

    border-color: #f2a7ae;

    box-shadow:
        0 8px 20px rgba(0, 0, 0, 0.06);

}


.metodo-pago input {

    position: absolute;

    opacity: 0;

}


.metodo-icono {

    width: 45px;

    height: 45px;

    display: flex;

    align-items: center;

    justify-content: center;

    background: var(--rojo-suave);

    border-radius: 12px;

    color: var(--rojo);

    font-size: 20px;

}


.metodo-texto {

    display: flex;

    flex-direction: column;

    gap: 4px;

    flex: 1;

}


.metodo-texto strong {

    color: var(--negro);

    font-size: 15px;

}


.metodo-texto small {

    color: var(--gris);

    font-size: 12px;

}


.metodo-check {

    width: 26px;

    height: 26px;

    display: flex;

    align-items: center;

    justify-content: center;

    border: 2px solid #d8d8d8;

    border-radius: 50%;

    color: transparent;

    transition:
        background 0.2s ease,
        border-color 0.2s ease;

}


/* MÉTODO SELECCIONADO */

.metodo-pago:has(input:checked) {

    background: #fff8f8;

    border-color: var(--rojo);

}


.metodo-pago:has(input:checked) .metodo-icono {

    background: var(--rojo);

    color: #ffffff;

}


.metodo-pago:has(input:checked) .metodo-check {

    background: var(--rojo);

    border-color: var(--rojo);

    color: #ffffff;

}


/* =========================================
   INFORMACIÓN DE YAPE / PLIN / BANCO
========================================= */

.informacion-pago {

    background: #fffafa;

    border: 1px solid #f2c7cb;

    border-radius: 16px;

    padding: 25px;

    margin: 20px 0;

    text-align: center;

}


.informacion-pago h4 {

    color: var(--negro);

    margin: 0 0 18px;

    font-size: 18px;

}


.informacion-pago h4 i {

    color: var(--rojo);

    margin-right: 7px;

}


.codigo-qr {

    width: 200px;

    max-width: 100%;

    border-radius: 12px;

    border: 1px solid #eeeeee;

    padding: 8px;

    background: #ffffff;

}


.informacion-pago p {

    color: var(--gris);

}


.informacion-pago strong {

    color: var(--negro);

}


/* DATOS BANCARIOS */

.dato-banco {

    display: flex;

    justify-content: space-between;

    padding: 12px 0;

    border-bottom: 1px solid #f0dfe0;

    text-align: left;

}


.dato-banco span {

    color: var(--gris);

}


.dato-banco strong {

    color: var(--negro);

}


/* =========================================
   BOTÓN PAGAR
========================================= */

.btn-pagar-final {

    width: 100%;

    display: flex;

    align-items: center;

    justify-content: center;

    gap: 10px;

    padding: 16px;

    background: var(--rojo);

    border: none;

    border-radius: 12px;

    color: #ffffff;

    font-size: 16px;

    font-weight: 750;

    cursor: pointer;

    transition:
        transform 0.2s ease,
        background 0.2s ease,
        box-shadow 0.2s ease;

}


.btn-pagar-final:hover {

    background: var(--rojo-hover);

    transform: translateY(-2px);

    box-shadow:
        0 10px 22px rgba(242, 38, 53, 0.25);

}


.pago-seguro {

    text-align: center;

    margin-top: 15px;

    color: var(--gris);

    font-size: 12px;

}


.pago-seguro i {

    color: var(--rojo);

    margin-right: 5px;

}


/* =========================================
   RESPONSIVE
========================================= */

@media (max-width: 768px) {

    .section-card {

        width: 94%;

        margin: 35px auto 50px;

    }


    .glass-card {

        padding: 22px 18px;

    }


    .pago-header h2 {

        font-size: 23px;

    }


    .resumen-pago {

        padding: 18px;

    }


    .resumen-linea {

        flex-direction: column;

        align-items: flex-start;

        gap: 7px;

    }


    .resumen-linea strong {

        text-align: left;

    }


    .metodo-pago {

        padding: 14px;

    }


    .dato-banco {

        flex-direction: column;

        gap: 5px;

    }

}


@media (max-width: 480px) {

    .pago-header h2 {

        font-size: 21px;

    }


    .titulo-linea {

        height: 34px;

    }


    .metodo-icono {

        width: 40px;

        height: 40px;

    }


    .metodo-texto small {

        font-size: 11px;

    }

}

</style>



<!-- =========================================
     JAVASCRIPT
========================================= -->

<script>

const radios = document.querySelectorAll(
    'input[name="metodoPago"]'
);


radios.forEach(radio => {

    radio.addEventListener('change', function() {


        document.getElementById('qrYape').style.display =
            this.value === 'YAPE'
            ? 'block'
            : 'none';


        document.getElementById('qrPlin').style.display =
            this.value === 'PLIN'
            ? 'block'
            : 'none';


        document.getElementById('datosBancarios').style.display =
            this.value === 'TRANSFERENCIA'
            ? 'block'
            : 'none';


    });

});

</script>


<jsp:include page="includes/footer.jsp" />