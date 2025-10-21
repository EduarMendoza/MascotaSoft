package DAO;

import java.sql.*;

import modelo.Conexion;
import modelo.UsuarioModelo;

public class UsuarioDAO {

    public UsuarioModelo validarUsuario(String usuario, String contrasena) {
        UsuarioModelo u = null;
        String sql = "SELECT id, nombres, rol FROM usuarios WHERE usuario = ? AND contraseña = ?";

        try (Connection conn = Conexion.conectarBD();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setString(1, usuario);
            ps.setString(2, contrasena);

            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                u = new UsuarioModelo();
                u.setId(rs.getInt("id"));
                u.setNombres(rs.getString("nombres"));
                u.setUsuario(usuario);
                u.setRol(rs.getInt("rol"));
            }

        } catch (SQLException e) {
            System.err.println("Error al validar usuario: " + e.getMessage());
        }

        return u;
    }
}