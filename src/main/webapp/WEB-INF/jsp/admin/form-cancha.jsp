
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>

<!DOCTYPE html>
<html lang="es">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>CanchaGO - ${empty cancha.id ? 'Nueva Cancha' : 'Editar Cancha'}</title>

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

    <!-- CSS DEL FORMULARIO DE CANCHAS -->
    <link rel="stylesheet"
          href="${pageContext.request.contextPath}/css/admin/form-cancha.css">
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
                    <a href="${pageContext.request.contextPath}/admin/canchas"
                       class="active">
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
                    <a href="${pageContext.request.contextPath}/logout"
                       class="logout">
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

            <div class="form-cancha-heading-icon">
                <i class="fas ${empty cancha.id ? 'fa-plus-circle' : 'fa-edit'}"></i>
            </div>

            <div>
                <h1>
                    ${empty cancha.id ? 'Nueva Cancha' : 'Editar Cancha'}
                </h1>

                <p>
                    ${empty cancha.id
                        ? 'Registra una nueva cancha deportiva en CanchaGO'
                        : 'Actualiza la información de la cancha seleccionada'}
                </p>
            </div>

        </div>


        <!-- ========================================
             FORMULARIO
        ========================================= -->

        <div class="form-cancha-container">

            <div class="form-cancha-card">

                <div class="form-cancha-header">

                    <h2>
                        <i class="fas fa-futbol"></i>
                        Información de la Cancha
                    </h2>

                    <p>
                        Completa los datos para registrar o actualizar una cancha deportiva.
                    </p>

                </div>


                <form class="form-cancha"
                      action="${pageContext.request.contextPath}/admin/canchas/${empty cancha.id ? 'guardar' : 'actualizar'}"
                      method="post">


                    <!-- ID DE LA CANCHA -->

                    <c:if test="${not empty cancha.id}">

                        <input type="hidden"
                               name="id"
                               value="${cancha.id}">

                    </c:if>


                    <!-- ========================================
                         ASIGNACIÓN DE SEDE
                    ========================================= -->

                    <div class="sede-container">

                        <div class="sede-container-title">

                            <div class="sede-icon">
                                <i class="fas fa-building"></i>
                            </div>

                            <div>
                                <h3>Asignación de sede</h3>
                                <p>Selecciona dónde estará ubicada esta cancha.</p>
                            </div>

                        </div>


                        <div class="form-group">

                            <label for="sedeId">
                                <i class="fas fa-map-marker-alt"></i>
                                Sede deportiva
                            </label>

                            <select name="sedeId"
                                    id="sedeId"
                                    required>

                                <option value="">
                                    -- Selecciona una sede --
                                </option>

                                <c:forEach var="sede" items="${sedes}">

                                    <option value="${sede.id}"
                                        <c:if test="${cancha.sede != null && cancha.sede.id == sede.id}">
                                            selected
                                        </c:if>>
                                        ${sede.nombre} - ${sede.direccion}
                                    </option>

                                </c:forEach>

                                <!-- Conservar visualmente una sede anterior inactiva -->

                                <c:if test="${cancha.sede != null && cancha.sede.estado == 'INACTIVA'}">

                                    <option value="${cancha.sede.id}" selected>
                                        ${cancha.sede.nombre} - INACTIVA
                                    </option>

                                </c:if>

                            </select>

                            <span class="form-help">
                                Las nuevas canchas solo pueden asignarse a sedes activas.
                            </span>

                        </div>


                        <c:if test="${cancha.sede != null}">

                            <div class="sede-seleccionada">

                                <i class="fas fa-check-circle"></i>

                                <span>
                                    Sede actualmente asociada:
                                    <strong>${cancha.sede.nombre}</strong>
                                </span>

                            </div>

                        </c:if>

                    </div>


                    <!-- ========================================
                         NOMBRE Y TIPO DE DEPORTE
                    ========================================= -->

                    <div class="form-row">

                        <div class="form-group">

                            <label for="nombre">
                                <i class="fas fa-tag"></i>
                                Nombre de la Cancha
                            </label>

                            <input type="text"
                                   id="nombre"
                                   name="nombre"
                                   value="${cancha.nombre}"
                                   placeholder="Ejemplo: Cancha Fútbol 7"
                                   required>

                        </div>


                        <div class="form-group">

                            <label for="tipo">
                                <i class="fas fa-futbol"></i>
                                Tipo de Deporte
                            </label>

                            <select name="tipo"
                                    id="tipo"
                                    required>

                                <option value="">
                                    Seleccione un deporte
                                </option>

                                <option value="Fútbol"
                                    ${cancha.tipo == 'Fútbol' ? 'selected' : ''}>
                                    Fútbol
                                </option>

                                <option value="Tenis"
                                    ${cancha.tipo == 'Tenis' ? 'selected' : ''}>
                                    Tenis
                                </option>

                                <option value="Básquet"
                                    ${cancha.tipo == 'Básquet' ? 'selected' : ''}>
                                    Básquet
                                </option>

                                <option value="Vóley"
                                    ${cancha.tipo == 'Vóley' ? 'selected' : ''}>
                                    Vóley
                                </option>

                                <option value="Paddle"
                                    ${cancha.tipo == 'Paddle' ? 'selected' : ''}>
                                    Paddle
                                </option>

                                <option value="Frontón"
                                    ${cancha.tipo == 'Frontón' ? 'selected' : ''}>
                                    Frontón
                                </option>

                            </select>

                        </div>

                    </div>


                    <!-- ========================================
                         DESCRIPCIÓN
                    ========================================= -->

                    <div class="form-group">

                        <label for="descripcion">
                            <i class="fas fa-align-left"></i>
                            Descripción
                        </label>

                        <textarea name="descripcion"
                                  id="descripcion"
                                  placeholder="Ingrese una breve descripción de la cancha..."
                                  rows="4">${cancha.descripcion}</textarea>

                    </div>


                    <!-- ========================================
                         PRECIO Y CAPACIDAD
                    ========================================= -->

                    <div class="form-row">

                        <div class="form-group">

                            <label for="precioHora">
                                <i class="fas fa-money-bill-wave"></i>
                                Precio por Hora
                            </label>

                            <div class="input-with-icon">

                                <span class="input-prefix">S/</span>

                                <input type="number"
                                       step="0.01"
                                       min="0"
                                       id="precioHora"
                                       name="precioHora"
                                       value="${cancha.precioHora}"
                                       placeholder="Ejemplo: 50.00"
                                       required>

                            </div>

                        </div>


                        <div class="form-group">

                            <label for="capacidad">
                                <i class="fas fa-users"></i>
                                Capacidad
                            </label>

                            <input type="number"
                                   min="1"
                                   id="capacidad"
                                   name="capacidad"
                                   value="${cancha.capacidad}"
                                   placeholder="Número de personas"
                                   required>

                        </div>

                    </div>


                    <!-- ========================================
                         IMAGEN
                    ========================================= -->

                    <div class="form-group">

                        <label for="imagenUrl">
                            <i class="fas fa-image"></i>
                            URL de la Imagen
                        </label>

                        <input type="text"
                               name="imagenUrl"
                               id="imagenUrl"
                               value="${cancha.imagenUrl}"
                               placeholder="/img/canchas/nombre.jpg">

                        <span class="form-help">
                            Puedes utilizar una ruta local o una URL de imagen.
                        </span>

                        <div class="image-preview"
                             id="imagePreview">

                            <c:if test="${not empty cancha.imagenUrl}">

                                <img src="${pageContext.request.contextPath}${cancha.imagenUrl}"
                                     alt="Vista previa de la cancha">

                            </c:if>

                        </div>

                    </div>


                    <!-- ========================================
                         ESTADO
                    ========================================= -->

                    <div class="form-group">

                        <label for="estado">
                            <i class="fas fa-circle"></i>
                            Estado de la Cancha
                        </label>

                        <select name="estado"
                                id="estado">

                            <option value="DISPONIBLE"
                                ${cancha.estado == 'DISPONIBLE' || empty cancha.estado ? 'selected' : ''}>
                                Disponible
                            </option>

                            <option value="MANTENIMIENTO"
                                ${cancha.estado == 'MANTENIMIENTO' ? 'selected' : ''}>
                                Mantenimiento
                            </option>

                            <option value="RESERVADO"
                                ${cancha.estado == 'RESERVADO' ? 'selected' : ''}>
                                Reservado
                            </option>

                        </select>

                    </div>


                    <!-- ========================================
                         BOTONES
                    ========================================= -->

                    <div class="form-actions">

                        <button type="submit"
                                class="btn-save">

                            <i class="fas fa-save"></i>

                            ${empty cancha.id ? 'Guardar Cancha' : 'Actualizar Cancha'}

                        </button>


                        <a href="${pageContext.request.contextPath}/admin/canchas"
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

    const contexto = '${pageContext.request.contextPath}';

    // Vista previa de la imagen
    imagenUrlInput.addEventListener('input', function () {

        const url = this.value.trim();

        if (!url) {
            imagePreview.innerHTML = '';
            return;
        }

        let imageSrc;

        if (url.startsWith('http://') ||
            url.startsWith('https://')) {

            imageSrc = url;

        } else if (url.startsWith('/')) {

            imageSrc = contexto + url;

        } else {

            imagePreview.innerHTML =
                '<small class="image-error">' +
                'Introduce una URL válida o una ruta que comience con /' +
                '</small>';

            return;
        }

        const imagen = document.createElement('img');

        imagen.src = imageSrc;
        imagen.alt = 'Vista previa de la cancha';

        imagen.onerror = function () {

            imagePreview.innerHTML =
                '<small class="image-error">' +
                'No se pudo cargar la imagen.' +
                '</small>';

        };

        imagePreview.innerHTML = '';
        imagePreview.appendChild(imagen);

    });

</script>

</body>
</html>
