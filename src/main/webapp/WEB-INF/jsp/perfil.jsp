<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>

<jsp:include page="includes/header.jsp" />

<main>

    <section class="section-card">

        <div class="glass-card">

            <!-- TÍTULO -->
            <h2>
                <i class="fas fa-user-circle"></i>
                Mi Perfil
            </h2>


            <!-- MENSAJES -->

            <c:if test="${not empty success}">
                <div class="alert alert-success">
                    <i class="fas fa-check-circle"></i>
                    ${success}
                </div>
            </c:if>

            <c:if test="${not empty error}">
                <div class="alert alert-error">
                    <i class="fas fa-exclamation-circle"></i>
                    ${error}
                </div>
            </c:if>


            <div class="perfil-container">


                <!-- INFORMACIÓN DEL USUARIO -->

                <div class="perfil-header">

                    <div class="perfil-avatar">
                        <i class="fas fa-user"></i>
                    </div>


                    <div class="perfil-nombre">

                        <h3>
                            Bienvenido,
                            <span>
                                ${usuario.nombres} ${usuario.apellidos}
                            </span>
                        </h3>

                        <div class="perfil-datos">

                            <p>
                                <strong>DNI:</strong>
                                ${usuario.dni}
                            </p>

                            <p>
                                <strong>Rol:</strong>
                                ${usuario.rol}
                            </p>

                            <p>
                                <strong>Miembro desde:</strong>
                                ${fechaRegistroFormateada}
                            </p>

                        </div>

                    </div>

                </div>


                <!-- FORMULARIO -->

                <form action="${pageContext.request.contextPath}/perfil/actualizar"
                      method="post"
                      class="perfil-form">
                    <input type="hidden" name="${_csrf.parameterName}" value="${_csrf.token}">


                    <!-- DNI Y EMAIL -->

                    <div class="form-row">

                        <div class="form-group">

                            <label>
                                <i class="fas fa-id-card"></i>
                                DNI
                                <small>(No se puede modificar)</small>
                            </label>

                            <input type="text"
                                   name="dni"
                                   value="${usuario.dni}"
                                   readonly
                                   disabled
                                   class="readonly-input">

                        </div>


                        <div class="form-group">

                            <label>
                                <i class="fas fa-envelope"></i>
                                Email
                            </label>

                            <input type="email"
                                   name="email"
                                   value="${usuario.email}"
                                   required>

                        </div>

                    </div>


                    <!-- NOMBRES Y APELLIDOS -->

                    <div class="form-row">

                        <div class="form-group">

                            <label>
                                <i class="fas fa-user"></i>
                                Nombres
                            </label>

                            <input type="text"
                                   name="nombres"
                                   value="${usuario.nombres}"
                                   required>

                        </div>


                        <div class="form-group">

                            <label>
                                <i class="fas fa-user-tag"></i>
                                Apellidos
                            </label>

                            <input type="text"
                                   name="apellidos"
                                   value="${usuario.apellidos}"
                                   required>

                        </div>

                    </div>


                    <!-- TELÉFONO Y FECHA -->

                    <div class="form-row">

                        <div class="form-group">

                            <label>
                                <i class="fas fa-phone"></i>
                                Teléfono
                            </label>

                            <input type="tel"
                                   name="telefono"
                                   value="${usuario.telefono}"
                                   placeholder="9 dígitos">

                        </div>


                        <div class="form-group">

                            <label>
                                <i class="fas fa-calendar-alt"></i>
                                Fecha de Nacimiento
                            </label>

                            <input type="date"
                                   name="fechaNacimiento"
                                   value="${usuario.fechaNacimiento}">

                        </div>

                    </div>


                    <!-- CONTRASEÑA -->

                    <div class="form-group password-group">

                        <label>
                            <i class="fas fa-lock"></i>
                            Nueva Contraseña

                            <small>
                                (dejar en blanco para no cambiar)
                            </small>

                        </label>

                        <input type="password"
                               name="password"
                               placeholder="Nueva contraseña (mínimo 6 caracteres)">

                    </div>


                    <!-- BOTÓN -->

                    <button type="submit"
                            class="btn-actualizar">

                        <i class="fas fa-save"></i>

                        Actualizar datos

                    </button>


                </form>

            </div>

        </div>

    </section>

</main>


<link rel="stylesheet" href="${pageContext.request.contextPath}/css/vistas/perfil-1.css">


<script>

document
.querySelector('.perfil-form')
?.addEventListener('submit', function(e) {


    const telefono =
        document.querySelector(
            'input[name="telefono"]'
        ).value;


    if (
        telefono &&
        !/^\d{9}$/.test(telefono)
    ) {

        e.preventDefault();

        alert(
            'El teléfono debe tener exactamente 9 dígitos'
        );

        return;

    }


    const password =
        document.querySelector(
            'input[name="password"]'
        ).value;


    if (
        password &&
        password.length < 6
    ) {

        e.preventDefault();

        alert(
            'La contraseña debe tener al menos 6 caracteres'
        );

    }


});

</script>


<jsp:include page="includes/footer.jsp" />
