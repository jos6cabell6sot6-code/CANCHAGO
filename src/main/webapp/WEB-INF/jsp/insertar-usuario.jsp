<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<jsp:include page="includes/header.jsp" />

<main>
    <section class="section-card">
        <div class="glass-card">
            <h2><i class="fas fa-user-plus"></i> Insertar Nuevo Usuario</h2>
            
            <c:if test="${not empty mensaje}">
                <div class="alert alert-success">${mensaje}</div>
            </c:if>
            <c:if test="${not empty error}">
                <div class="alert alert-error">${error}</div>
            </c:if>
            
            <form action="${pageContext.request.contextPath}/admin/insertar-usuario" method="post" class="admin-form">
                <div class="form-row">
                    <div class="form-group">
                        <label><i class="fas fa-qrcode"></i> DNI:</label>
                        <input type="text" name="dni" maxlength="8" required placeholder="8 dígitos">
                    </div>
                    <div class="form-group">
                        <label><i class="fas fa-envelope"></i> Email:</label>
                        <input type="email" name="email" required placeholder="correo@ejemplo.com">
                    </div>
                </div>
                
                <div class="form-row">
                    <div class="form-group">
                        <label><i class="fas fa-user"></i> Nombres:</label>
                        <input type="text" name="nombres" required>
                    </div>
                    <div class="form-group">
                        <label><i class="fas fa-user-tag"></i> Apellidos:</label>
                        <input type="text" name="apellidos" required>
                    </div>
                </div>
                
                <div class="form-row">
                    <div class="form-group">
                        <label><i class="fas fa-phone"></i> Teléfono:</label>
                        <input type="text" name="telefono" maxlength="9" placeholder="9 dígitos">
                    </div>
                    <div class="form-group">
                        <label><i class="fas fa-lock"></i> Contraseña:</label>
                        <input type="password" name="password" required>
                    </div>
                </div>
                
                <div class="form-group">
                    <label><i class="fas fa-user-tag"></i> Rol:</label>
                    <select name="rol">
                        <option value="CLIENTE">Cliente</option>
                        <option value="ADMIN">Administrador</option>
                    </select>
                </div>
                
                <div class="form-actions">
                    <button type="submit" class="btn-primary"><i class="fas fa-save"></i> Guardar Usuario</button>
                    <a href="${pageContext.request.contextPath}/admin/listar-usuarios" class="btn-secondary">Ver Usuarios</a>
                </div>
            </form>
        </div>
    </section>
</main>

<style>
.form-row {
    display: grid;
    grid-template-columns: 1fr 1fr;
    gap: 1rem;
}
.form-group {
    margin-bottom: 1rem;
}
.form-group label {
    display: block;
    margin-bottom: 0.3rem;
    color: #ccc;
}
.form-group input, .form-group select {
    width: 100%;
    padding: 10px 15px;
    border-radius: 30px;
    border: 1px solid rgba(0,255,255,0.2);
    background: rgba(255,255,255,0.1);
    color: white;
}
.alert {
    padding: 12px;
    border-radius: 30px;
    margin-bottom: 1rem;
    text-align: center;
}
.alert-success {
    background: rgba(40,167,69,0.2);
    border: 1px solid #28a745;
    color: #28a745;
}
.alert-error {
    background: rgba(220,53,69,0.2);
    border: 1px solid #dc3545;
    color: #dc3545;
}
.form-actions {
    display: flex;
    gap: 1rem;
    margin-top: 1rem;
}
.btn-primary {
    background: linear-gradient(135deg, #0ff, #0a7);
    border: none;
    padding: 12px 25px;
    border-radius: 40px;
    color: #000;
    font-weight: 600;
    cursor: pointer;
    text-decoration: none;
}
.btn-secondary {
    background: rgba(255,255,255,0.1);
    border: 1px solid rgba(0,255,255,0.3);
    padding: 12px 25px;
    border-radius: 40px;
    color: #fff;
    text-decoration: none;
}
@media (max-width: 600px) {
    .form-row {
        grid-template-columns: 1fr;
    }
    .form-actions {
        flex-direction: column;
    }
}
</style>

<jsp:include page="includes/footer.jsp" />