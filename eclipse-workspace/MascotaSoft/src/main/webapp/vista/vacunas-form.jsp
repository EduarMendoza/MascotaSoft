<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="modelo.VacunaModelo" %>
<%
    VacunaModelo vacuna = (VacunaModelo) request.getAttribute("vacuna");
    boolean edit = (vacuna != null);
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title><%= edit ? "Editar Vacuna" : "Nueva Vacuna" %></title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="bg-warning bg-gradient">
<div class="container mt-5 p-4 bg-light rounded shadow-lg">
    <h2 class="text-center text-warning mb-4"><%= edit ? "Editar Vacuna" : "Registrar Nueva Vacuna" %></h2>

    <form action="VacunasServlets" method="post">
        <input type="hidden" name="idVacuna" value="<%= edit ? vacuna.getIdVacuna() : "" %>">

        <div class="row g-3">
            <div class="col-md-6">
                <label class="form-label fw-bold">ID Mascota</label>
                <input type="number" class="form-control" name="idMascota" required
                       value="<%= edit ? vacuna.getIdMascota() : "" %>">
            </div>

            <div class="col-md-6">
                <label class="form-label fw-bold">Nombre de Vacuna</label>
                <input type="text" class="form-control" name="nombre_vacuna" required
                       value="<%= edit ? vacuna.getNombreVacuna() : "" %>">
            </div>

            <div class="col-md-6">
                <label class="form-label fw-bold">Tipo</label>
                <input type="text" class="form-control" name="tipo"
                       value="<%= edit ? vacuna.getTipo() : "" %>">
            </div>

            <div class="col-md-6">
                <label class="form-label fw-bold">Fecha de Aplicación</label>
                <input type="date" class="form-control" name="fecha_aplicacion" required
                       value="<%= edit ? vacuna.getFechaAplicacion() : "" %>">
            </div>

            <div class="col-md-6">
                <label class="form-label fw-bold">Próxima Dosis</label>
                <input type="date" class="form-control" name="proxima_dosis" required
                       value="<%= edit ? vacuna.getProximaDosis() : "" %>">
            </div>

            <div class="col-12">
                <label class="form-label fw-bold">Observaciones</label>
                <textarea class="form-control" name="observaciones" rows="3"><%= edit ? vacuna.getObservaciones() : "" %></textarea>
            </div>
        </div>

        <div class="text-center mt-4">
            <button class="btn btn-warning text-white fw-bold px-4">Guardar</button>
            <a href="VacunasServlets?accion=listar" class="btn btn-secondary px-4">Cancelar</a>
        </div>
    </form>
</div>
</body>
</html>
