package controlador;

import DAO.VacunasDAO;
import modelo.VacunaModelo;
import jakarta.servlet.*;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.util.List;

@WebServlet("/VacunasServlets")
public class VacunasServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private VacunasDAO dao = new VacunasDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String accion = request.getParameter("accion");

        if (accion == null || accion.equals("listar")) {
            List<VacunaModelo> lista = dao.listar();
            request.setAttribute("vacunas", lista);
            request.getRequestDispatcher("vista/vacunas-lista.jsp").forward(request, response);
        } else if (accion.equals("nuevo")) {
            request.getRequestDispatcher("vista/vacunas-form.jsp").forward(request, response);
        } else if (accion.equals("editar")) {
            int idVacuna = Integer.parseInt(request.getParameter("idVacuna"));
            VacunaModelo v = dao.obtenerPorId(idVacuna);
            request.setAttribute("vacuna", v);
            request.getRequestDispatcher("vista/vacunas-form.jsp").forward(request, response);
        } else if (accion.equals("eliminar")) {
            int idVacuna = Integer.parseInt(request.getParameter("idVacuna"));
            dao.eliminar(idVacuna);
            response.sendRedirect("VacunasServlets?accion=listar");
        } else {
            response.sendRedirect("VacunasServlets?accion=listar");
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        int idVacuna = request.getParameter("idVacuna") != null && !request.getParameter("idVacuna").isEmpty()
                ? Integer.parseInt(request.getParameter("idVacuna"))
                : 0;
        int idMascota = Integer.parseInt(request.getParameter("idMascota"));
        String nombre = request.getParameter("nombre_vacuna");
        String tipo = request.getParameter("tipo");
        String fechaAplicacion = request.getParameter("fecha_aplicacion");
        String proximaDosis = request.getParameter("proxima_dosis");
        String observaciones = request.getParameter("observaciones");

        VacunaModelo v = new VacunaModelo();
        v.setIdMascota(idMascota);
        v.setNombreVacuna(nombre);
        v.setTipo(tipo);
        v.setFechaAplicacion(fechaAplicacion);
        v.setProximaDosis(proximaDosis);
        v.setObservaciones(observaciones);

        if (idVacuna > 0) {
            v.setIdVacuna(idVacuna);
            dao.actualizar(v);
        } else {
            dao.insertar(v);
        }

        response.sendRedirect("VacunasServlets?accion=listar");
    }
}
