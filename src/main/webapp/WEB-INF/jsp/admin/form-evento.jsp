
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt"%>

<!DOCTYPE html>
<html lang="es">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>
        CanchaGO - ${empty evento.id ? 'Nuevo Evento' : 'Editar Evento'}
    </title>

    <!-- Google Fonts -->
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700;800&display=swap"
          rel="stylesheet">

    <!-- Font Awesome -->
    <link rel="stylesheet"
          href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0-beta3/css/all.min.css">

    <!-- CSS GENERAL -->
    <link rel="stylesheet"
          href="${pageContext.request.contextPath}/css/styles.css">

    <!-- CSS DEL PANEL ADMINISTRADOR -->
    <link rel="stylesheet"
          href="${pageContext.request.contextPath}/css/admin/dashboard.css">

    <!-- CSS DEL FORMULARIO DE EVENTOS -->
    <link rel="stylesheet"
          href="${pageContext.request.contextPath}/css/admin/form-evento.css">

</head>

<body class="admin-body">

<div class="admin-container">

    <!-- ========================================
         SIDEBAR
    ========================================= -->

    <aside class="admin-sidebar">

        <div class="sidebar-header">

            <div class="logo-circle">
                <i class="fas fa-futbol"></i>
            </div>

            <h3>Cancha<span>GO</span></h3>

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
                    <a href="${pageContext.request.contextPath}/admin/sedes">
                        <i class="fas fa-building"></i>
                        <span>Sedes</span>
                    </a>
                </li>

                <li>
                    <a href="${pageContext.request.contextPath}/admin/horarios">
                        <i class="fas fa-clock"></i>
                        <span>Horarios</span>
                    </a>
                </li>

                <li>
                    <a href="${pageContext.request.contextPath}/admin/reservas">
                        <i class="fas fa-calendar-check"></i>
                        <span>Reservas</span>
                    </a>
                </li>

                <li>
                    <a href="${pageContext.request.contextPath}/admin/eventos"
                       class="active">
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

                <li class="logout">
                    <a href="${pageContext.request.contextPath}/logout">
                        <i class="fas fa-sign-out-alt"></i>
                        <span>Cerrar Sesión</span>
                    </a>
                </li>

            </ul>

        </nav>

    </aside>


    <!-- ========================================
         CONTENIDO PRINCIPAL
    ========================================= -->

    <main class="admin-main">

        <!-- ENCABEZADO -->

        <div class="admin-header">

            <i class="fas ${empty evento.id ? 'fa-plus-circle' : 'fa-edit'}"></i>

            <div>
                <h1>
                    ${empty evento.id ? 'Nuevo Evento' : 'Editar Evento'}
                </h1>

                <p>
                    ${empty evento.id
                        ? 'Registra un nuevo evento deportivo en CanchaGO'
                        : 'Actualiza la información del evento seleccionado'}
                </p>
            </div>

        </div>


        <!-- FORMULARIO -->

        <div class="form-evento-container">

            <div class="form-evento-card">

                <div class="form-evento-header">

                    <h2>
                        <i class="fas fa-calendar-plus"></i>
                        Información del Evento
                    </h2>

                    <p>
                        Completa los siguientes campos para gestionar el evento.
                    </p>

                </div>


                <form class="form-evento"
                      action="${pageContext.request.contextPath}/admin/eventos/${empty evento.id ? 'guardar' : 'actualizar'}"
                      method="post">


                    <!-- ID DEL EVENTO -->

                    <c:if test="${not empty evento.id}">

                        <input type="hidden"
                               name="id"
                               value="${evento.id}">

                    </c:if>


                    <!-- TÍTULO -->

                    <div class="form-group">

                        <label for="titulo">
                            <i class="fas fa-heading"></i>
                            Título del Evento
                        </label>

                        <input type="text"
                               id="titulo"
                               name="titulo"
                               value="${evento.titulo}"
                               placeholder="Ingrese el nombre del evento"
                               required>

                    </div>


                    <!-- DESCRIPCIÓN -->

                    <div class="form-group">

                        <label for="descripcion">
                            <i class="fas fa-align-left"></i>
                            Descripción
                        </label>

                        <textarea id="descripcion"
                                  name="descripcion"
                                  rows="5"
                                  placeholder="Ingrese una descripción del evento"
                                  required>${evento.descripcion}</textarea>

                    </div>


                    <!-- FECHA Y HORARIOS -->

                    <div class="form-row-3">

                        <div class="form-group">

                            <label for="fechaEvento">
                                <i class="fas fa-calendar-day"></i>
                                Fecha del Evento
                            </label>

                            <input type="date"
                                   id="fechaEvento"
                                   name="fechaEvento"
                                   value="${evento.fechaEvento}"
                                   required>

                        </div>


                        <div class="form-group">

                            <label for="horaInicio">
                                <i class="fas fa-clock"></i>
                                Hora de Inicio
                            </label>

                            <input type="time"
                                   id="horaInicio"
                                   name="horaInicio"
                                   value="${evento.horaInicio}"
                                   required>

                        </div>


                        <div class="form-group">

                            <label for="horaFin">
                                <i class="fas fa-clock"></i>
                                Hora de Fin
                            </label>

                            <input type="time"
                                   id="horaFin"
                                   name="horaFin"
                                   value="${evento.horaFin}"
                                   required>

                        </div>

                    </div>


                    <!-- UBICACIÓN Y CAPACIDAD -->

                    <div class="form-row">

                        <div class="form-group">

                            <label for="ubicacion">
                                <i class="fas fa-map-marker-alt"></i>
                                Ubicación
                            </label>

                            <input type="text"
                                   id="ubicacion"
                                   name="ubicacion"
                                   value="${evento.ubicacion}"
                                   placeholder="Ejemplo: CanchaGO"
                                   required>

                        </div>


                        <div class="form-group">

                            <label for="capacidad">
                                <i class="fas fa-users"></i>
                                Capacidad
                            </label>

                            <input type="number"
                                   id="capacidad"
                                   name="capacidad"
                                   value="${evento.capacidad}"
                                   placeholder="Número de personas"
                                   min="1"
                                   required>

                        </div>

                    </div>


                    <!-- IMAGEN -->

                    <div class="form-group">

                        <label for="imagenUrl">
                            <i class="fas fa-image"></i>
                            URL de la Imagen
                        </label>

                        <input type="text"
                               id="imagenUrl"
                               name="imagenUrl"
                               value="${evento.imagenUrl}"
                               placeholder="/img/eventos/nombre.jpg">

                        <small>
                            Ingresa la ruta o URL de la imagen del evento.
                        </small>

                        <div class="image-preview" id="imagePreview">

                            <c:if test="${not empty evento.imagenUrl}">

                                <img src="${pageContext.request.contextPath}${evento.imagenUrl}"
                                     alt="Vista previa del evento">

                            </c:if>

                        </div>

                    </div>


                    <!-- ESTADO -->

                    <div class="form-group">

                        <label for="estado">
                            <i class="fas fa-circle"></i>
                            Estado del Evento
                        </label>

                        <select id="estado" name="estado">

                            <option value="PROXIMO"
                                ${evento.estado == 'PROXIMO' ? 'selected' : ''}>
                                Próximo
                            </option>

                            <option value="EN_CURSO"
                                ${evento.estado == 'EN_CURSO' ? 'selected' : ''}>
                                En Curso
                            </option>

                            <option value="FINALIZADO"
                                ${evento.estado == 'FINALIZADO' ? 'selected' : ''}>
                                Finalizado
                            </option>

                            <option value="CANCELADO"
                                ${evento.estado == 'CANCELADO' ? 'selected' : ''}>
                                Cancelado
                            </option>

                        </select>

                    </div>


                    <!-- BOTONES -->

                    <div class="form-actions">

                        <button type="submit" class="btn-save">

                            <i class="fas fa-save"></i>

                            ${empty evento.id ? 'Guardar Evento' : 'Actualizar Evento'}

                        </button>


                        <a href="${pageContext.request.contextPath}/admin/eventos"
                           class="btn-cancel">

                            <i class="fas fa-times"></i>
                            Cancelar

                        </a>

                    </div>

                </form>

            </div>

        </div>

    </main>

</div>


<!-- ========================================
     JAVASCRIPT - VISTA PREVIA DE IMAGEN
========================================= -->

<script>

    const imagenUrlInput = document.getElementById('imagenUrl');
    const imagePreview = document.getElementById('imagePreview');

    const contextPath = '${pageContext.request.contextPath}';

    imagenUrlInput.addEventListener('input', function () {

        const url = this.value.trim();

        if (url && (url.startsWith('http') || url.startsWith('/img'))) {

            let imageUrl;

            if (url.startsWith('http')) {
                imageUrl = url;
            } else {
                imageUrl = contextPath + url;
            }

            imagePreview.innerHTML = '';

            const img = document.createElement('img');
            img.src = imageUrl;
            img.alt = 'Vista previa del evento';

            imagePreview.appendChild(img);

        } else {

            imagePreview.innerHTML = '';

        }

    });

</script>

</body>
</html>
