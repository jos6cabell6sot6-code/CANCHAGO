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

<link rel="stylesheet" href="${pageContext.request.contextPath}/css/vistas/insertar-usuario-1.css">

<jsp:include page="includes/footer.jsp" />
