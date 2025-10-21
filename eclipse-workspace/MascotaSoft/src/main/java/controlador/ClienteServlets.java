package controlador;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.util.List;

import modelo.ClienteModelo;
import modelo.Historial;
import DAO.ClienteDAO;
import DAO.HistorialDAO;

@WebServlet("/ClienteServlets")
public class ClienteServlets extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private ClienteDAO dao = new ClienteDAO();
    private HistorialDAO historialDAO = new HistorialDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String accion = request.getParameter("accion");

        if (accion == null || accion.equals("listar")) {
            List<ClienteModelo> lista = dao.listar();
            request.setAttribute("clientes", lista);
            request.getRequestDispatcher("vista/clientes.jsp").forward(request, response);

        } else if (accion.equals("nuevo")) {
            request.getRequestDispatcher("vista/InsertarClienteForm.jsp").forward(request, response);

        } else if (accion.equals("editar")) {
            String documento = request.getParameter("documento");
            ClienteModelo c = dao.obtenerPorDocumento(documento);
            request.setAttribute("cliente", c);
            request.getRequestDispatcher("vista/InsertarClienteForm.jsp").forward(request, response);

        } else if (accion.equals("eliminar")) {
            String documento = request.getParameter("documento");
            dao.eliminar(documento);

            // Registrar acción en historial
            Historial h = new Historial();
            h.setAccion("Eliminar cliente");
            h.setDescripcion("Se eliminó el cliente con documento: " + documento);
            // ⚠️ Aquí podrías obtener el idusuario desde sesión si la tienes:
            h.setIdusuario(obtenerIdUsuarioSesion(request));
            historialDAO.registrarAccion(h);

            response.sendRedirect("ClienteServlets?accion=listar");
        } else {
            response.sendRedirect("ClienteServlets?accion=listar");
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String documento = request.getParameter("documento");
        String nombre = request.getParameter("nombre");
        String telefono = request.getParameter("telefono");
        String correo = request.getParameter("correo");
        String accion = request.getParameter("accion");

        ClienteModelo c = new ClienteModelo();
        c.setDocumento(documento);
        c.setNombre(nombre);
        c.setTelefono(telefono);
        c.setCorreo(correo);

        if ("editar".equals(accion)) {
            dao.actualizar(c);

            // Registrar acción en historial
            Historial h = new Historial();
            h.setAccion("Editar cliente");
            h.setDescripcion("Se editó el cliente con documento: " + documento);
            h.setIdusuario(obtenerIdUsuarioSesion(request));
            historialDAO.registrarAccion(h);

        } else {
            dao.insertar(c);

            // Registrar acción en historial
            Historial h = new Historial();
            h.setAccion("Registrar cliente");
            h.setDescripcion("Se registró un nuevo cliente: " + nombre + " (" + documento + ")");
            h.setIdusuario(obtenerIdUsuarioSesion(request));
            historialDAO.registrarAccion(h);
        }

        response.sendRedirect("ClienteServlets?accion=listar");
    }

    // Método auxiliar para obtener el idusuario desde la sesión (si existe)
    private int obtenerIdUsuarioSesion(HttpServletRequest request) {
        HttpSession sesion = request.getSession(false);
        if (sesion != null && sesion.getAttribute("idusuario") != null) {
            return (int) sesion.getAttribute("idusuario");
        }
        // Si no hay sesión o idusuario, puedes retornar 0 o un valor por defecto
        return 0;
    }
}
