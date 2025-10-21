package DAO;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;
import modelo.Conexion;
import modelo.MascotaModelo;

public class MascotasDAO {

    public List<MascotaModelo> listar() {
        List<MascotaModelo> lista = new ArrayList<>();
        String sql = "SELECT * FROM mascota";
        try (Connection con = Conexion.conectarBD();
             Statement stmt = con.createStatement();
             ResultSet rs = stmt.executeQuery(sql)) {

            while (rs.next()) {
                MascotaModelo m = new MascotaModelo();
                m.setIdMascota(rs.getInt("idMascota"));
                m.setIdCliente(rs.getInt("idCliente"));
                m.setIdEmpleado(rs.getInt("idEmpleado"));
                m.setNombre(rs.getString("nombre"));
                m.setEspecie(rs.getString("especie"));
                m.setRaza(rs.getString("raza"));
                m.setEdad(rs.getInt("edad"));
                m.setSexo(rs.getString("sexo"));
                m.setPrecio(rs.getDouble("precio"));
                m.setFecha_ingreso(rs.getString("fecha_ingreso"));
                lista.add(m);
            }
        } catch (SQLException e) {
            System.err.println("❌ Error al listar mascotas: " + e.getMessage());
        }
        return lista;
    }

    public void insertar(MascotaModelo m) {
        String sql = "INSERT INTO mascota (idCliente, idEmpleado, nombre, especie, raza, edad, sexo, precio, fecha_ingreso) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?)";
        try (Connection con = Conexion.conectarBD();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, m.getIdCliente());
            ps.setInt(2, m.getIdEmpleado());
            ps.setString(3, m.getNombre());
            ps.setString(4, m.getEspecie());
            ps.setString(5, m.getRaza());
            ps.setInt(6, m.getEdad());
            ps.setString(7, m.getSexo());
            ps.setDouble(8, m.getPrecio());
            ps.setString(9, m.getFecha_ingreso());
            ps.executeUpdate();

        } catch (SQLException e) {
            System.err.println("❌ Error al insertar mascota: " + e.getMessage());
        }
    }

    public MascotaModelo obtenerPorId(int idMascota) {
        MascotaModelo m = null;
        String sql = "SELECT * FROM mascota WHERE idMascota = ?";
        try (Connection con = Conexion.conectarBD();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, idMascota);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                m = new MascotaModelo();
                m.setIdMascota(rs.getInt("idMascota"));
                m.setIdCliente(rs.getInt("idCliente"));
                m.setIdEmpleado(rs.getInt("idEmpleado"));
                m.setNombre(rs.getString("nombre"));
                m.setEspecie(rs.getString("especie"));
                m.setRaza(rs.getString("raza"));
                m.setEdad(rs.getInt("edad"));
                m.setSexo(rs.getString("sexo"));
                m.setPrecio(rs.getDouble("precio"));
                m.setFecha_ingreso(rs.getString("fecha_ingreso"));
            }
        } catch (SQLException e) {
            System.err.println("❌ Error al obtener mascota: " + e.getMessage());
        }
        return m;
    }

    public void actualizar(MascotaModelo m) {
        String sql = "UPDATE mascota SET idCliente=?, idEmpleado=?, nombre=?, especie=?, raza=?, edad=?, sexo=?, precio=?, fecha_ingreso=? WHERE idMascota=?";
        try (Connection con = Conexion.conectarBD();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, m.getIdCliente());
            ps.setInt(2, m.getIdEmpleado());
            ps.setString(3, m.getNombre());
            ps.setString(4, m.getEspecie());
            ps.setString(5, m.getRaza());
            ps.setInt(6, m.getEdad());
            ps.setString(7, m.getSexo());
            ps.setDouble(8, m.getPrecio());
            ps.setString(9, m.getFecha_ingreso());
            ps.setInt(10, m.getIdMascota());
            ps.executeUpdate();

        } catch (SQLException e) {
            System.err.println("❌ Error al actualizar mascota: " + e.getMessage());
        }
    }

    public void eliminar(int idMascota) {
        String sql = "DELETE FROM mascota WHERE idMascota=?";
        try (Connection con = Conexion.conectarBD();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, idMascota);
            ps.executeUpdate();

        } catch (SQLException e) {
            System.err.println("❌ Error al eliminar mascota: " + e.getMessage());
        }
    }
}
