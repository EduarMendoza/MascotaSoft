package DAO;

import modelo.MascotaModelo;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;
import modelo.Conexion;

public class ComprarMascotaDAO {

    // 📋 Listar mascotas disponibles
    public List<MascotaModelo> listar() {
        List<MascotaModelo> lista = new ArrayList<>();
        String sql = "SELECT * FROM mascota WHERE estado = 'Disponible'";
        try (Connection con = Conexion.getConnection();
             PreparedStatement ps = con.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {

            while (rs.next()) {
                MascotaModelo m = new MascotaModelo();
                m.setIdMascota(rs.getInt("idMascota"));
                m.setNombre(rs.getString("nombre"));
                m.setEspecie(rs.getString("especie"));
                m.setRaza(rs.getString("raza"));
                m.setEdad(rs.getInt("edad"));
                m.setSexo(rs.getString("sexo"));
                m.setPrecio(rs.getDouble("precio"));
                lista.add(m);
            }

        } catch (Exception e) {
            System.out.println("❌ Error al listar mascotas: " + e.getMessage());
        }
        return lista;
    }

    // 🔍 Obtener mascota por ID
    public MascotaModelo obtenerPorId(int id) {
        MascotaModelo m = null;
        String sql = "SELECT * FROM mascota WHERE idMascota = ?";
        try (Connection con = Conexion.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, id);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                m = new MascotaModelo();
                m.setIdMascota(rs.getInt("idMascota"));
                m.setNombre(rs.getString("nombre"));
                m.setEspecie(rs.getString("especie"));
                m.setRaza(rs.getString("raza"));
                m.setEdad(rs.getInt("edad"));
                m.setSexo(rs.getString("sexo"));
                m.setPrecio(rs.getDouble("precio"));
            }

        } catch (Exception e) {
            System.out.println("❌ Error al obtener mascota: " + e.getMessage());
        }
        return m;
    }

    // 💰 Marcar mascota como vendida
    public boolean marcarComoVendida(int idMascota) {
        String sql = "UPDATE mascota SET estado = 'Vendida' WHERE idMascota = ?";
        try (Connection con = Conexion.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, idMascota);
            return ps.executeUpdate() > 0;

        } catch (Exception e) {
            System.out.println("❌ Error al marcar mascota como vendida: " + e.getMessage());
        }
        return false;
    }
}
