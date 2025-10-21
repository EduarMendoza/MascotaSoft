package DAO;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;
import modelo.Conexion;
import modelo.ProductoModelo;

/**
 * DAO para manejar las operaciones CRUD de productos.
 * Compatible con ProductoServlet.
 * 
 * @author Eduar Mendoza
 */
public class ProductoDAO {

    // ✅ Listar todos los productos
    public List<ProductoModelo> listar() {
        List<ProductoModelo> lista = new ArrayList<>();
        String sql = "SELECT * FROM producto";

        try (Connection con = Conexion.conectarBD();
             PreparedStatement ps = con.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {

            while (rs.next()) {
                ProductoModelo p = new ProductoModelo();
                p.setIdProducto(rs.getInt("idProducto"));
                p.setNombre(rs.getString("nombre"));
                p.setPrecio(rs.getDouble("precio"));
                p.setStock(rs.getInt("stock"));
                p.setIdCategoria(rs.getInt("idCategoria"));
                p.setIdProveedor(rs.getInt("idProveedor"));
                lista.add(p);
            }

        } catch (SQLException e) {
            System.err.println("❌ Error al listar productos: " + e.getMessage());
        }

        return lista;
    }

    // ✅ Insertar nuevo producto
    public void insertar(ProductoModelo p) {
        String sql = "INSERT INTO producto (nombre, precio, stock, idCategoria, idProveedor) VALUES (?, ?, ?, ?, ?)";

        try (Connection con = Conexion.conectarBD();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setString(1, p.getNombre());
            ps.setDouble(2, p.getPrecio());
            ps.setInt(3, p.getStock());
            ps.setInt(4, p.getIdCategoria());
            ps.setInt(5, p.getIdProveedor());
            ps.executeUpdate();

            System.out.println("✅ Producto insertado correctamente.");

        } catch (SQLException e) {
            System.err.println("❌ Error al insertar producto: " + e.getMessage());
        }
    }

    // ✅ Obtener producto por ID
    public ProductoModelo obtenerPorId(int idProducto) {
        ProductoModelo p = null;
        String sql = "SELECT * FROM producto WHERE idProducto = ?";

        try (Connection con = Conexion.conectarBD();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, idProducto);
            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                p = new ProductoModelo();
                p.setIdProducto(rs.getInt("idProducto"));
                p.setNombre(rs.getString("nombre"));
                p.setPrecio(rs.getDouble("precio"));
                p.setStock(rs.getInt("stock"));
                p.setIdCategoria(rs.getInt("idCategoria"));
                p.setIdProveedor(rs.getInt("idProveedor"));
            }

        } catch (SQLException e) {
            System.err.println("❌ Error al obtener producto: " + e.getMessage());
        }

        return p;
    }

    // ✅ Actualizar producto existente
    public void actualizar(ProductoModelo p) {
        String sql = "UPDATE producto SET nombre=?, precio=?, stock=?, idCategoria=?, idProveedor=? WHERE idProducto=?";

        try (Connection con = Conexion.conectarBD();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setString(1, p.getNombre());
            ps.setDouble(2, p.getPrecio());
            ps.setInt(3, p.getStock());
            ps.setInt(4, p.getIdCategoria());
            ps.setInt(5, p.getIdProveedor());
            ps.setInt(6, p.getIdProducto());
            ps.executeUpdate();

            System.out.println("✅ Producto actualizado correctamente.");

        } catch (SQLException e) {
            System.err.println("❌ Error al actualizar producto: " + e.getMessage());
        }
    }

    // ✅ Eliminar producto por ID
    public void eliminar(int idProducto) {
        String sql = "DELETE FROM producto WHERE idProducto=?";

        try (Connection con = Conexion.conectarBD();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, idProducto);
            ps.executeUpdate();

            System.out.println("✅ Producto eliminado correctamente.");

        } catch (SQLException e) {
            System.err.println("❌ Error al eliminar producto: " + e.getMessage());
        }
    }
}
