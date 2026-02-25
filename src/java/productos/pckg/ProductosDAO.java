/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package productos.pckg;

import database.pckg.Database;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;
import java.sql.*;
import model.pckg.Producto;

/**
 *
 * @author justi
 */
public class ProductosDAO {

    public List<Producto> getAllProductos() {
        try {
            List<Producto> productoList = new ArrayList<>();
            Database db = new Database();
            Connection conn = db.getConnection();
            PreparedStatement pstat = conn.prepareStatement("select * from productos;");

            ResultSet rs = pstat.executeQuery();

            while (rs.next()) {
                Producto producto = new Producto();
                producto.setId(rs.getInt("id"));
                producto.setNombre(rs.getString("nombre"));
                producto.setPrecio(rs.getInt("precio"));
                producto.setStock(rs.getInt("stock"));
                productoList.add(producto);
            }

            db.Close();
            return productoList;
        } catch (SQLException ex) {
            System.getLogger(ProductosDAO.class.getName()).log(System.Logger.Level.ERROR, (String) null, ex);
            return null;
        }
    }

    public Producto getProductoById(int id) {
        try {
            Database db = new Database();
            Connection conn = db.getConnection();
            PreparedStatement pstat = conn.prepareStatement("select * from productos where Id = ?;");
            pstat.setInt(1, id);

            ResultSet rs = pstat.executeQuery();

            while (rs.next()) {
                Producto producto = new Producto();
                producto.setId(rs.getInt("id"));
                producto.setNombre(rs.getString("nombre"));
                producto.setPrecio(rs.getInt("precio"));
                producto.setStock(rs.getInt("stock"));
                db.Close();
                return producto;
            }

            return null;
        } catch (SQLException ex) {
            System.getLogger(ProductosDAO.class.getName()).log(System.Logger.Level.ERROR, (String) null, ex);
            return null;
        }
    }

    public void insertProducto(Producto producto) {
        Database db = new Database();
        Connection conn = db.getConnection();

        PreparedStatement pstat;

        try {
            pstat = conn.prepareStatement("insert into productos (nombre, precio, stock) VALUES (?, ?, ?);");
            pstat.setString(1, producto.getNombre());
            pstat.setInt(2, producto.getPrecio());
            pstat.setInt(3, producto.getStock());
            pstat.executeUpdate();
            db.Close();
        } catch (SQLException ex) {
            System.getLogger(ProductosDAO.class.getName()).log(System.Logger.Level.ERROR, (String) null, ex);
        }
    }

    public void updateProducto(Producto producto) {
        Database db = new Database();
        Connection conn = db.getConnection();

        PreparedStatement pstat;

        try {
            pstat = conn.prepareStatement("update productos set nombre=?, precio=?, stock=? WHERE id = ?;");
            pstat.setString(1, producto.getNombre());
            pstat.setInt(2, producto.getPrecio());
            pstat.setInt(3, producto.getStock());
            pstat.setInt(4, producto.getId());
            pstat.executeUpdate();
            db.Close();
        } catch (SQLException ex) {
            System.getLogger(ProductosDAO.class.getName()).log(System.Logger.Level.ERROR, (String) null, ex);
        }
    }

    public void deleteProducto(int id) {
        Database db = new Database();
        Connection conn = db.getConnection();

        PreparedStatement pstat;

        try {
            pstat = conn.prepareStatement("DELETE FROM productos WHERE id = ?;");
            pstat.setInt(1, id);
            pstat.executeUpdate();
            db.Close();
        } catch (SQLException ex) {
            System.getLogger(ProductosDAO.class.getName()).log(System.Logger.Level.ERROR, (String) null, ex);
        }
    }
}
