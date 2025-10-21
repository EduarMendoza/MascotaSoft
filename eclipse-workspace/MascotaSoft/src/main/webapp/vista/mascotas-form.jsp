<%@ page contentType="text/html; charset=UTF-8" %>
<%@ page import="modelo.MascotaModelo" %>
<%
    MascotaModelo m = (MascotaModelo) request.getAttribute("mascota");
    boolean edit = (m != null);
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title><%= edit ? "Editar Mascota" : "Nueva Mascota" %></title>
</head>
<body>
    <h2><%= edit ? "✏️ Editar Mascota" : "➕ Registrar Mascota" %></h2>
    <form action="MascotasServlet" method="post">
        <input type="hidden" name="idMascota" value="<%= edit ? m.getIdMascota() : "" %>">
        Cliente: <input type="number" name="idCliente" value="<%= edit ? m.getIdCliente() : "" %>"><br>
        Empleado: <input type="number" name="idEmpleado" value="<%= edit ? m.getIdEmpleado() : "" %>"><br>
        Nombre: <input type="text" name="nombre" value="<%= edit ? m.getNombre() : "" %>"><br>
        Especie: <input type="text" name="especie" value="<%= edit ? m.getEspecie() : "" %>"><br>
        Raza: <input type="text" name="raza" value="<%= edit ? m.getRaza() : "" %>"><br>
        Edad: <input type="number" name="edad" value="<%= edit ? m.getEdad() : "" %>"><br>
        Sexo: <input type="text" name="sexo" value="<%= edit ? m.getSexo() : "" %>"><br>
        Precio: <input type="number" step="0.01" name="precio" value="<%= edit ? m.getPrecio() : "" %>"><br>
        Fecha Ingreso: <input type="text" name="fecha_ingreso" value="<%= edit ? m.getFecha_ingreso() : "" %>"><br><br>
        <button type="submit">💾 Guardar</button>
    </form>
    <a href="MascotasServlet?accion=listar">⬅️ Volver</a>
</body>
</html>
