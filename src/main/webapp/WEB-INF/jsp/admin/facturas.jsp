<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<!DOCTYPE html>
<html lang="es">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>CanchaGO - Facturas</title>

    <!-- Google Fonts -->
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700;800&display=swap"
          rel="stylesheet">

    <!-- Font Awesome -->
    <link rel="stylesheet"
          href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0-beta3/css/all.min.css">

    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/vistas/admin-facturas-1.css">

    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/canchago-ui.css">
</head>

<body class="admin-body cg-admin">

<div class="admin-container">

    <!-- =========================
         SIDEBAR
    ========================== -->

    <jsp:include page="../includes/admin-nav.jsp" />


    <!-- =========================
         CONTENIDO
    ========================== -->

    <main class="admin-main">

        <div class="page-header">

            <div class="page-title">

                <i class="fas fa-file-invoice-dollar icon"></i>

                <div>
                    <h1>Facturas Emitidas</h1>
                    <p>Consulta y gestiona las facturas registradas</p>
                </div>

            </div>

        </div>


        <!-- TARJETA -->

        <div class="content-card">

            <div class="table-title">

                <i class="fas fa-list"></i>

                <span>Listado de Facturas</span>

            </div>


            <div class="table-responsive">

                <table>

                    <thead>

                    <tr>

                        <th>Número</th>
                        <th>Cliente</th>
                        <th>Fecha</th>
                        <th>Total</th>
                        <th>Estado</th>

                    </tr>

                    </thead>


                    <tbody>

                    <c:forEach var="f" items="${facturas}">

                        <tr>

                            <td class="numero-factura">
                                ${f.numero}
                            </td>

                            <td class="cliente">
                                ${f.cliente}
                            </td>

                            <td>
                                <i class="far fa-calendar-alt"
                                   style="color:#ff1e3c; margin-right:6px;">
                                </i>

                                ${f.fecha}
                            </td>

                            <td class="total">
                                S/ ${f.total}
                            </td>

                            <td>

                                <span class="badge
                                    <c:choose>
                                        <c:when test="${f.estado == 'PAGADA'}">
                                            badge-pagada
                                        </c:when>

                                        <c:when test="${f.estado == 'EMITIDA'}">
                                            badge-emitida
                                        </c:when>

                                        <c:when test="${f.estado == 'PENDIENTE'}">
                                            badge-pendiente
                                        </c:when>

                                        <c:when test="${f.estado == 'ANULADA'}">
                                            badge-anulada
                                        </c:when>

                                        <c:otherwise>
                                            badge-default
                                        </c:otherwise>
                                    </c:choose>
                                ">
                                    ${f.estado}
                                </span>

                            </td>

                        </tr>

                    </c:forEach>


                    <!-- CUANDO NO HAY FACTURAS -->

                    <c:if test="${empty facturas}">

                        <tr>

                            <td colspan="5">

                                <div class="empty-state">

                                    <i class="fas fa-file-invoice"></i>

                                    <h3>No hay facturas registradas</h3>

                                    <p>
                                        Las facturas emitidas aparecerán aquí.
                                    </p>

                                </div>

                            </td>

                        </tr>

                    </c:if>

                    </tbody>

                </table>

            </div>

        </div>

        <jsp:include page="../includes/footer-content.jsp" />
</main>

</div>

</body>
</html>
