
<%-- 
    Document   : index.jsp
    Created on : 17 May 2025, 20.37.12
    Author     : user
--%>

<%@page import="admin.DatabaseConnection" %>
<%@page import="java.sql.*" %>
<%@page contentType="text/html" pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
    <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
    <title>Blood Bank Dashboard</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <style>
        body {
            font-family: Arial, sans-serif;
            margin: 0;
            padding: 0;
            background-color: #f8f9fa;
        }
        .sidebar {
            background-color: #c92121;
            color: white;
            height: 100vh;
            width: 250px;
            position: fixed;
            top: 0;
            left: 0;
            padding-top: 20px;
        }
        .sidebar a {
            color: white;
            text-decoration: none;
            padding: 15px;
            display: block;
            border-bottom: 1px solid rgba(255, 255, 255, 0.1);
        }
        .sidebar a:hover {
            background-color: rgba(255, 255, 255, 0.1);
        }
        .main-content {
            margin-left: 250px;
            padding: 20px;
            display: flex; /* Use flexbox for layout */
        }
        .content-left {
            flex: 3; /* Main content takes up 3 parts */
        }
        .content-right {
            flex: 1; /* Sidebar content takes up 1 part */
            margin-left: 20px; /* Space between main and sidebar content */
        }
        .logout {
            float: right;
            margin-top: 15px;
        }
        .logout a {
            color: #333;
            text-decoration: none;
        }
        .blood-stock-container {
            display: grid;
            grid-template-columns: repeat(4, 1fr); /* Four columns */
            gap: 20px;
            margin-top: 30px;
        }
        .blood-stock-item {
            background-color: #c92121;
            color: white;
            padding: 20px;
            border-radius: 10px;
            text-align: center;
            box-shadow: 0 4px 8px rgba(0, 0, 0, 0.1);
        }
        .blood-stock-item h2 {
            margin: 0;
            font-size: 24px;
        }
        .blood-stock-item p {
            font-size: 32px;
            margin: 5px 0 0;
        }
        .total-donors {
            background-color: #f8f9fa;
            padding: 20px;
            border-radius: 10px;
            box-shadow: 0 4px 8px rgba(0, 0, 0, 0.1);
            text-align: center;
            font-size: 48px; /* Increased font size */
            color: #c92121; /* Match color to sidebar */
            font-weight: bold; /* Make the text bold */
        }
    </style>
</head>
<body>
    <div class="sidebar">
        <div style="padding: 20px;">
            <h3>Welcome Admin!</h3>
        </div>
        <a href="#"><i class="bi bi-plus-circle"></i> Add Donor</a>
        <a href="#"><i class="bi bi-x-circle"></i> Blood Request</a>
        <a href="#"><i class="bi bi-journal-text"></i> Blood Stock</a>
        <a href="DonorListServlet"><i class="bi bi-journal-detail"></i> Blood Details</a>
        <a href="RequesterApprovalServlet"><i class="bi bi-check-circle"></i> Blood Approval</a>
    </div>
    <div class="main-content">
        <div class="content-left">
            <div class="logout">
                <a href="#"><i class="bi bi-box-arrow-right"></i> Logout</a>
            </div>
            <h1>Blood Stock</h1>
            <form id="addBloodForm">
                <div class="form-group">
                    <label for="bloodGroup">Blood Group</label>
                    <select class="form-control" id="bloodGroup" name="bloodGroup" required>
                        <option value="A+">A+</option>
                        <option value="A-">A-</option>
                        <option value="B+">B+</option>
                        <option value="B-">B-</option>
                        <option value="O+">O+</option>
                        <option value="O-">O-</option>
                        <option value="AB+">AB+</option>
                        <option value="AB-">AB-</option>
                    </select>
                </div>
                <div class="form-group">
                    <label for="unitsToAdd">Units to Add</label>
                    <input type="number" class="form-control" id="unitsToAdd" name="unitsToAdd" required>
                </div>
                <button type="submit" class="btn btn-primary">Add Blood</button>
            </form>
            <div class="blood-stock-container">
                <%
                    Connection conn = null;
                    try {
                        conn = DatabaseConnection.getConnection();
                        Statement stmt = conn.createStatement();
                        ResultSet rs = stmt.executeQuery("SELECT * FROM stock");
                        while (rs.next()) {
                            String bloodGroup = rs.getString("bloodGroup");
                            int units = rs.getInt("units");
                %>
                <div class="blood-stock-item">
                    <h2><%= bloodGroup %></h2>
                    <p id="<%= bloodGroup %>Units"><%= units %></p>
                </div>
                <%
                        }
                    } catch (SQLException e) {
                        e.printStackTrace();
                    } finally {
                        if (conn != null) {
                            try {
                                conn.close();
                            } catch (SQLException e) {
                                e.printStackTrace();
                            }
                        }
                    }
                %>
            </div>
        </div>
        <div class="content-right">
            <div class="total-donors">
                <h2>Total Blood Stock</h2>
                <%
                    int totalUnits = 0;
                    try {
                        conn = DatabaseConnection.getConnection();
                        Statement stmt = conn.createStatement();
                        ResultSet rs = stmt.executeQuery("SELECT SUM(units) as totalUnits FROM stock");
                        if (rs.next()) {
                            totalUnits = rs.getInt("totalUnits");
                        }
                    } catch (SQLException e) {
                        e.printStackTrace();
                    } finally {
                        if (conn != null) {
                            try {
                                conn.close();
                            } catch (SQLException e) {
                                e.printStackTrace();
                            }
                        }
                    }
                %>
                <p id="totalUnits"><%= totalUnits %></p>
            </div>
        </div>
    </div>
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>