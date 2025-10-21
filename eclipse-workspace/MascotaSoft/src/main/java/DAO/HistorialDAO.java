package DAO;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

import modelo.Conexion;
import modelo.Historial;

public class HistorialDAO {

    // Método para registrar una acción en el historial
    public void registrarAccion(Historial h) {
        String sql = "INSERT INTO historial (accion, descripcion, idusuario, createat) VALUES (?, ?, ?, NOW())";
        try (Connection con = Conexion.conectarBD();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setString(1, h.getAccion());
            ps.setString(2, h.getDescripcion());
            ps.setInt(3, h.getIdusuario());
            ps.executeUpdate();

            System.out.println("Acción registrada en historial correctamente.");
        } catch (Exception e) {
            System.err.println("Error al registrar acción en historial: " + e.getMessage());
        }
    }

    // Método para listar todo el historial
    public List<Historial> listarHistorial() {
        List<Historial> lista = new ArrayList<>();
        String sql = "SELECT * FROM historial ORDER BY createat DESC";

        try (Connection con = Conexion.conectarBD();
             PreparedStatement ps = con.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {

            while (rs.next()) {
                Historial historial = new Historial();
                historial.setId_historial(rs.getInt("id_historial"));
                historial.setAccion(rs.getString("accion"));
                historial.setDescripcion(rs.getString("descripcion"));
                historial.setIdusuario(rs.getInt("idusuario"));
                historial.setCreateat(rs.getDate("createat"));

                lista.add(historial);
            }

        } catch (Exception e) {
            System.err.println("Error al listar historial: " + e.getMessage());
        }

        return lista;
    }
}
