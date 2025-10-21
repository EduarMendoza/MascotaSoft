<%@ page contentType="text/html; charset=UTF-8" %>
<%@ page import="java.util.*, modelo.MascotaModelo" %>
<%
    List<MascotaModelo> lista = (List<MascotaModelo>) request.getAttribute("listaMascotas");
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Lista de Mascotas</title>
</head>
<body>
    <h2>🐾 Lista de Mascotas</h2>
    <a href="MascotasServlet?accion=nuevo">➕ Nueva Mascota</a>
    <table border="1" cellpadding="5">
        <tr>
            <th>ID</th><th>Cliente</th><th>Empleado</th><th>Nombre</th><th>Especie</th><th>Raza</th><th>Edad</th><th>Sexo</th><th>Precio</th><th>Fecha Ingreso</th><th>Acciones</th>
        </tr>
        <%
            if (lista != null) {
                for (MascotaModelo m : lista) {
        %>
        <tr>
            <td><%= m.getIdMascota() %></td>
            <td><%= m.getIdCliente() %></td>
            <td><%= m.getIdEmpleado() %></td>
            <td><%= m.getNombre() %></td>
            <td><%= m.getEspecie() %></td>
            <td><%= m.getRaza() %></td>
            <td><%= m.getEdad() %></td>
            <td><%= m.getSexo() %></td>
            <td><%= m.getPrecio() %></td>
            <td><%= m.getFecha_ingreso() %></td>
            <td>
                <a href="MascotasServlet?accion=editar&id=<%= m.getIdMascota() %>">✏️ Editar</a> |
                <a href="MascotasServlet?accion=eliminar&id=<%= m.getIdMascota() %>">🗑️ Eliminar</a>
            </td>
        </tr>
        <% } } %>
    </table>
</body>
</html>
