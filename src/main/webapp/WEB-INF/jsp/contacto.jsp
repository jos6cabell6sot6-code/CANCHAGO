<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<jsp:include page="includes/header.jsp" />

<link rel="stylesheet"
      href="${pageContext.request.contextPath}/css/contacto.css">

<main class="contacto-page">

    <!-- ENCABEZADO -->
    <section class="contacto-hero">

        <div class="contacto-hero-content">

            <div class="titulo-icono">
                <i class="fas fa-headset"></i>
            </div>

            <div>
                <h1>Contáctanos</h1>
                <p>
                    Estamos listos para ayudarte con tus reservas y consultas.
                </p>
            </div>

        </div>

    </section>


    <!-- CONTENIDO PRINCIPAL -->

    <section class="contacto-container">

        <div class="contacto-grid">


            <!-- INFORMACIÓN -->

            <div class="contacto-info">

                <h2>
                    <i class="fas fa-address-book"></i>
                    Información de contacto
                </h2>


                <div class="contacto-item">

                    <div class="contacto-icon">
                        <i class="fas fa-map-marker-alt"></i>
                    </div>

                    <div>
                        <h3>Dirección</h3>
                        <p>Av. Deportiva 123, San Borja</p>
                        <p>Lima - Perú</p>
                    </div>

                </div>


                <div class="contacto-item">

                    <div class="contacto-icon">
                        <i class="fas fa-phone"></i>
                    </div>

                    <div>
                        <h3>Teléfono</h3>
                        <p>+51 987 654 321</p>
                        <p>(01) 123 4567</p>
                    </div>

                </div>


                <div class="contacto-item">

                    <div class="contacto-icon">
                        <i class="fas fa-envelope"></i>
                    </div>

                    <div>
                        <h3>Correo electrónico</h3>
                        <p>reservas@canchala10.pe</p>
                        <p>ventas@canchala10.pe</p>
                    </div>

                </div>


                <div class="contacto-item">

                    <div class="contacto-icon">
                        <i class="fas fa-clock"></i>
                    </div>

                    <div>
                        <h3>Horario de atención</h3>
                        <p>Lunes a Domingo</p>
                        <p>8:00 am - 10:00 pm</p>
                    </div>

                </div>


            </div>



            <!-- FORMULARIO -->

            <div class="contacto-formulario">

                <h2>
                    <i class="fas fa-paper-plane"></i>
                    Envíanos un mensaje
                </h2>


                <p class="form-descripcion">
                    Completa el formulario y nos comunicaremos contigo lo antes posible.
                </p>


                <form id="contactoForm"
                      onsubmit="event.preventDefault(); mostrarMensaje();">


                    <div class="form-row">


                        <div class="form-group">

                            <label>
                                <i class="fas fa-user"></i>
                                Nombre
                            </label>

                            <input
                                type="text"
                                placeholder="Tu nombre completo"
                                required>

                        </div>


                        <div class="form-group">

                            <label>
                                <i class="fas fa-envelope"></i>
                                Correo electrónico
                            </label>

                            <input
                                type="email"
                                placeholder="tu@email.com"
                                required>

                        </div>


                    </div>



                    <div class="form-group">

                        <label>
                            <i class="fas fa-phone"></i>
                            Teléfono
                        </label>

                        <input
                            type="tel"
                            placeholder="987 654 321">

                    </div>



                    <div class="form-group">

                        <label>
                            <i class="fas fa-comment"></i>
                            Mensaje
                        </label>

                        <textarea
                            rows="6"
                            placeholder="Escribe tu mensaje aquí..."
                            required></textarea>

                    </div>



                    <button
                        type="submit"
                        class="btn-enviar">

                        Enviar mensaje

                        <i class="fas fa-paper-plane"></i>

                    </button>


                    <div
                        id="mensajeExito"
                        class="mensaje-exito">

                        <i class="fas fa-check-circle"></i>

                        ¡Mensaje enviado correctamente!
                        Nos comunicaremos contigo pronto.

                    </div>


                </form>

            </div>


        </div>


        <!-- MAPA -->

        <div class="mapa-container">

            <div class="mapa-header">

                <h2>

                    <i class="fas fa-map-marked-alt"></i>

                    Nuestra ubicación

                </h2>

                <p>
                    Visítanos y disfruta de nuestras instalaciones deportivas.
                </p>

            </div>


            <div class="mapa">

                <iframe
                    src="https://www.google.com/maps/embed?pb=!1m18!1m12!1m3!1d3901.5!2d-77.016667!3d-12.083333"
                    width="100%"
                    height="400"
                    style="border:0;"
                    allowfullscreen=""
                    loading="lazy">

                </iframe>

            </div>

        </div>


    </section>

</main>



<script>

function mostrarMensaje() {

    const mensaje =
        document.getElementById("mensajeExito");

    mensaje.style.display = "block";

    document.getElementById("contactoForm").reset();


    setTimeout(function() {

        mensaje.style.display = "none";

    }, 5000);

}

</script>


<jsp:include page="includes/footer.jsp" />