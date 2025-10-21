<%@ page contentType="text/html; charset=UTF-8" %>
<%@ page import="java.util.*, modelo.MascotaModelo" %>
<%
    List<MascotaModelo> lista = (List<MascotaModelo>) request.getAttribute("listaMascotas");
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>🐾 Mascotas en Venta</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="bg-light">

<div class="container mt-4">
    <h2 class="text-center mb-4 text-warning">🐶 Mascotas Disponibles para Compra 🐱</h2>

    <table class="table table-bordered table-striped text-center shadow-sm">
        <thead class="table-warning">
            <tr>
                <th>ID</th>
                <th>Nombre</th>
                <th>Especie</th>
                <th>Raza</th>
                <th>Edad</th>
                <th>Sexo</th>
                <th>Precio</th>
                <th>Acción</th>
            </tr>
        </thead>
        <tbody>
            <%
                if (lista != null && !lista.isEmpty()) {
                    for (MascotaModelo m : lista) {
            %>
            <tr>
                <td><%= m.getIdMascota() %></td>
                <td><%= m.getNombre() %></td>
                <td><%= m.getEspecie() %></td>
                <td><%= m.getRaza() %></td>
                <td><%= m.getEdad() %> años</td>
                <td><%= m.getSexo() %></td>
                <td>$<%= String.format("%,.2f", m.getPrecio()) %></td>
                <td>
                    <a href="../../ComprarMascotaServlet?accion=comprar&id=<%= m.getIdMascota() %>" class="btn btn-success btn-sm">
                        🛒 Comprar
                    </a>
                </td>
            </tr>
            <%
                    }
                } else {
            %>
            <tr>
                <td colspan="8" class="text-center text-muted">No hay mascotas disponibles actualmente 🐾</td>
            </tr>
            <%
                }
            %>
        </tbody>
    </table>

    <div class="text-center mt-4">
        <a href="../../index.jsp" class="btn btn-secondary">🏠 Volver al inicio</a>
    </div>
</div>

</body>
</html>
