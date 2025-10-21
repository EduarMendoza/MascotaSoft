package controlador;

import DAO.UsuarioDAO;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;
import modelo.UsuarioModelo;

/**
 * Servlet implementation class LoginServlet
 */
@WebServlet("/LogiinServlet")
public class LogiinServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public LogiinServlet() {
        super();
        // TODO Auto-generated constructor stub
    }

	/**
	 * @see HttpServlet#doGet(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub
		response.getWriter().append("Served at: ").append(request.getContextPath());
	}

	/**
	 * @see HttpServlet#doPost(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub
		doGet(request, response);
                       String usuario = request.getParameter("usuario");
        String contrasena = request.getParameter("contrasena");
        

        UsuarioDAO dao = new UsuarioDAO();
        UsuarioModelo user = dao.validarUsuario(usuario, contrasena);
        if (user != null) {
            // iniciar sesión y guardar datos básicos
            HttpSession session = request.getSession();
            session.setAttribute("usuarioLogeado", user);
            
            // Redireccionamos según rol
            switch (user.getRol()) {
                case 1: response.sendRedirect("vista/menu.jsp"); break;
                case 2: response.sendRedirect("vista/empleados.jsp"); break;
                case 3: response.sendRedirect("vista/clientetienda.jsp"); break;
                default: response.sendRedirect("error.jsp"); break;
            }
        } else {
            response.sendRedirect("vista/error.jsp");
        }
	}

}
