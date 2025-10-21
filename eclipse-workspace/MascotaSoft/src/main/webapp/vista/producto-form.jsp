<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" import="modelo.ProductoModelo" %>
<%
    ProductoModelo producto = (ProductoModelo) request.getAttribute("producto");
    boolean editar = (producto != null);
%>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <title><%= editar ? "Editar Producto" : "Nuevo Producto" %></title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="bg-light">
    <div class="container mt-5 col-md-6">
        <div class="card shadow-lg border-0">
            <div class="card-header bg-primary text-white text-center">
                <h4><%= editar ? "Editar Producto" : "Agregar Nuevo Producto" %></h4>
            </div>
            <div class="card-body">
                <form action="ProductoServlet" method="post">
                    <% if (editar) { %>
                        <input type="hidden" name="idProducto" value="<%= producto.getIdProducto() %>">
                        <input type="hidden" name="accion" value="editar">
                    <% } else { %>
                        <input type="hidden" name="accion" value="insertar">
                    <% } %>

                    <div class="mb-3">
                        <label class="form-label fw-bold">Nombre</label>
                        <input type="text" name="nombre" class="form-control" required
                               value="<%= editar ? producto.getNombre() : "" %>">
                    </div>

                    <div class="mb-3">
                        <label class="form-label fw-bold">Precio</label>
                        <input type="number" step="0.01" name="precio" class="form-control" required
                               value="<%= editar ? producto.getPrecio() : "" %>">
                    </div>

                    <div class="mb-3">
                        <label class="form-label fw-bold">Stock</label>
                        <input type="number" name="stock" class="form-control" required
                               value="<%= editar ? producto.getStock() : "" %>">
                    </div>

                    <div class="mb-3">
                        <label class="form-label fw-bold">ID Categoría</label>
                        <input type="number" name="idCategoria" class="form-control" required
                               value="<%= editar ? producto.getIdCategoria() : "" %>">
                    </div>

                    <div class="mb-3">
                        <label class="form-label fw-bold">ID Proveedor</label>
                        <input type="number" name="idProveedor" class="form-control" required
                               value="<%= editar ? producto.getIdProveedor() : "" %>">
                    </div>

                    <div class="d-flex justify-content-between">
                        <button type="submit" class="btn btn-success px-4">
                            <%= editar ? "Actualizar" : "Guardar" %>
                        </button>
                        <a href="ProductoServlet?accion=listar" class="btn btn-secondary px-4">Cancelar</a>
                    </div>
                </form>
            </div>
        </div>
    </div>
</body>
</html>
