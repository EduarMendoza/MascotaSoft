<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="modelo.MascotaModelo" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Confirmar Compra</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="bg-light">
<div class="container mt-5 text-center">
    <%
        MascotaModelo mascota = (MascotaModelo) request.getAttribute("mascota");
        if (mascota == null) {
    %>
        <div class="alert alert-danger">❌ No se encontró información de la mascota.</div>
        <a href="../ComprarMascotaServlet?accion=listar" class="btn btn-secondary">Volver</a>
    <%
        } else {
    %>

    <h3 class="mb-4">¿Deseas confirmar tu compra de <%= mascota.getNombre() %>? 🐾</h3>

    <div class="card w-50 mx-auto shadow-sm p-3">
        <h5 class="mb-3">Detalles de la Mascota</h5>
        <ul class="list-group mb-3">
            <li class="list-group-item"><strong>Especie:</strong> <%= mascota.getEspecie() %></li>
            <li class="list-group-item"><strong>Raza:</strong> <%= mascota.getRaza() %></li>
            <li class="list-group-item"><strong>Edad:</strong> <%= mascota.getEdad() %> años</li>
            <li class="list-group-item"><strong>Sexo:</strong> <%= mascota.getSexo() %></li>
            <li class="list-group-item"><strong>Precio:</strong> $<%= mascota.getPrecio() %></li>
        </ul>

        <form action="../ComprarMascotaServlet" method="post">
            <input type="hidden" name="idMascota" value="<%= mascota.getIdMascota() %>">

            <div class="mb-3">
                <label for="comprador" class="form-label">👤 Tu nombre completo:</label>
                <input type="text" class="form-control" name="comprador" id="comprador" required>
            </div>

            <div class="mb-3">
                <label for="correo" class="form-label">📧 Correo electrónico:</label>
                <input type="email" class="form-control" name="correo" id="correo" required>
            </div>

            <button type="submit" class="btn btn-success fw-bold">✅ Confirmar Compra</button>
            <a href="../ComprarMascotaServlet?accion=listar" class="btn btn-secondary">Cancelar</a>
        </form>
    </div>

    <% } %>
</div>
</body>
</html>
