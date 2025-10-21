package controlador;

import jakarta.mail.*;
import jakarta.mail.internet.*;
import java.util.Properties;

public class CorreoUtil_1 {

    /**
     * Envía un correo real usando Gmail y contraseña de aplicación.
     * @param destinatario Correo receptor
     * @param asunto Asunto del correo
     * @param contenido Cuerpo del mensaje
     * @throws MessagingException Si ocurre un error al enviar
     */
    public static void enviarCorreo(String destinatario, String asunto, String contenido) throws MessagingException {
        final String remitente = "edarmendozalizcano@gmail.com";  // Tu correo
        final String clave = "uodvgutyyyobpijq";                  // Tu contraseña de aplicación

        // Configuración del servidor SMTP de Gmail
        Properties props = new Properties();
        props.put("mail.smtp.auth", "true");
        props.put("mail.smtp.starttls.enable", "true");
        props.put("mail.smtp.host", "smtp.gmail.com");
        props.put("mail.smtp.port", "587");
        props.put("mail.smtp.ssl.trust", "smtp.gmail.com");

        // Crear sesión autenticada
        Session session = Session.getInstance(props, new Authenticator() {
            @Override
            protected PasswordAuthentication getPasswordAuthentication() {
                return new PasswordAuthentication(remitente, clave);
            }
        });

        // Crear mensaje
        Message message = new MimeMessage(session);
        message.setFrom(new InternetAddress(remitente));
        message.setRecipients(Message.RecipientType.TO, InternetAddress.parse(destinatario));
        message.setSubject(asunto);
        message.setText(contenido);

        // Enviar correo real
        Transport.send(message);

        System.out.println("✅ Correo enviado correctamente a: " + destinatario);
    }
}
