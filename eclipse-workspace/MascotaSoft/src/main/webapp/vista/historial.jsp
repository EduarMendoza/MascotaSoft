<%@page import="java.util.List"%>
<%@page import="modelo.Historial"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>Trazabilidad del sistema</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css">
</head>
<body class="bg-light">
<div class="container mt-4">
    <h3>🧭 Historial de acciones del sistema</h3>
    <hr>

    <table class="table table-bordered table-hover">
        <thead class="table-dark">
            <tr>
                <th>ID</th>
                <th>Acción</th>
                <th>Descripción</th>
                <th>ID Usuario</th>
                <th>Fecha</th>
            </tr>
        </thead>
        <tbody>
            <%
                List<Historial> lista = (List<Historial>) request.getAttribute("listaHistorial");
                if (lista != null && !lista.isEmpty()) {
                    for (Historial h : lista) {
            %>
            <tr>
                <td><%= h.getId_historial() %></td>
                <td><%= h.getAccion() %></td>
                <td><%= h.getDescripcion() %></td>
                <td><%= h.getIdusuario() %></td>
                <td><%= h.getCreateat() %></td>
            </tr>
            <%
                    }
                } else {
            %>
            <tr><td colspan="5" class="text-center text-muted">No hay registros</td></tr>
            <% } %>
        </tbody>
    </table>
</div>
</body>
</html>
