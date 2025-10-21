<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" import="java.util.*, modelo.ProductoModelo" %>

<%
    List<ProductoModelo> productos = (List<ProductoModelo>) request.getAttribute("productos");
%>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <title>Lista de Productos</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="bg-light">
    <div class="container mt-5">
        <h2 class="text-center mb-4 text-primary fw-bold">Gestión de Productos</h2>

        <div class="d-flex justify-content-between mb-3">
            <a href="ProductoServlet?accion=nuevo" class="btn btn-success">➕ Nuevo Producto</a>
            <a href="index.jsp" class="btn btn-secondary">🏠 Volver al inicio</a>
        </div>

        <table class="table table-bordered table-hover shadow-sm bg-white text-center align-middle">
            <thead class="table-dark">
                <tr>
                    <th>ID</th>
                    <th>Nombre</th>
                    <th>Precio</th>
                    <th>Stock</th>
                    <th>ID Categoría</th>
                    <th>ID Proveedor</th>
                    <th>Acciones</th>
                </tr>
            </thead>
            <tbody>
                <%
                    if (productos != null && !productos.isEmpty()) {
                        for (ProductoModelo p : productos) {
                %>
                <tr>
                    <td><%= p.getIdProducto() %></td>
                    <td><%= p.getNombre() %></td>
                    <td>$<%= String.format("%.2f", p.getPrecio()) %></td>
                    <td><%= p.getStock() %></td>
                    <td><%= p.getIdCategoria() %></td>
                    <td><%= p.getIdProveedor() %></td>
                    <td>
                        <a href="ProductoServlet?accion=editar&idProducto=<%= p.getIdProducto() %>" class="btn btn-warning btn-sm">✏️ Editar</a>
                        <a href="ProductoServlet?accion=eliminar&idProducto=<%= p.getIdProducto() %>" class="btn btn-danger btn-sm"
                           onclick="return confirm('¿Seguro que deseas eliminar este producto?');">🗑️ Eliminar</a>
                    </td>
                </tr>
                <%
                        }
                    } else {
                %>
                <tr>
                    <td colspan="7" class="text-muted">No hay productos registrados</td>
                </tr>
                <%
                    }
                %>
            </tbody>
        </table>
    </div>
</body>
</html>
