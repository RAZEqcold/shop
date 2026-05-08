package servlet;

import util.ProductData;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;

public class CatalogServlet extends HttpServlet {
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        response.setContentType("text/html; charset=UTF-8");
        response.setCharacterEncoding("UTF-8");
        request.setCharacterEncoding("UTF-8");

        String category = request.getParameter("category");

        if (category != null && !category.isEmpty()) {
            request.setAttribute("products", ProductData.getProductsByCategory(category));
            request.setAttribute("category", category);
        } else {
            request.setAttribute("products", ProductData.getAllProducts());
            request.setAttribute("category", "all");
        }

        request.setAttribute("categories", ProductData.getAllCategories());
        request.getRequestDispatcher("/catalog.jsp").forward(request, response);
    }
}