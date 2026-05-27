<%-- 
    Document   : updateBloodStock
    Created on : 17 May 2025, 21.22.26
    Author     : user
--%>

<%@page import="admin.DatabaseConnection" %>
<%@page import="java.sql.*" %>
<%@page contentType="text/html" pageEncoding="UTF-8"%>

<%
    String action = request.getParameter("action");
    String bloodGroup = request.getParameter("bloodGroup");
    int units = 0;
    String result = "error"; // Ensure this is declared only once

    try {
        units = Integer.parseInt(request.getParameter("units"));
    } catch (NumberFormatException e) {
        result = "Invalid number format";
        e.printStackTrace();
    }

    Connection conn = null;
    PreparedStatement pstmt = null;
    try {
        conn = DatabaseConnection.getConnection();

        if ("add".equals(action)) {
            String sql = "UPDATE stock SET units = units + ? WHERE bloodGroup = ?";
            pstmt = conn.prepareStatement(sql);
            pstmt.setInt(1, units);
            pstmt.setString(2, bloodGroup);
            int affectedRows = pstmt.executeUpdate();
            if (affectedRows > 0) {
                result = "success";
            }
        } else if ("remove".equals(action)) {
            String checkSql = "SELECT units FROM stock WHERE bloodGroup = ?";
            pstmt = conn.prepareStatement(checkSql);
            pstmt.setString(1, bloodGroup);
            ResultSet rs = pstmt.executeQuery();
            if (rs.next()) {
                int currentUnits = rs.getInt("units");
                if (currentUnits >= units) {
                    String updateSql = "UPDATE stock SET units = units - ? WHERE bloodGroup = ?";
                    pstmt = conn.prepareStatement(updateSql);
                    pstmt.setInt(1, units);
                    pstmt.setString(2, bloodGroup);
                    int affectedRows = pstmt.executeUpdate();
                    if (affectedRows > 0) {
                        result = "success";
                    }
                } else {
                    result = "Not enough units to remove";
                }
            } else {
                result = "Blood group not found";
            }
        }
    } catch (SQLException e) {
        e.printStackTrace();
    } finally {
        try {
            if (pstmt != null) pstmt.close();
            if (conn != null) conn.close();
        } catch (SQLException e) {
            e.printStackTrace();
        }
    }
    out.print(result);
%>