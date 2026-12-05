<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt"%>
<jsp:include page="includes/header.jsp" />

<main>
    <section class="section-card">
        <div class="glass-card">
            <h2><i class="fas fa-users"></i> Listado de Usuarios</h2>
            
            <div class="table-container" style="overflow-x: auto;">
                <table class="admin-table" style="width: 100%; border-collapse: collapse;">
                    <thead>
                        <tr>
                            <th style="padding: 12px; text-align: left; background: rgba(0,255,255,0.1);">ID</th>
                            <th style="padding: 12px; text-align: left; background: rgba(0,255,255,0.1);">DNI</th>
                            <th style="padding: 12px; text-align: left; background: rgba(0,255,255,0.1);">Nombres</th>
                            <th style="padding: 12px; text-align: left; background: rgba(0,255,255,0.1);">Email</th>
                            <th style="padding: 12px; text-align: left; background: rgba(0,255,255,0.1);">Teléfono</th>
                            <th style="padding: 12px; text-align: left; background: rgba(0,255,255,0.1);">Rol</th>
                            <th style="padding: 12px; text-align: left; background: rgba(0,255,255,0.1);">Estado</th>
                            <th style="padding: 12px; text-align: left; background: rgba(0,255,255,0.1);">Fecha Registro</th>
                        </tr>
                    </thead>
                    <tbody>
                        <c:forEach var="usuario" items="${usuarios}">
                            <tr>
                                <td style="padding: 10px; border-bottom: 1px solid rgba(255,255,255,0.1);">${usuario.id}</td>
                                <td style="padding: 10px; border-bottom: 1px solid rgba(255,255,255,0.1);">${usuario.dni}</td>
                                <td style="padding: 10px; border-bottom: 1px solid rgba(255,255,255,0.1);"><strong>${usuario.nombres} ${usuario.apellidos}</strong></td>
                                <td style="padding: 10px; border-bottom: 1px solid rgba(255,255,255,0.1);">${usuario.email}</td>
                                <td style="padding: 10px; border-bottom: 1px solid rgba(255,255,255,0.1);">${usuario.telefono}</td>
                                <td style="padding: 10px; border-bottom: 1px solid rgba(255,255,255,0.1);">
                                    <span class="badge-rol ${usuario.rol}">${usuario.rol}</span>
                                </td>
                                <td style="padding: 10px; border-bottom: 1px solid rgba(255,255,255,0.1);">
                                    <span class="badge-estado ${usuario.activo ? 'activo' : 'inactivo'}">
                                        ${usuario.activo ? 'Activo' : 'Inactivo'}
                                    </span>
                                </td>
                                <td style="padding: 10px; border-bottom: 1px solid rgba(255,255,255,0.1);">
                                    ${usuario.fechaRegistro.dayOfMonth}/${usuario.fechaRegistro.monthValue}/${usuario.fechaRegistro.year} ${usuario.fechaRegistro.hour}:${usuario.fechaRegistro.minute}
                                </td>
                            </tr>
                        </c:forEach>
                        <c:if test="${empty usuarios}">
                            <tr>
                                <td colspan="8" style="padding: 20px; text-align: center;">No hay usuarios registrados</td>
                            </tr>
                        </c:if>
                    </tbody>
                </table>
            </div>
            
            <div style="margin-top: 2rem; text-align: center; display: flex; gap: 1rem; justify-content: center;">
                <a href="${pageContext.request.contextPath}/admin/insertar-usuario" class="btn-primary">
                    <i class="fas fa-plus"></i> Insertar Nuevo Usuario
                </a>
                <a href="${pageContext.request.contextPath}/admin/listar-canchas" class="btn-secondary">
                    <i class="fas fa-table-tennis"></i> Ver Canchas
                </a>
            </div>
        </div>
    </section>
</main>

<link rel="stylesheet" href="${pageContext.request.contextPath}/css/vistas/listar-usuarios-1.css">

<jsp:include page="includes/footer.jsp" />
