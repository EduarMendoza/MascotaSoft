<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <title>Menú del Cliente - Tienda de Mascotas</title>

    <!-- Bootstrap -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    <!-- Íconos -->
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.3/font/bootstrap-icons.css">

    <style>
        body {
            font-family: "Poppins", sans-serif;
            background-color: #fffaf0;
        }

        .navbar {
            background: linear-gradient(90deg, #facc15, #f97316);
        }

        .navbar-brand {
            color: white !important;
            font-weight: bold;
            display: flex;
            align-items: center;
        }

        .navbar-brand img {
            width: 50px;
            height: 50px;
            margin-right: 10px;
            border-radius: 50%;
            background-color: white;
            padding: 3px;
        }

        .card {
            border: none;
            border-radius: 20px;
            box-shadow: 0 4px 10px rgba(0,0,0,0.15);
            transition: transform 0.2s ease;
        }

        .card:hover {
            transform: scale(1.03);
        }

        .card i {
            font-size: 3rem;
        }

        footer {
            background-color: #facc15;
            color: #000;
            text-align: center;
            font-weight: bold;
            padding: 10px;
            margin-top: 40px;
        }
    </style>
</head>
<body>

    <!-- Navbar -->
    <nav class="navbar navbar-expand-lg">
        <div class="container-fluid px-5">
            <a class="navbar-brand" href="#">
                <img src="https://cdn-icons-png.flaticon.com/512/616/616408.png" alt="pajarito">
                Tienda de Mascotas 🐾 - Cliente
            </a>
            <div class="d-flex">
                <a href="perfilCliente.jsp" class="btn btn-light me-2">
                    <i class="bi bi-person-circle"></i> Mi Perfil
                </a>
                <a href="logout.jsp" class="btn btn-danger">
                    <i class="bi bi-box-arrow-right"></i> Cerrar Sesión
                </a>
            </div>
        </div>
    </nav>

    <!-- Contenido principal -->
    <div class="container mt-5">
        <h2 class="fw-bold text-center mb-4">¡Bienvenido al Portal del Cliente! 🐶</h2>
        <p class="text-center text-muted mb-5">
            Aquí puedes explorar productos, mascotas disponibles y vacunas o servicios veterinarios.
        </p>

        <div class="row justify-content-center g-4">
            <!-- Ver Productos -->
            <div class="col-md-4">
                <div class="card text-center p-3">
                    <div class="card-body">
                        <i class="bi bi-bag-check text-warning"></i>
                        <h5 class="card-title mt-3">Ver Productos</h5>
                        <p class="text-muted">Descubre alimentos, juguetes y accesorios para tus mascotas.</p>
                        <a href="../FacturaServlet" class="btn btn-warning text-white fw-bold">Generar Factura</a>

                    </div>
                </div>
            </div>

            <!-- Ver Mascotas en Venta -->
            <div class="col-md-4">
                <div class="card text-center p-3">
                    <div class="card-body">
                        <i class="bi bi-heart-fill text-danger"></i>
                        <h5 class="card-title mt-3">Ver Mascotas en Venta</h5>
                        <p class="text-muted">Encuentra perritos, gatitos y aves en busca de un hogar.</p>
                       <a href="../ComprarMascotaServlet?accion=listar" class="btn btn-danger fw-bold">Explorar</a>



                    </div>
                </div>
            </div>

            <!-- Ver Vacunas -->
            <div class="col-md-4">
                <div class="card text-center p-3">
                    <div class="card-body">
                        <i class="bi bi-eyedropper text-primary"></i>
                        <h5 class="card-title mt-3">Ver Vacunas</h5>
                        <p class="text-muted">Consulta los planes de vacunación y servicios veterinarios.</p>
                        <a href="VacunaServlet?accion=listar" class="btn btn-primary fw-bold">Ver Vacunas</a>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <!-- Footer -->
    <footer>
        © 2025 Tienda de Mascotas - Portal del Cliente 🐾
    </footer>

    <!-- Bootstrap JS -->
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>

</body>
</html>
