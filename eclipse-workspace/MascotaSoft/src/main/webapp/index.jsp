<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1" />
    <title>🐱 TIENDA DE MASCOTAS 🐶</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <style>
        body {
            background: #fffaf0;
        }
        .navbar {
            background: linear-gradient(90deg, #facc15, #f97316);
        }
        .navbar .navbar-brand {
            color: #fff !important;
            font-weight: 800;
            letter-spacing: 0.5px;
        }
        .navbar a {
            color: #000 !important;
            font-weight: 600;
        }
        .hero {
            background: linear-gradient(135deg, #facc15, #f97316);
            color: white;
            border-radius: 1rem;
        }
        .gallery img {
            object-fit: cover;
            height: 220px;
            width: 100%;
            border-radius: 0.75rem;
        }
        .table thead th {
            background: #fff7e6;
        }
        .card {
            border: none;
            border-radius: 1rem;
        }
        .btn-primary {
            background: #f59e0b;
            border: none;
        }
        .btn-primary:hover {
            background: #d97706;
        }
        footer {
            border-top: 1px solid #ffe4b5;
        }
        /* 📨 Formulario de contacto */
        .contacto {
            background: linear-gradient(135deg, #fef3c7, #fde68a);
            border-radius: 1rem;
            box-shadow: 0 4px 10px rgba(0,0,0,0.1);
        }
        .contacto input, 
        .contacto textarea {
            border-radius: 0.5rem;
            border: 1px solid #fcd34d;
            padding: 0.75rem;
        }
        .contacto button {
            background: #f59e0b;
            border: none;
            border-radius: 0.5rem;
            font-weight: bold;
        }
        .contacto button:hover {
            background: #d97706;
        }
    </style>
</head>
<body>
    <!-- Navbar -->
    <nav class="navbar navbar-expand-lg shadow-sm">
        <div class="container">
            <a class="navbar-brand" href="#">🐾 MASCOTASOFT 🐾</a>
            <div class="ms-auto d-flex gap-3">
                <a href="../login.jsp" class="btn btn-light btn-sm px-3">Iniciar sesión</a>
            </div>
        </div>
    </nav>

    <main class="container py-5">
        <!-- Hero -->
        <section class="hero p-4 p-md-5 shadow-sm mb-5">
            <div class="row align-items-center g-4">
                <div class="col-md-7">
                    <h1 class="display-5 fw-bold mb-3">TUS MASCOTICAS PODRÁN TENER AQUÍ TODO LO QUE LAS HACE FELICES</h1>
                    <p class="lead mb-4">ASESORÍA PARA TI EN TODO MOMENTO PARA QUE TUS MASCOTAS TENGAN UNA GRAN EXPERIENCIA 🐾</p>
                    <a href="#servicios" class="btn btn-light btn-lg shadow-sm">VER EMPLEADOS</a>
                </div>
                <div class="col-md-5">
                    <div class="gallery">
                        <img src="https://upload.wikimedia.org/wikipedia/commons/3/3a/Cat03.jpg" alt="Gato doméstico" loading="lazy">
                    </div>
                </div>
            </div>
        </section>

        <!-- Tabla de empleados -->
        <section id="servicios" class="mb-5">
            <div class="card shadow-sm">
                <div class="card-body p-4">
                    <h2 class="h4 mb-4">NUESTROS EMPLEADOS</h2>
                    <div class="table-responsive">
                        <table class="table align-middle table-hover">
                            <thead class="table-light">
                                <tr>
                                    <th>NOMBRE</th>
                                    <th>DESCRIPCIÓN</th>
                                    <th>ID LABORAL</th>
                                </tr>
                            </thead>
                            <tbody>
                                <tr>
                                    <td>EDUAR MENDOZA</td>
                                    <td>Se caracteriza por ser uno de los más amables.</td>
                                    <td>2995196</td>
                                </tr>
                                <tr>
                                    <td>FERNANDO CANEDO</td>
                                    <td>El empleado más empático de todos.</td>
                                    <td>2995197</td>
                                </tr>
                            </tbody>
                        </table>
                    </div>
                    <div class="d-flex justify-content-end">
                        <form action="../login.jsp" method="get" class="m-0">
                            <button type="submit" class="btn btn-primary btn-lg shadow-sm">Iniciar sesión</button>
                        </form>
                    </div>
                </div>
            </div>
        </section>

        <!-- Información de contacto rápida -->
        <section class="row g-4 mb-5">
            <div class="col-md-6">
                <div class="card h-100 shadow-sm p-3">
                    <h3 class="h5 mb-2">📍 Ubicación</h3>
                    <p class="mb-0">Calle 1b #18-57 Nacho Vives, Santa Marta, Colombia</p>
                </div>
            </div>
            <div class="col-md-6">
                <div class="card h-100 shadow-sm p-3">
                    <h3 class="h5 mb-2">🚨 Emergencias</h3>
                    <p class="mb-0">Línea directa: +57 3104592726</p>
                </div>
            </div>
        </section>

        <!-- 📨 Formulario de contacto -->
        <section class="contacto p-4 p-md-5 mb-5">
            <% if (request.getAttribute("mensajeExito") != null) { %>
    <div class="alert alert-success text-center">
        <%= request.getAttribute("mensajeExito") %>
    </div>
<% } else if (request.getAttribute("mensajeError") != null) { %>
    <div class="alert alert-danger text-center">
        <%= request.getAttribute("mensajeError") %>
    </div>
<% } %>

            <h2 class="h4 mb-4 text-center fw-bold">📬 SI TIENES ALGUNA INCONFORMIDAD AQUI PUEDES DEJARNOS TU PQR</h2>
            <form action="CorreoServlet" method="post" class="row g-3">
                <div class="col-md-6">
                    <input type="text" name="nombre" class="form-control" placeholder="Tu nombre" required>
                </div>
                <div class="col-md-6">
                    <input type="text" name="telefono" class="form-control" placeholder="Teléfono" required>
                </div>
                <div class="col-md-6">
                    <input type="email" name="email" class="form-control" placeholder="Correo electrónico" required>
                </div>
                <div class="col-md-6">
                    <input type="text" name="asunto" class="form-control" placeholder="Asunto" required>
                </div>
                <div class="col-12">
                    <textarea name="mensaje" class="form-control" rows="5" placeholder="Escribe tu mensaje aquí..." required></textarea>
                </div>
                <div class="col-12 text-center">
                    <button type="submit" class="btn btn-primary px-5 py-2 shadow-sm">Enviar mensaje</button>
                </div>
            </form>
            <% if (request.getAttribute("mensajeExito") != null) { %>
    <div class="alert alert-success mt-3 text-center">
        <%= request.getAttribute("mensajeExito") %>
    </div>
<% } else if (request.getAttribute("mensajeError") != null) { %>
    <div class="alert alert-danger mt-3 text-center">
        <%= request.getAttribute("mensajeError") %>
    </div>
<% } %>

        </section>

        <!-- Footer -->
        <footer class="container py-4 text-center text-muted">
            <small>© <%= java.time.Year.now()%> MASCOTASOFT — Todos los derechos reservados.</small>
        </footer>
    </main>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
