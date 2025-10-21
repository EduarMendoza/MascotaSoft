package controlador;

import java.io.IOException;
import java.io.OutputStream;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import com.itextpdf.text.*;
import com.itextpdf.text.pdf.PdfPTable;
import com.itextpdf.text.pdf.PdfWriter;


public class FacturaServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        response.setContentType("application/pdf");
        response.setHeader("Content-Disposition", "attachment; filename=factura.pdf");

        String cliente = request.getParameter("cliente") != null ? request.getParameter("cliente") : "Cliente";
        String producto = request.getParameter("producto") != null ? request.getParameter("producto") : "Mascota";
        String precio = request.getParameter("precio") != null ? request.getParameter("precio") : "0";

        Document documento = new Document();

        try (OutputStream out = response.getOutputStream()) {
            PdfWriter.getInstance(documento, out);
            documento.open();

            documento.add(new Paragraph("🐾 FACTURA DE COMPRA - MascotaSoft 🐾"));
            documento.add(new Paragraph("Fecha: " + new java.util.Date()));
            documento.add(new Paragraph("Cliente: " + cliente + "\n\n"));

            PdfPTable tabla = new PdfPTable(4);
            tabla.addCell("Producto");
            tabla.addCell("Cantidad");
            tabla.addCell("Precio Unitario");
            tabla.addCell("Total");

            tabla.addCell(producto);
            tabla.addCell("1");
            tabla.addCell("$" + precio);
            tabla.addCell("$" + precio);

            documento.add(tabla);
            documento.add(new Paragraph("\nTotal a pagar: $" + precio));
            documento.add(new Paragraph("\n¡Gracias por su compra! 🐶🐱"));

            documento.close();
        } catch (DocumentException e) {
            throw new IOException("Error al generar la factura: " + e.getMessage());
        }
    }
}
