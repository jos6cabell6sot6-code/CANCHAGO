<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>

<jsp:include page="includes/header.jsp" />

<link rel="stylesheet"
      href="${pageContext.request.contextPath}/css/galeria.css">

<main class="galeria-main">

    <section class="section-card">

        <div class="glass-card">

            <!-- ENCABEZADO -->
            <div class="galeria-header">

                <div class="titulo-galeria">
                    <i class="fas fa-camera"></i>

                    <div>
                        <h2>Galería de Imágenes</h2>
                        <p>
                            Conoce nuestras instalaciones y vive la experiencia
                            CANCHA LA 10
                        </p>
                    </div>
                </div>

            </div>


            <!-- FILTROS -->
            <div class="galeria-filtros">

                <button class="filtro-btn activo" data-filter="todos">
                    Todas
                </button>

                <button class="filtro-btn" data-filter="futbol">
                    <i class="fas fa-futbol"></i>
                    Fútbol
                </button>

                <button class="filtro-btn" data-filter="tenis">
                    <i class="fas fa-table-tennis"></i>
                    Tenis
                </button>

                <button class="filtro-btn" data-filter="instalaciones">
                    <i class="fas fa-building"></i>
                    Instalaciones
                </button>

            </div>


            <!-- GALERÍA -->
            <div class="galeria-grid">

                <!-- IMAGEN 1 -->
                <div class="galeria-item" data-category="futbol">

                    <img src="${pageContext.request.contextPath}/img/galeria/cancha-futbol.jpg"
                         alt="Cancha de fútbol">

                    <div class="galeria-overlay">

                        <div>
                            <i class="fas fa-futbol"></i>
                            <h3>Cancha de Fútbol</h3>
                            <p>Disfruta una experiencia deportiva única</p>
                        </div>

                        <i class="fas fa-search-plus zoom-icon"></i>

                    </div>

                </div>


                <!-- IMAGEN 2 -->
                <div class="galeria-item" data-category="tenis">

                    <img src="${pageContext.request.contextPath}/img/galeria/cancha-tenis.jpg"
                         alt="Cancha de tenis">

                    <div class="galeria-overlay">

                        <div>
                            <i class="fas fa-table-tennis"></i>
                            <h3>Cancha de Tenis</h3>
                            <p>Espacios preparados para tu deporte</p>
                        </div>

                        <i class="fas fa-search-plus zoom-icon"></i>

                    </div>

                </div>


                <!-- IMAGEN 3 -->
                <div class="galeria-item" data-category="futbol">

                    <img src="${pageContext.request.contextPath}/img/galeria/cancha-futbol-2.jpg"
                         alt="Instalaciones deportivas">

                    <div class="galeria-overlay">

                        <div>
                            <i class="fas fa-futbol"></i>
                            <h3>Instalaciones Deportivas</h3>
                            <p>El mejor espacio para jugar</p>
                        </div>

                        <i class="fas fa-search-plus zoom-icon"></i>

                    </div>

                </div>


                <!-- IMAGEN 4 -->
                <div class="galeria-item" data-category="instalaciones">

                    <img src="${pageContext.request.contextPath}/img/galeria/instalaciones.jpg"
                         alt="Instalaciones">

                    <div class="galeria-overlay">

                        <div>
                            <i class="fas fa-building"></i>
                            <h3>Nuestras Instalaciones</h3>
                            <p>Comodidad y seguridad para todos</p>
                        </div>

                        <i class="fas fa-search-plus zoom-icon"></i>

                    </div>

                </div>

            </div>


            <!-- MENSAJE SI NO HAY RESULTADOS -->
            <div class="sin-resultados" id="sinResultados">

                <i class="fas fa-images"></i>

                <h3>No encontramos imágenes</h3>

                <p>
                    Intenta seleccionar otra categoría.
                </p>

            </div>

        </div>

    </section>

</main>


<!-- MODAL PARA VER IMAGEN -->
<div class="modal-galeria" id="modalGaleria">

    <span class="cerrar-modal" id="cerrarModal">
        <i class="fas fa-times"></i>
    </span>

    <img id="imagenModal" src="" alt="Imagen ampliada">

</div>


<script>

document.addEventListener("DOMContentLoaded", function () {

    const filtros = document.querySelectorAll(".filtro-btn");
    const items = document.querySelectorAll(".galeria-item");
    const sinResultados = document.getElementById("sinResultados");


    /* FILTROS */

    filtros.forEach(function (boton) {

        boton.addEventListener("click", function () {

            filtros.forEach(function (b) {
                b.classList.remove("activo");
            });

            boton.classList.add("activo");

            const filtro = boton.dataset.filter;

            let visibles = 0;

            items.forEach(function (item) {

                if (
                    filtro === "todos" ||
                    item.dataset.category === filtro
                ) {

                    item.style.display = "block";
                    visibles++;

                } else {

                    item.style.display = "none";

                }

            });


            if (visibles === 0) {

                sinResultados.style.display = "block";

            } else {

                sinResultados.style.display = "none";

            }

        });

    });


    /* MODAL */

    const modal = document.getElementById("modalGaleria");
    const imagenModal = document.getElementById("imagenModal");
    const cerrarModal = document.getElementById("cerrarModal");


    items.forEach(function (item) {

        item.addEventListener("click", function () {

            const imagen = item.querySelector("img");

            imagenModal.src = imagen.src;

            modal.classList.add("activo");

        });

    });


    cerrarModal.addEventListener("click", function () {

        modal.classList.remove("activo");

    });


    modal.addEventListener("click", function (e) {

        if (e.target === modal) {

            modal.classList.remove("activo");

        }

    });

});

</script>


<jsp:include page="includes/footer.jsp" />