<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" import="modelo.ClienteModelo"%>
<%
  ClienteModelo c = (ClienteModelo) request.getAttribute("cliente");
  boolean edit = (c != null);
%>
<!DOCTYPE html>
<html>
<head>
  <meta charset="UTF-8">
  <title><%= edit ? "Editar Cliente" : "Nuevo Cliente" %></title>
</head>
<body>
  <h2><%= edit ? "Editar Cliente" : "Nuevo Cliente" %></h2>
  <form action="ClienteServlets" method="post">
    <input type="hidden" name="accion" value="<%= edit ? "editar" : "nuevo" %>"/>

    <label>Documento:</label><br>
    <input type="text" name="documento" value="<%= edit ? c.getDocumento() : "" %>" <%= edit ? "readonly" : "" %> required/><br><br>

    <label>Nombre:</label><br>
    <input type="text" name="nombre" value="<%= edit ? c.getNombre() : "" %>" required/><br><br>

    <label>Teléfono:</label><br>
    <input type="text" name="telefono" value="<%= edit ? c.getTelefono() : "" %>"/><br><br>

    <label>Correo:</label><br>
    <input type="text" name="correo" value="<%= edit ? c.getCorreo() : "" %>"/><br><br>

    <button type="submit"><%= edit ? "Actualizar" : "Guardar" %></button>
  </form>

  <br><a href="ClienteServlets?accion=listar">Volver al listado</a>
</body>
</html>
