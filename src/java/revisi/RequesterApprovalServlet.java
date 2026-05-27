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
@WebServlet(name = "RequesterApprovalServlet", urlPatterns = {"/RequesterApprovalServlet"})
public class RequesterApprovalServlet extends HttpServlet {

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
        List<Map<String, String>> requesterList = new ArrayList<>();

        try {
            Connection conn = dbcon.getConnection();
            Statement stmt = conn.createStatement();
            ResultSet rs = stmt.executeQuery("SELECT * FROM requester");

            while (rs.next()) {
                Map<String, String> r = new HashMap<>();
                r.put("ID", rs.getString("ID"));
                r.put("Name", rs.getString("Name"));
                r.put("DateOfBirth", rs.getString("DateOfBirth"));
                r.put("MobileNo", rs.getString("MobileNo"));
                r.put("Gender", rs.getString("Gender"));
                r.put("Email", rs.getString("Email"));
                r.put("Weight", rs.getString("Weight"));
                r.put("BloodType", rs.getString("BloodType"));
                r.put("Status", rs.getString("Status"));
                r.put("ApprovalStatus", rs.getString("ApprovalStatus"));
                requesterList.add(r);
            }

            conn.close();
        } catch (Exception e) {
            e.printStackTrace();
        }

        request.setAttribute("requesters", requesterList);
        request.getRequestDispatcher("requesterApproval.jsp").forward(request, response);
    }
}
