<%-- 
    Document   : lista
    Created on : 12 feb 2026, 12:40:36 p. m.
    Author     : justi
--%>

<%@page import="java.util.List"%>
<%@page import="model.pckg.Producto"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
    <head>
        <meta charset="UTF-8">
        <title>Inventario de Productos</title>
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/css/bootstrap.min.css" rel="stylesheet">
        <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/js/bootstrap.bundle.min.js"></script>
    </head>
    <body>
        <nav class="navbar navbar-expand-lg navbar-dark bg-dark shadow">
            <div class="container-fluid">
                <a class="navbar-brand fw-bold" href="ProductosServlet">
                    🛒 Pulpería Virtual El Pueblo
                </a>
                <button class="navbar-toggler"
                        type="button"
                        data-bs-toggle="collapse"
                        data-bs-target="#navbarSupportedContent">
                    <span class="navbar-toggler-icon"></span>
                </button>
                <div class="collapse navbar-collapse" id="navbarSupportedContent">
                    <ul class="navbar-nav me-auto">
                        <li class="nav-item">
                            <a class="nav-link active" href="ProductosServlet">
                                Inicio
                            </a>
                        </li>
                        <li class="nav-item">
                            <a class="nav-link" href="ProductosServlet">
                                Inventario
                            </a>
                        </li>
                        <li class="nav-item">
                            <a class="nav-link" href="registro.jsp">
                                Crear producto
                            </a>
                        </li>
                    </ul>
                </div>
            </div>
        </nav>
        <div class="container text-center mt-5">
            <h2 class="mb-4">Inventario de Productos</h2>
            <div class="row">
                <%
                    List<Producto> productoList
                            = (List<Producto>) request.getAttribute("productoList");
                %>
                <% for (Producto producto : productoList) {%>
                <div class="col-md-3">
                    <div class="card shadow mb-4">
                        <img src="https://i.pinimg.com/564x/51/d7/1c/51d71c70afc16bdfcd6954a77dcff65b.jpg"
                             class="card-img-top">
                        <div class="card-body">
                            <h5 class="card-title">
                                <%=producto.getNombre()%>
                            </h5>
                            <p class="card-text">
                                Precio: ₡<%=producto.getPrecio()%><br>
                                Stock: <%=producto.getStock()%>
                            </p>
                            <a href="ProductosServlet?action=Edit&id=<%=producto.getId()%>"
                               class="btn btn-primary btn-sm">
                                Editar
                            </a>
                            <button class="btn btn-danger btn-sm"
                                    data-bs-toggle="modal"
                                    data-bs-target="#deleteModal"
                                    onclick="setDeleteId(<%=producto.getId()%>)">
                                Eliminar
                            </button>
                        </div>
                    </div>
                </div>
                <% }%>
            </div>
        </div>
        <div class="modal fade"
             id="deleteModal"
             tabindex="-1">
            <div class="modal-dialog">
                <div class="modal-content">
                    <div class="modal-header bg-danger text-white">
                        <h5 class="modal-title">
                            Confirmar eliminación
                        </h5>
                        <button type="button"
                                class="btn-close btn-close-white"
                                data-bs-dismiss="modal">
                        </button>
                    </div>
                    <div class="modal-body">
                        ¿Está seguro que desea eliminar este producto?
                    </div>
                    <div class="modal-footer">
                        <button class="btn btn-secondary"
                                data-bs-dismiss="modal">
                            Cancelar
                        </button>
                        <a id="confirmDeleteBtn"
                           class="btn btn-danger">
                            Sí, eliminar
                        </a>
                    </div>
                </div>
            </div>
        </div>
        <script>
            function setDeleteId(id)
            {
                document.getElementById("confirmDeleteBtn").href =
                        "ProductosServlet?action=Delete&id=" + id;
            }
        </script>
    </body>
</html>