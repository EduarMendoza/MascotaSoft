<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <title>Panel Empleado - Tienda de Mascotas</title>

    <!-- Bootstrap -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">

    <!-- Iconos -->
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.3/font/bootstrap-icons.css">

    <style>
        body {
            font-family: "Poppins", sans-serif;
            background-color: #fffaf0;
        }

        .sidebar {
            height: 100vh;
            background: linear-gradient(180deg, #facc15, #f97316);
            color: white;
            position: fixed;
            top: 0;
            left: 0;
            width: 240px;
            padding-top: 20px;
        }

        .sidebar h4 {
            font-weight: bold;
            text-align: center;
            margin-bottom: 30px;
        }

        .sidebar a {
            color: white;
            text-decoration: none;
            display: block;
            padding: 12px 20px;
            transition: background 0.3s;
        }

        .sidebar a:hover, .sidebar a.active {
            background-color: rgba(255,255,255,0.2);
            border-radius: 8px;
        }

        .content {
            margin-left: 260px;
            padding: 40px;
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

        .pajarito {
            width: 60px;
            height: 60px;
            margin-bottom: 10px;
        }
    </style>
</head>

<body>

    <!-- Sidebar -->
    <div class="sidebar">
        <div class="text-center">
            <img src="https://cdn-icons-png.flaticon.com/512/616/616408.png" class="pajarito" alt="pajarito">
            <h4>Tienda de Mascotas 🐾</h4>
        </div>
        <a href="ProductoServlet?accion=listar"><i class="bi bi-box-seam"></i> Productos</a>
        <a href="ClienteServlets?accion=listar"><i class="bi bi-people"></i> Clientes</a>
        <a href="OrdenServlet?accion=listar"><i class="bi bi-cart-check"></i> Órdenes</a>
        <a href="#"><i class="bi bi-gear"></i> Configuración</a>
        <a href="logout.jsp" class="text-danger"><i class="bi bi-box-arrow-right"></i> Cerrar Sesión</a>
    </div>

    <!-- Contenido Principal -->
    <div class="content">
        <h2 class="fw-bold mb-4">Bienvenido al Panel de Empleados 🧑‍💼</h2>
        <p>Desde este panel puedes administrar clientes, productos y órdenes de la tienda en línea.</p>

        <div class="row mt-4">
            <!-- Productos -->
            <div class="col-md-4">
                <div class="card text-center p-3">
                    <div class="card-body">
                        <i class="bi bi-box-seam display-3 text-warning"></i>
                        <h5 class="card-title mt-3">Gestión de Productos</h5>
                        <p class="text-muted">Agrega, edita o elimina productos del inventario.</p>
                        <a href="ProductoServlet?accion=listar" class="btn btn-warning text-white fw-bold">Ir</a>
                    </div>
                </div>
            </div>

            <!-- Clientes -->
            <div class="col-md-4">
                <div class="card text-center p-3">
                    <div class="card-body">
                        <i class="bi bi-people display-3 text-success"></i>
                        <h5 class="card-title mt-3">Gestión de Clientes</h5>
                        <p class="text-muted">Administra la información de los clientes.</p>
                        <a href="ClienteServlets?accion=listar" class="btn btn-success fw-bold">Ir</a>
                    </div>
                </div>
            </div>

            <!-- Órdenes -->
            <div class="col-md-4">
                <div class="card text-center p-3">
                    <div class="card-body">
                        <i class="bi bi-cart-check display-3 text-primary"></i>
                        <h5 class="card-title mt-3">Gestión de Órdenes</h5>
                        <p class="text-muted">Crea y revisa pedidos en línea.</p>
                        <a href="OrdenServlet?accion=listar" class="btn btn-primary fw-bold">Ir</a>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <!-- Bootstrap JS -->
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>

</body>
</html>
