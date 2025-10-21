<%@ page language="java" contentType="text/html; charset=UTF-8"
         pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="es">
    <head>
        <meta charset="UTF-8">
        <title> Login - MascotaSoft</title>
        <link rel="stylesheet"
              href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css">
        <style>
            body {
                background: #fffaf0;
            }
            .card {
                border-radius: 1rem;
                border: none;
            }
            .card-header {
                background: linear-gradient(135deg, #facc15, #f97316);
                color: white;
                border-top-left-radius: 1rem;
                border-top-right-radius: 1rem;
                text-align: center;
                padding: 1.5rem;
            }
            .btn-primary {
                background: #f59e0b;
                border: none;
            }
            .btn-primary:hover {
                background: #d97706;
            }
        </style>
    </head>
    <body>

        <div class="container d-flex align-items-center justify-content-center vh-100">
            <div class="card shadow" style="max-width: 500px; width: 100%;">
                <div class="card-header">
                    <img src="https://2.bp.blogspot.com/-5V3dRZqLzUs/WK3QFV3fGPI/AAAAAAABVBE/VSOBjzuojkIw150AbHntySRWQbSbrsiPACLcB/s1600/perrito.jpg" alt="Un perrito" 
                         alt="Perrito encerrado en un circulo, inicion de el login" 
                         class=" rounded-circle mb-3" 
                         style="width: 300px; height: 180px; object-fit: cover;">
                    <h1 class="text-white funny-text ">MascotaSoft</h1>
                    <style>
                        .funny-text {
                            font-family: "Comic Sans MS", cursive, sans-serif; /* estilo cómico */
                            font-size: 4rem; /* tamaño grande */
                            font-weight: bold; /* negrita */
                            text-shadow: 7px 5px 4px black; /* sombrita para resaltar */
                        }
                    </style>
                    <h3> Inicia sesión </h3>



                </div>
                <div class="card-body p-4" > <!-- --> 
                    <form action="LogiinServlet" method="post">
                        <div class="mb-3">
                            <label for="usuario" class="form-label">Usuario</label>
                            <input type="text" class="form-control" id="usuario" name="usuario" required>
                        </div>
                        <div class="mb-3">
                            <label for="contrasena" class="form-label">Contraseña</label>
                            <input type="password" class="form-control" id="contrasena" name="contrasena" required>
                        </div>
                        <button type="submit" class="btn btn-primary w-100">Entrar</button>

                    </form>
                    <%
                        String error = (String) request.getAttribute("error");
                        if (error != null) {
                    %>
                    <div class="alert alert-danger mt-3"><%= error%></div>
                    <% }%>
                </div>
            </div>
        </div>

    </body>
</html>
