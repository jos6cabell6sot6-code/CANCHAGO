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


<style>

/* =========================================
   PERFIL - TEMÁTICA CANCHA LA 10
========================================= */

.perfil-container {
    max-width: 900px;
    margin: 0 auto;
}


/* =========================================
   CABECERA DEL PERFIL
========================================= */

.perfil-header {

    display: flex;
    align-items: center;
    gap: 25px;

    padding: 20px 0 25px;

    margin-bottom: 25px;

    border-bottom: 2px solid #ef233c;

}


.perfil-avatar {

    width: 95px;
    height: 95px;

    min-width: 95px;

    border-radius: 50%;

    background: #ef233c;

    display: flex;

    align-items: center;
    justify-content: center;

    box-shadow: 0 8px 20px rgba(239, 35, 60, 0.25);

}


.perfil-avatar i {

    font-size: 3.2rem;

    color: white;

}


.perfil-nombre h3 {

    margin: 0 0 12px;

    font-size: 1.6rem;

    color: #222;

}


.perfil-nombre h3 span {

    color: #ef233c;

}


.perfil-datos {

    display: flex;

    flex-wrap: wrap;

    gap: 10px 25px;

}


.perfil-datos p {

    margin: 0;

    color: #555;

    font-size: 0.95rem;

}


.perfil-datos strong {

    color: #222;

}


/* =========================================
   FORMULARIO
========================================= */

.perfil-form {

    background: #f3f4f6;

    padding: 30px;

    border-radius: 20px;

    border-top: 4px solid #ef233c;

    box-shadow:
        0 8px 25px rgba(0,0,0,0.06);

}


.form-row {

    display: grid;

    grid-template-columns: 1fr 1fr;

    gap: 20px;

}


.form-group {

    margin-bottom: 20px;

}


.form-group label {

    display: block;

    margin-bottom: 8px;

    color: #333;

    font-weight: 600;

}


.form-group label i {

    color: #ef233c;

    margin-right: 6px;

}


.form-group label small {

    color: #888;

    font-weight: normal;

}


/* =========================================
   INPUTS
========================================= */

.form-group input {

    width: 100%;

    box-sizing: border-box;

    padding: 13px 18px;

    border-radius: 10px;

    border: 1px solid #d1d5db;

    background: #ffffff;

    color: #333;

    font-size: 0.95rem;

    outline: none;

    transition: 0.3s;

}


.form-group input:focus {

    border-color: #ef233c;

    box-shadow:
        0 0 0 3px rgba(239, 35, 60, 0.10);

}


.readonly-input {

    background: #e5e7eb !important;

    color: #777 !important;

    cursor: not-allowed;

}


/* =========================================
   BOTÓN
========================================= */

.btn-actualizar {

    width: 100%;

    background: #ef233c;

    border: none;

    padding: 14px;

    border-radius: 10px;

    color: white;

    font-size: 1rem;

    font-weight: 700;

    cursor: pointer;

    transition: 0.3s;

    margin-top: 5px;

}


.btn-actualizar:hover {

    background: #d90429;

    transform: translateY(-2px);

    box-shadow:
        0 8px 20px rgba(239, 35, 60, 0.25);

}


.btn-actualizar i {

    margin-right: 8px;

}


/* =========================================
   ALERTAS
========================================= */

.alert {

    padding: 14px 18px;

    border-radius: 10px;

    margin-bottom: 20px;

    text-align: center;

    font-weight: 600;

}


.alert i {

    margin-right: 8px;

}


.alert-success {

    background: #dcfce7;

    color: #15803d;

    border-left: 5px solid #22c55e;

}


.alert-error {

    background: #fee2e2;

    color: #b91c1c;

    border-left: 5px solid #ef233c;

}


/* =========================================
   RESPONSIVE
========================================= */

@media (max-width: 768px) {

    .perfil-header {

        flex-direction: column;

        text-align: center;

    }


    .perfil-datos {

        justify-content: center;

        flex-direction: column;

        gap: 8px;

    }


    .form-row {

        grid-template-columns: 1fr;

        gap: 0;

    }


    .perfil-form {

        padding: 20px;

    }

}

</style>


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