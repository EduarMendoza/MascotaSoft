package DAO;

import java.sql.*;
import java.util.*;
import modelo.Conexion;
import modelo.VacunaModelo;

public class VacunasDAO {

    Connection con;
    PreparedStatement ps;
    ResultSet rs;

    public List<VacunaModelo> listar() {
        List<VacunaModelo> lista = new ArrayList<>();
        String sql = "SELECT * FROM Vacuna";
        try {
            con = Conexion.conectarBD();
            ps = con.prepareStatement(sql);
            rs = ps.executeQuery();
            while (rs.next()) {
                VacunaModelo v = new VacunaModelo();
                v.setIdVacuna(rs.getInt("idVacuna"));
                v.setIdMascota(rs.getInt("idMascota"));
                v.setNombreVacuna(rs.getString("nombre_vacuna"));
                v.setTipo(rs.getString("tipo"));
                v.setFechaAplicacion(rs.getString("fecha_aplicacion"));
                v.setProximaDosis(rs.getString("proxima_dosis"));
                v.setObservaciones(rs.getString("observaciones"));
                lista.add(v);
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return lista;
    }

    public VacunaModelo obtenerPorId(int idVacuna) {
        VacunaModelo v = null;
        String sql = "SELECT * FROM Vacuna WHERE idVacuna=?";
        try {
            con = Conexion.conectarBD();
            ps = con.prepareStatement(sql);
            ps.setInt(1, idVacuna);
            rs = ps.executeQuery();
            if (rs.next()) {
                v = new VacunaModelo();
                v.setIdVacuna(rs.getInt("idVacuna"));
                v.setIdMascota(rs.getInt("idMascota"));
                v.setNombreVacuna(rs.getString("nombre_vacuna"));
                v.setTipo(rs.getString("tipo"));
                v.setFechaAplicacion(rs.getString("fecha_aplicacion"));
                v.setProximaDosis(rs.getString("proxima_dosis"));
                v.setObservaciones(rs.getString("observaciones"));
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return v;
    }

    public boolean insertar(VacunaModelo v) {
        String sql = "INSERT INTO Vacuna (idMascota, nombre_vacuna, tipo, fecha_aplicacion, proxima_dosis, observaciones) VALUES (?,?,?,?,?,?)";
        try {
            con = Conexion.conectarBD();
            ps = con.prepareStatement(sql);
            ps.setInt(1, v.getIdMascota());
            ps.setString(2, v.getNombreVacuna());
            ps.setString(3, v.getTipo());
            ps.setString(4, v.getFechaAplicacion());
            ps.setString(5, v.getProximaDosis());
            ps.setString(6, v.getObservaciones());
            ps.executeUpdate();
            return true;
        } catch (Exception e) {
            e.printStackTrace();
        }
        return false;
    }

    public boolean actualizar(VacunaModelo v) {
        String sql = "UPDATE Vacuna SET idMascota=?, nombre_vacuna=?, tipo=?, fecha_aplicacion=?, proxima_dosis=?, observaciones=? WHERE idVacuna=?";
        try {
            con = Conexion.conectarBD();
            ps = con.prepareStatement(sql);
            ps.setInt(1, v.getIdMascota());
            ps.setString(2, v.getNombreVacuna());
            ps.setString(3, v.getTipo());
            ps.setString(4, v.getFechaAplicacion());
            ps.setString(5, v.getProximaDosis());
            ps.setString(6, v.getObservaciones());
            ps.setInt(7, v.getIdVacuna());
            ps.executeUpdate();
            return true;
        } catch (Exception e) {
            e.printStackTrace();
        }
        return false;
    }

    public void eliminar(int idVacuna) {
        String sql = "DELETE FROM Vacuna WHERE idVacuna=?";
        try {
            con = Conexion.conectarBD();
            ps = con.prepareStatement(sql);
            ps.setInt(1, idVacuna);
            ps.executeUpdate();
        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}
