/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package user;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.SQLException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import admin.DatabaseConnection;

@WebServlet("/RegistrationServlet")
public class RegistrationServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        String email = request.getParameter("email");
        String username = request.getParameter("username");
        String password = request.getParameter("password");
        
        try {
            Connection con = DatabaseConnection.getConnection();
            
            // Check if username already exists
            PreparedStatement checkPs = con.prepareStatement("SELECT * FROM users WHERE username = ?");
            checkPs.setString(1, username);
            if(checkPs.executeQuery().next()) {
                response.sendRedirect("register.jsp?error=Username already exists");
                return;
            }
            
            // Insert new user
            PreparedStatement ps = con.prepareStatement("INSERT INTO users (username, password, email) VALUES (?, ?, ?)");
            ps.setString(1, username);
            ps.setString(2, password);
            ps.setString(3, email);
            
            int result = ps.executeUpdate();
            
            if(result > 0) {
                response.sendRedirect("login.jsp?success=Registration successful");
            } else {
                response.sendRedirect("register.jsp?error=Registration failed");
            }
            
        } catch (SQLException e) {
            e.printStackTrace();
            response.sendRedirect("register.jsp?error=Database error");
        }
    }
}