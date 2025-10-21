package controlador;

import DAO.ComprarMascotaDAO;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.util.List;
import modelo.MascotaModelo;

@WebServlet("/ComprarMascotaServlet")
public class ComprarMascotaServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;
    private final ComprarMascotaDAO dao = new ComprarMascotaDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String accion = request.getParameter("accion");

        if (accion == null || accion.equals("listar")) {
            List<MascotaModelo> lista = dao.listar();
            request.setAttribute("listaMascotas", lista);
            request.getRequestDispatcher("vista/comprar/mascotas-lista-compra.jsp").forward(request, response);

        } else if (accion.equals("comprar")) {
            int id = Integer.parseInt(request.getParameter("id"));
            MascotaModelo mascota = dao.obtenerPorId(id);

            if (mascota != null) {
                request.setAttribute("mascota", mascota);
                request.getRequestDispatcher("vista/comprar/confirmar-compra.jsp").forward(request, response);
            } else {
                response.getWriter().write("❌ No se encontró la mascota con ID: " + id);
            }
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        int idMascota = Integer.parseInt(request.getParameter("idMascota"));
        String comprador = request.getParameter("comprador");
        String correo = request.getParameter("correo");

        MascotaModelo mascota = dao.obtenerPorId(idMascota);
        if (mascota == null) {
            response.getWriter().write("❌ Error: Mascota no encontrada.");
            return;
        }

        boolean exito = dao.marcarComoVendida(idMascota);
        if (exito) {
            response.getWriter().write("✅ Compra realizada con éxito por " + comprador + 
                ". Se enviará confirmación al correo " + correo);
        } else {
            response.getWriter().write("❌ No se pudo registrar la compra.");
        }
    }
}
