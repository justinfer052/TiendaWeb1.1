<%-- 
    Document   : registro
    Created on : 12 feb 2026, 12:40:22 p. m.
    Author     : justi
--%>

<%@page import="model.pckg.Producto"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
    <head>
        <meta charset="UTF-8">
        <title>Registro de Productos</title>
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
                            <a class="nav-link" href="ProductosServlet">
                                Inicio
                            </a>
                        </li>
                        <li class="nav-item">
                            <a class="nav-link" href="ProductosServlet">
                                Inventario
                            </a>
                        </li>

                        <li class="nav-item">
                            <a class="nav-link active" href="registro.jsp">
                                Crear producto
                            </a>
                        </li>
                    </ul>
                </div>
            </div>
        </nav>
        <%
            Producto producto = (Producto) request.getAttribute("producto");
        %>
        <div class="container mt-5" style="max-width: 520px;">
            <h2 class="text-center mb-4">
                <%= (producto == null) ? "Crear producto" : "Editar producto"%>
            </h2>
            <div class="card shadow">
                <div class="card-header">
                    <h5 class="mb-0">
                        <%= (producto == null) ? "Formulario de registro" : "Formulario de edición"%>
                    </h5>
                </div>
                <div class="card-body">
                    <form method="POST" action="ProductosServlet">
                        <input type="hidden" name="txtId"
                               value="<%= (producto == null) ? "" : producto.getId()%>"/>
                        <div class="form-floating mb-3">
                            <input type="text"
                                   class="form-control"
                                   name="txtNombre"
                                   id="txtNombre"
                                   placeholder="Masa"
                                   value="<%= (producto == null) ? "" : producto.getNombre()%>"
                                   required>
                            <label for="txtNombre">Nombre</label>
                        </div>
                        <div class="form-floating mb-3">
                            <input type="number"
                                   class="form-control"
                                   name="txtPrecio"
                                   id="txtPrecio"
                                   placeholder="1000"
                                   value="<%= (producto == null) ? "" : producto.getPrecio()%>"
                                   required>
                            <label for="txtPrecio">Precio (₡)</label>
                        </div>
                        <div class="form-floating mb-3">
                            <input type="number"
                                   class="form-control"
                                   name="txtStock"
                                   id="txtStock"
                                   placeholder="50"
                                   value="<%= (producto == null) ? "" : producto.getStock()%>"
                                   required>
                            <label for="txtStock">Stock</label>
                        </div>
                        <button class="btn btn-primary w-100" type="submit">
                            <%= (producto == null) ? "Guardar" : "Actualizar"%>
                        </button>
                        <a class="btn btn-outline-secondary w-100 mt-2" href="ProductosServlet">
                            Volver al inventario
                        </a>
                    </form>
                </div>
            </div>
        </div>
    </body>
</html>
