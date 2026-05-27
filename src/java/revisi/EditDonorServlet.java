/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */
package revisi;


import java.io.PrintWriter;
import javax.servlet.*;
import java.io.IOException;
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
@WebServlet(name = "EditDonorServlet", urlPatterns = {"/EditDonorServlet"})
public class EditDonorServlet extends HttpServlet {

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
        String id = request.getParameter("id");

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/blood", "root", "");

            PreparedStatement ps = conn.prepareStatement("SELECT * FROM donors WHERE id = ?");
            ps.setString(1, id);
            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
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
                request.setAttribute("donor", donor);
            }

            conn.close();
        } catch (Exception e) {
            e.printStackTrace();
        }

        RequestDispatcher rd = request.getRequestDispatcher("editDonor.jsp");
        rd.forward(request, response);
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/blood", "root", "");

            String query = "UPDATE donors SET name=?, date_of_birth=?, mobile_no=?, gender=?, email=?, weight=?, blood_type=?, last_donation_date=?, city=?, address=? WHERE id=?";
            PreparedStatement ps = conn.prepareStatement(query);
            ps.setString(1, request.getParameter("name"));
            ps.setString(2, request.getParameter("date_of_birth"));
            ps.setString(3, request.getParameter("mobile_no"));
            ps.setString(4, request.getParameter("gender"));
            ps.setString(5, request.getParameter("email"));
            ps.setString(6, request.getParameter("weight"));
            ps.setString(7, request.getParameter("blood_type"));
            ps.setString(8, request.getParameter("last_donation_date"));
            ps.setString(9, request.getParameter("city"));
            ps.setString(10, request.getParameter("address"));
            ps.setString(11, request.getParameter("id"));

            ps.executeUpdate();
            conn.close();
        } catch (Exception e) {
            e.printStackTrace();
        }

        response.sendRedirect("DonorListServlet");
    }
}
