package controlador;

import DAO.HistorialDAO;
import modelo.Historial;
import java.io.IOException;
import java.util.List;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;


public class HistorialServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private HistorialDAO historialDAO = new HistorialDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        List<Historial> lista = historialDAO.listarHistorial();
        request.setAttribute("listaHistorial", lista);
        request.getRequestDispatcher("vista/historial.jsp").forward(request, response);
    }
}
