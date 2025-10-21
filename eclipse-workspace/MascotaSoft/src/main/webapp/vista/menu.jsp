<%@ page language="java" contentType="text/html; charset=UTF-8"
         pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>ADMINISTRADOR</title>
    <style>
        body {
            font-family: 'Poppins', sans-serif;
            margin: 0;
            padding: 30px;
            background: linear-gradient(135deg, #facc15, #f97316);
            color: #333;
        }

        h1 {
            color: white;
            text-shadow: 2px 2px 4px rgba(0,0,0,0.3);
            margin-bottom: 40px;
            font-size: 2.5em;
        }

        .container {
            display: grid;
            grid-template-columns: repeat(2, 1fr);
            gap: 25px;
            max-width: 900px;
            margin: 0 auto;
        }

        .card {
            background: white;
            border-radius: 15px;
            overflow: hidden;
            box-shadow: 0px 4px 8px rgba(0,0,0,0.2);
            text-align: center;
            transition: transform 0.3s ease;
        }

        .card:hover {
            transform: translateY(-5px);
        }

        .card img {
            width: 100%;
            height: 180px;
            object-fit: cover;
        }

        .card h2 {
            margin-top: 15px;
            color: #f97316;
        }

        .card p {
            color: #666;
            margin: 10px 20px 15px 20px;
        }

        .card a {
            display: inline-block;
            margin-bottom: 20px;
            padding: 10px 20px;
            background-color: #facc15;
            color: #333;
            text-decoration: none;
            border-radius: 8px;
            font-weight: bold;
            transition: all 0.3s ease;
        }

        .card a:hover {
            background-color: #f97316;
            color: white;
            transform: scale(1.05);
        }
    </style>
</head>
<body>

<center><h1>🐾 MascotaSoft - Panel Administrador 🐾</h1></center>

<div class="container">
    <!-- CLIENTES -->
    <div class="card">
        <img src="https://cdn.pixabay.com/photo/2017/02/20/18/03/dog-2083492_1280.jpg" alt="Clientes">
        <h2>Clientes</h2>
        <p>Aquí los usuarios más amados 💛</p>
        <a href="../../ClienteServlets?accion=listar">Ir a la vista de clientes</a>
    </div>

    <!-- MASCOTAS -->
    <div class="card">
        <img src="https://images.unsplash.com/photo-1558788353-f76d92427f16" alt="Mascotas">
        <h2>Mascotas</h2>
        <p>Entra para ver la gran variedad de mascotas que tenemos para ti 🐕🐈</p>
        <a href="../MascotasServlet?accion=listar">Ir a sección de mascotas</a>
    </div>

    <!-- PRODUCTOS -->
    <div class="card">
        <img src="https://images.unsplash.com/photo-1583511655826-05700d52f4d9" alt="Productos">
        <h2>Productos</h2>
        <p>Productos de la mejor calidad en el mercado global 🛒</p>
        <a href="../ProductoServlet?accion=listar">Ir a sección de productos</a>
    </div>

    <!-- VACUNAS -->
    <div class="card">
        <img src="https://images.unsplash.com/photo-1568572933382-74d440642117" alt="Vacunas">
        <h2>Vacunas</h2>
        <p>Salud plena para tus mascotas con sus vacunas al día 💉</p>
        <a href="../VacunasServlet?accion=listar">Ir a sección de vacunas</a>
    </div>

    <!-- PROVEEDORES -->
    <div class="card">
        <img src="https://images.unsplash.com/photo-1602524819520-7b7c96a0e7d0" alt="Proveedores">
        <h2>Proveedores</h2>
        <p>Gestiona tus aliados comerciales y mantén el inventario al día 📦</p>
        <a href="../ProveedorServlet?accion=listar">Ir a sección de proveedores</a>
    </div>
     <!-- HISTORIAL-->
    <div class="card">
        <img src="https://images.unsplash.com/photo-1602524819520-7b7c96a0e7d0" alt="Historial">
        <h2>Historial</h2>
        <p>Gestiona tus aliados comerciales y mantén el inventario al día 📦</p>
        <a href="../HistorialServlet">Ir a sección de proveedores</a>
    </div>

    <!-- EMPLEADOS -->
    <div class="card">
        <img src="https://images.unsplash.com/photo-1521737604893-d14cc237f11d" alt="Empleados">
        <h2>Empleados</h2>
        <p>Administra tu equipo de trabajo con eficiencia 👩‍💼👨‍💼</p>
        <a href="../EmpleadoServlet?accion=listar">Ir a sección de empleados</a>
    </div>

    <!-- VENTAS -->
    <div class="card">
        <img src="https://images.unsplash.com/photo-1556742031-c6961e8560b0" alt="Ventas">
        <h2>Ventas</h2>
        <p>Consulta y gestiona todas las ventas realizadas 💰</p>
        <a href="../VentaServlet?accion=listar">Ir a sección de ventas</a>
    </div>

    <!-- DETALLE DE VENTA -->
    <div class="card">
        <img src="https://images.unsplash.com/photo-1591696205602-2f950c417cb9" alt="Detalle de Venta">
        <h2>Detalle de Venta</h2>
        <p>Visualiza los productos vendidos y sus totales 🧾</p>
        <a href="../DetalleVentaServlet?accion=listar">Ir a sección de detalle de venta</a>
    </div>
</div>

</body>
</html>
