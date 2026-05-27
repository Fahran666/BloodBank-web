/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */
package revisi;

import java.io.IOException;
import java.io.PrintWriter;
import javax.servlet.*;
import java.sql.*;
import java.util.*;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

/**
 *
 * @author muham
 */
@WebServlet(name = "DonorListServlet", urlPatterns = {"/DonorListServlet"})
public class DonorListServlet extends HttpServlet {

    /**
     * Processes requests for both HTTP <code>GET</code> and <code>POST</code>
     * methods.
     *
     * @param request servlet request
     * @param response servlet response
     * @throws ServletException if a servlet-specific error occurs
     * @throws IOException if an I/O error occurs
     */
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String keyword = request.getParameter("search");
        List<Map<String, String>> donors = new ArrayList<>();

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/blood", "root", "");

            String query = "SELECT * FROM donors";
            if (keyword != null && !keyword.trim().isEmpty()) {
                query += " WHERE name LIKE ?";
            }

            PreparedStatement ps = conn.prepareStatement(query);
            if (keyword != null && !keyword.trim().isEmpty()) {
                ps.setString(1, "%" + keyword + "%");
            }

            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                Map<String, String> donor = new HashMap<>();
                donor.put("id", rs.getString("id"));
                donor.put("name", rs.getString("name"));
                donor.put("date_of_birth", rs.getDate("date_of_birth").toString());
                donor.put("mobile_no", rs.getString("mobile_no"));
                donor.put("gender", rs.getString("gender"));
                donor.put("email", rs.getString("email"));
                donor.put("weight", rs.getString("weight"));
                donor.put("blood_type", rs.getString("blood_type"));
                donor.put("last_donation_date", rs.getDate("last_donation_date").toString());
                donor.put("city", rs.getString("city"));
                donor.put("address", rs.getString("address"));
                donors.add(donor);
            }

            conn.close();
        } catch (Exception e) {
            e.printStackTrace();
        }

        request.setAttribute("donors", donors);
        RequestDispatcher rd = request.getRequestDispatcher("donors.jsp");
        rd.forward(request, response);
    }
}
