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

<style>
.admin-table {
    width: 100%;
    border-collapse: collapse;
}
.admin-table th {
    background: rgba(0, 255, 255, 0.1);
    color: #0ff;
}
.badge-rol {
    display: inline-block;
    padding: 4px 12px;
    border-radius: 20px;
    font-size: 0.7rem;
    font-weight: 600;
}
.badge-rol.ADMIN {
    background: rgba(255,193,7,0.2);
    color: #ffc107;
}
.badge-rol.CLIENTE {
    background: rgba(0,255,255,0.2);
    color: #0ff;
}
.badge-estado {
    display: inline-block;
    padding: 4px 12px;
    border-radius: 20px;
    font-size: 0.7rem;
    font-weight: 600;
}
.badge-estado.activo {
    background: rgba(40,167,69,0.2);
    color: #28a745;
}
.badge-estado.inactivo {
    background: rgba(220,53,69,0.2);
    color: #dc3545;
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
    display: inline-block;
}
.btn-secondary {
    background: rgba(255,255,255,0.1);
    border: 1px solid rgba(0,255,255,0.3);
    padding: 12px 25px;
    border-radius: 40px;
    color: #fff;
    text-decoration: none;
    display: inline-block;
}
@media (max-width: 768px) {
    .admin-table th, .admin-table td {
        font-size: 0.8rem;
        padding: 8px;
    }
}
</style>

<jsp:include page="includes/footer.jsp" />