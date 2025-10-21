<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.util.*, modelo.VacunaModelo" %>
<%
    List<VacunaModelo> vacunas = (List<VacunaModelo>) request.getAttribute("vacunas");
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Lista de Vacunas</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="bg-warning bg-gradient">
<div class="container mt-5 p-4 bg-light rounded shadow-lg">
    <h2 class="text-center text-warning mb-4 fw-bold">Registro de Vacunas</h2>

    <div class="text-end mb-3">
        <a href="VacunasServlets?accion=nuevo" class="btn btn-warning text-white fw-bold">+ Nueva Vacuna</a>
    </div>

    <table class="table table-bordered table-hover align-middle text-center">
        <thead class="table-warning text-dark">
            <tr>
                <th>ID</th>
                <th>ID Mascota</th>
                <th>Nombre</th>
                <th>Tipo</th>
                <th>Aplicación</th>
                <th>Próxima Dosis</th>
                <th>Observaciones</th>
                <th>Acciones</th>
            </tr>
        </thead>
        <tbody>
        <% if (vacunas != null && !vacunas.isEmpty()) { 
            for (VacunaModelo v : vacunas) { %>
            <tr>
                <td><%= v.getIdVacuna() %></td>
                <td><%= v.getIdMascota() %></td>
                <td><%= v.getNombreVacuna() %></td>
                <td><%= v.getTipo() %></td>
                <td><%= v.getFechaAplicacion() %></td>
                <td><%= v.getProximaDosis() %></td>
                <td><%= v.getObservaciones() %></td>
                <td>
                    <a href="VacunasServlets?accion=editar&idVacuna=<%= v.getIdVacuna() %>" class="btn btn-sm btn-outline-warning">Editar</a>
                    <a href="VacunasServlets?accion=eliminar&idVacuna=<%= v.getIdVacuna() %>" class="btn btn-sm btn-outline-danger" onclick="return confirm('¿Eliminar esta vacuna?')">Eliminar</a>
                </td>
            </tr>
        <% } } else { %>
            <tr><td colspan="8" class="text-center text-muted">No hay vacunas registradas</td></tr>
        <% } %>
        </tbody>
    </table>
</div>
</body>
</html>
