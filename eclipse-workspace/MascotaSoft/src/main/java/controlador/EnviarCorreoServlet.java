package controlador;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import jakarta.mail.MessagingException;

@WebServlet(name = "EnviarCorreoServlet", urlPatterns = {"/CorreoServlet"})
public class EnviarCorreoServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");
        response.setCharacterEncoding("UTF-8");

        // Obtener datos del formulario
        String nombre = request.getParameter("nombre");
        String telefono = request.getParameter("telefono");
        String email = request.getParameter("email");
        String asunto = request.getParameter("asunto");
        String mensaje = request.getParameter("mensaje");

        // Destinatario del correo
        String destinatario = "edarmendozalizcano@gmail.com";

        // Construir el contenido del correo
        String contenido = "📩 NUEVA PQR RECIBIDA DESDE MASCOTASOFT\n\n"
                + "Nombre: " + nombre + "\n"
                + "Teléfono: " + telefono + "\n"
                + "Correo: " + email + "\n"
                + "Asunto: " + asunto + "\n\n"
                + "Mensaje:\n" + mensaje;

        try {
            // Enviar correo real
            CorreoUtil_1.enviarCorreo(destinatario, "PQR - " + asunto, contenido);

            // Mensaje de éxito
            request.setAttribute("mensajeExito", "✅ Tu mensaje ha sido enviado correctamente. ¡Gracias por contactarnos!");
        } catch (MessagingException e) {
            e.printStackTrace();
            request.setAttribute("mensajeError", "❌ Ocurrió un error al enviar el correo. Intenta nuevamente.");
        }

        // Redirigir a index.jsp
        request.getRequestDispatcher("index.jsp").forward(request, response);
    }
}
