<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" import="java.util.*, modelo.ClienteModelo" %>
<%
    List<ClienteModelo> lista = (List<ClienteModelo>) request.getAttribute("clientes");
%>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Clientes - Tienda de Mascotas</title>

    <!-- Bootstrap CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">

    <style>
        body {
            background-color: #fffaf0; /* Fondo cálido */
            font-family: 'Segoe UI', sans-serif;
        }

        .navbar {
            background: linear-gradient(90deg, #facc15, #f97316);
        }

        .navbar-brand {
            color: white !important;
            font-weight: bold;
            font-size: 1.4rem;
        }

        .container {
            margin-top: 40px;
        }

        .table {
            background-color: white;
            border-radius: 12px;
            overflow: hidden;
            box-shadow: 0 4px 10px rgba(0,0,0,0.1);
        }

        th {
            background-color: #facc15;
        }

        .btn-nuevo {
            background-color: #16a34a;
            color: white;
        }

        .btn-nuevo:hover {
            background-color: #15803d;
        }

        .btn-editar {
            background-color: #f97316;
            color: white;
        }

        .btn-editar:hover {
            background-color: #ea580c;
        }

        .btn-eliminar {
            background-color: #dc2626;
            color: white;
        }

        .btn-eliminar:hover {
            background-color: #b91c1c;
        }

        .pajarito {
            width: 80px;
            height: 80px;
            margin-right: 10px;
            background-color: white;
            border-radius: 50%;
            padding: 5px;
            box-shadow: 0 0 10px rgba(0,0,0,0.2);
        }

        footer {
            text-align: center;
            margin-top: 40px;
            padding: 10px;
            background-color: #facc15;
            color: #000;
            font-weight: bold;
        }
    </style>
</head>
<body>

    <!-- Navbar -->
    <nav class="navbar navbar-expand-lg shadow-sm">
        <div class="container">
            <a class="navbar-brand d-flex align-items-center" href="#">
                <img src="https://cdn-icons-png.flaticon.com/512/616/616408.png" alt="Pajarito mascota" class="pajarito">
                Tienda de Mascotas 🐦 - Clientes
            </a>
        </div>
    </nav>

    <div class="container">
        <div class="d-flex justify-content-between align-items-center mb-3">
            <h2 class="fw-bold text-dark">Listado de Clientes</h2>
            <a href="ClienteServlets?accion=nuevo" class="btn btn-nuevo">➕ Nuevo Cliente</a>
        </div>

        <div class="table-responsive">
            <table class="table table-bordered align-middle">
                <thead class="text-center">
                    <tr>
                        <th>Documento</th>
                        <th>Nombre</th>
                        <th>Teléfono</th>
                        <th>Correo</th>
                        <th>Acciones</th>
                    </tr>
                </thead>
                <tbody>
                    <%
                        if (lista != null && !lista.isEmpty()) {
                            for (ClienteModelo c : lista) {
                    %>
                    <tr>
                        <td><%= c.getDocumento() %></td>
                        <td><%= c.getNombre() %></td>
                        <td><%= c.getTelefono() %></td>
                        <td><%= c.getCorreo() %></td>
                        <td class="text-center">
                            <a href="ClienteServlets?accion=editar&documento=<%= c.getDocumento() %>" class="btn btn-sm btn-editar">✏️ Editar</a>
                            <a href="ClienteServlets?accion=eliminar&documento=<%= c.getDocumento() %>" 
                               class="btn btn-sm btn-eliminar"
                               onclick="return confirm('¿Seguro que deseas eliminar este cliente?');">🗑️ Eliminar</a>
                        </td>
                    </tr>
                    <%
                            }
                        } else {
                    %>
                    <tr>
                        <td colspan="5" class="text-center text-muted">No hay clientes registrados aún 🐾</td>
                    </tr>
                    <% } %>
                </tbody>
            </table>
        </div>

        <div class="mt-4">
            <a href="index.jsp" class="btn btn-secondary">⬅️ Volver al Inicio</a>
        </div>
    </div>

    <footer>
        © 2025 Tienda de Mascotas - Sistema de Clientes 🐾
    </footer>

    <!-- Bootstrap JS -->
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>

</body>
</html>
