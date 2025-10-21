package controlador;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;

// Anotación opcional para mapear el servlet a una URL específica

public class CorreoServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        // Configurar codificación
        request.setCharacterEncoding("UTF-8");
        response.setCharacterEncoding("UTF-8");
        response.setContentType("text/plain; charset=UTF-8");

        // Obtener datos del formulario
        String nombre = request.getParameter("nombre");
        String telefono = request.getParameter("telefono");
        String email = request.getParameter("email");
        String asunto = request.getParameter("asunto");
        String mensaje = request.getParameter("mensaje");

        // Validar campos
        if (nombre == null || telefono == null || email == null || asunto == null || mensaje == null ||
                nombre.isEmpty() || telefono.isEmpty() || email.isEmpty() || asunto.isEmpty() || mensaje.isEmpty()) {
            response.getWriter().write("❌ Por favor completa todos los campos antes de enviar.");
            return;
        }

        // Crear cuerpo del mensaje (por ahora solo muestra en consola)
        String cuerpo = String.format(
                "📩 Nuevo mensaje desde el formulario de contacto:\n\n"
                        + "👤 Nombre: %s\n"
                        + "📞 Teléfono: %s\n"
                        + "📧 Correo: %s\n"
                        + "📝 Asunto: %s\n\n"
                        + "💬 Mensaje:\n%s\n",
                nombre, telefono, email, asunto, mensaje);

        // Simular el envío (por ahora solo imprime en consola)
        System.out.println("===================================");
        System.out.println("Simulación de envío de correo:");
        System.out.println("Para: edarmendozalizcano@gmail.com");
        System.out.println("Asunto: " + asunto);
        System.out.println("Contenido:\n" + cuerpo);
        System.out.println("===================================");

        // Respuesta al usuario
        response.getWriter().write("✅ Tu mensaje ha sido procesado correctamente .");
    }
}
