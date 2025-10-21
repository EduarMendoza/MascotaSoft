/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */
package controlador;

import jakarta.servlet.ServletException;
// import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.util.List;
import modelo.ProductoModelo;
import DAO.ProductoDAO;

/**
 *
 * @author Eduar Mendoza
 */
//@WebServlet("/ProductoServlet")
public class ProductoServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private ProductoDAO dao = new ProductoDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String accion = request.getParameter("accion");

        if (accion == null || accion.equals("listar")) {
            List<ProductoModelo> lista = dao.listar();
            request.setAttribute("productos", lista);
            request.getRequestDispatcher("vista/producto-lista.jsp").forward(request, response);

        } else if (accion.equals("nuevo")) {
            request.getRequestDispatcher("vista/producto-form.jsp").forward(request, response);

        } else if (accion.equals("editar")) {
            int idProducto = Integer.parseInt(request.getParameter("idProducto"));
            ProductoModelo p = dao.obtenerPorId(idProducto);
            request.setAttribute("producto", p);
            request.getRequestDispatcher("vista/producto-form.jsp").forward(request, response);

        } else if (accion.equals("eliminar")) {
            int idProducto = Integer.parseInt(request.getParameter("idProducto"));
            dao.eliminar(idProducto);
            response.sendRedirect("ProductoServlet?accion=listar");

        } else {
            response.sendRedirect("ProductoServlet?accion=listar");
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String accion = request.getParameter("accion");

        int idProducto = request.getParameter("idProducto") != null && !request.getParameter("idProducto").isEmpty()
                ? Integer.parseInt(request.getParameter("idProducto"))
                : 0;
        String nombre = request.getParameter("nombre");
        double precio = Double.parseDouble(request.getParameter("precio"));
        int stock = Integer.parseInt(request.getParameter("stock"));
        int idCategoria = Integer.parseInt(request.getParameter("idCategoria"));
        int idProveedor = Integer.parseInt(request.getParameter("idProveedor"));

        ProductoModelo p = new ProductoModelo();
        p.setIdProducto(idProducto);
        p.setNombre(nombre);
        p.setPrecio(precio);
        p.setStock(stock);
        p.setIdCategoria(idCategoria);
        p.setIdProveedor(idProveedor);

        if ("editar".equals(accion)) {
            dao.actualizar(p);
        } else {
            dao.insertar(p);
        }

        response.sendRedirect("ProductoServlet?accion=listar");
    }
}
