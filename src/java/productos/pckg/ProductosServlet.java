/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */
package productos.pckg;

import java.io.IOException;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.util.List;
import model.pckg.Producto;

/**
 *
 * @author justi
 */
public class ProductosServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String action = request.getParameter("action");
        ProductosDAO dao = new ProductosDAO();

        if (action == null) {
            List<Producto> productoList = dao.getAllProductos();
            request.setAttribute("productoList", productoList);
            request.getRequestDispatcher("lista.jsp").forward(request, response);

        } else if (action.equals("Edit")) {
            String id = request.getParameter("id");
            Producto producto = dao.getProductoById(Integer.parseInt(id));
            request.setAttribute("producto", producto);
            request.getRequestDispatcher("registro.jsp").forward(request, response);

        } else if (action.equals("Delete")) {
            String id = request.getParameter("id");
            dao.deleteProducto(Integer.parseInt(id));
            response.sendRedirect("ProductosServlet");
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String id = request.getParameter("txtId");
        String nombre = request.getParameter("txtNombre");
        int precio = Integer.parseInt(request.getParameter("txtPrecio"));
        int stock = Integer.parseInt(request.getParameter("txtStock"));

        Producto producto = new Producto();
        producto.setNombre(nombre);
        producto.setPrecio(precio);
        producto.setStock(stock);

        if (id.equals("")) {
            ProductosDAO dao = new ProductosDAO();
            dao.insertProducto(producto);
        } else {
            producto.setId(Integer.parseInt(id));
            ProductosDAO dao = new ProductosDAO();
            dao.updateProducto(producto);
        }

        response.sendRedirect("ProductosServlet");
    }

    @Override
    public String getServletInfo() {
        return "Short description";
    }
}
