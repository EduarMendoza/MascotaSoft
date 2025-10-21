package DAO;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;
import modelo.Conexion;
import modelo.ClienteModelo;

public class ClienteDAO {

    // Listar todos los clientes
    public List<ClienteModelo> listar() {
        List<ClienteModelo> lista = new ArrayList<>();
        String sql = "SELECT * FROM cliente";
        try (Connection con = Conexion.conectarBD()) {
            if (con == null) {
                System.err.println("Conexión nula al listar clientes.");
                return lista;
            }
            try (Statement stmt = con.createStatement(); ResultSet rs = stmt.executeQuery(sql)) {
                while (rs.next()) {
                    ClienteModelo c = new ClienteModelo();
                    c.setDocumento(rs.getString("documento"));
                    c.setNombre(rs.getString("nombre"));
                    c.setTelefono(rs.getString("telefono"));
                    c.setCorreo(rs.getString("correo"));
                    lista.add(c);
                }
            }
        } catch (SQLException e) {
            System.err.println("Error al listar clientes: " + e.getMessage());
        }
        return lista;
    }

    // Insertar nuevo cliente
    public void insertar(ClienteModelo c) {
        String sql = "INSERT INTO cliente (documento, nombre, telefono, correo) VALUES (?, ?, ?, ?)";
        try (Connection con = Conexion.conectarBD();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setString(1, c.getDocumento());
            ps.setString(2, c.getNombre());
            ps.setString(3, c.getTelefono());
            ps.setString(4, c.getCorreo());
            ps.executeUpdate();
        } catch (SQLException e) {
            System.err.println("Error al insertar cliente: " + e.getMessage());
        }
    }

    // consultar cliente por documento
    public ClienteModelo obtenerPorDocumento(String documento) {
        ClienteModelo c = null;
        String sql = "SELECT * FROM cliente WHERE documento = ?";
        try (Connection con = Conexion.conectarBD();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setString(1, documento);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    c = new ClienteModelo();
                    c.setDocumento(rs.getString("documento"));
                    c.setNombre(rs.getString("nombre"));
                    c.setTelefono(rs.getString("telefono"));
                    c.setCorreo(rs.getString("correo"));
                }
            }
        } catch (SQLException e) {
            System.err.println("Error al consultar cliente por documento: " + e.getMessage());
        }
        return c;
    }

    // Actualizar cliente
    public void actualizar(ClienteModelo c) {
        String sql = "UPDATE cliente SET nombre=?, telefono=?, correo=? WHERE documento=?";
        try (Connection con = Conexion.conectarBD();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setString(1, c.getNombre());
            ps.setString(2, c.getTelefono());
            ps.setString(3, c.getCorreo());
            ps.setString(4, c.getDocumento());
            ps.executeUpdate();
        } catch (SQLException e) {
            System.err.println("Error al actualizar cliente: " + e.getMessage());
        }
    }

    // Eliminar cliente
    public void eliminar(String documento) {
        String sql = "DELETE FROM cliente WHERE documento=?";
        try (Connection con = Conexion.conectarBD();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setString(1, documento);
            ps.executeUpdate();
        } catch (SQLException e) {
            System.err.println("Error al eliminar cliente: " + e.getMessage());
        }
    }
}
