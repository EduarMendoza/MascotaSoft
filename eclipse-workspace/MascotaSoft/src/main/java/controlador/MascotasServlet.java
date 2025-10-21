package controlador;

import DAO.MascotasDAO;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.util.List;
import modelo.MascotaModelo;

@WebServlet("/MascotasServlet")
public class MascotasServlet extends HttpServlet {

    MascotasDAO dao = new MascotasDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String accion = request.getParameter("accion");

        if (accion == null || accion.equals("listar")) {
            List<MascotaModelo> lista = dao.listar();
            request.setAttribute("listaMascotas", lista);
            request.getRequestDispatcher("vista/mascotas-lista.jsp").forward(request, response);

        } else if (accion.equals("nuevo")) {
            request.getRequestDispatcher("vista/mascotas-form.jsp").forward(request, response);

        } else if (accion.equals("editar")) {
            int id = Integer.parseInt(request.getParameter("id"));
            MascotaModelo mascota = dao.obtenerPorId(id);
            request.setAttribute("mascota", mascota);
            request.getRequestDispatcher("vista/mascotas-form.jsp").forward(request, response);

        } else if (accion.equals("eliminar")) {
            int id = Integer.parseInt(request.getParameter("id"));
            dao.eliminar(id);
            response.sendRedirect("MascotasServlet?accion=listar");
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        int idMascota = request.getParameter("idMascota") != null && !request.getParameter("idMascota").isEmpty()
                ? Integer.parseInt(request.getParameter("idMascota")) : 0;

        MascotaModelo m = new MascotaModelo();
        m.setIdCliente(Integer.parseInt(request.getParameter("idCliente")));
        m.setIdEmpleado(Integer.parseInt(request.getParameter("idEmpleado")));
        m.setNombre(request.getParameter("nombre"));
        m.setEspecie(request.getParameter("especie"));
        m.setRaza(request.getParameter("raza"));
        m.setEdad(Integer.parseInt(request.getParameter("edad")));
        m.setSexo(request.getParameter("sexo"));
        m.setPrecio(Double.parseDouble(request.getParameter("precio")));
        m.setFecha_ingreso(request.getParameter("fecha_ingreso"));

        if (idMascota > 0) {
            m.setIdMascota(idMascota);
            dao.actualizar(m);
        } else {
            dao.insertar(m);
        }
        response.sendRedirect("MascotasServlet?accion=listar");
    }
}
