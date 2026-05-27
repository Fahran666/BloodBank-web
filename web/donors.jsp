<%-- 
    Document   : donors
    Created on : May 18, 2025, 12:09:47 AM
    Author     : muham
--%>

<%@ page import="java.util.*" %>
<%@ page import="java.sql.*" %>
<%@ page import="revisi.dbcon" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ include file="sidebar.jsp" %>

<!DOCTYPE html>
<html>
<head>
    <title>Donor List</title>
    <link href="style/bootstrap.min.css" rel="stylesheet">
    <script src="script/bootstrap.bundle.min.js"></script>
</head>
<body class="p-4">
<div class="container">
    <h2 class="mb-4">Donor List Information</h2>

    <form class="mb-3" method="get" action="DonorListServlet">
        <input type="text" name="search" class="form-control" placeholder="Search by Name">
    </form>

    <table class="table table-bordered table-striped">
        <thead class="table-dark">
        <tr>
            <th>ID</th><th>Name</th><th>Date of Birth</th><th>Mobile No</th><th>Gender</th><th>Email</th>
            <th>Weight</th><th>Blood Type</th><th>Last Donation</th><th>City</th><th>Address</th><th>Action</th>
        </tr>
        </thead>
        <tbody>
        <%
            List<Map<String, String>> donors = (List<Map<String, String>>) request.getAttribute("donors");
            if (donors != null) {
                for (Map<String, String> donor : donors) {
        %>
        <tr>
            <td><%= donor.get("id") %></td>
            <td><%= donor.get("name") %></td>
            <td><%= donor.get("date_of_birth") %></td>
            <td><%= donor.get("mobile_no") %></td>
            <td><%= donor.get("gender") %></td>
            <td><%= donor.get("email") %></td>
            <td><%= donor.get("weight") %></td>
            <td><%= donor.get("blood_type") %></td>
            <td><%= donor.get("last_donation_date") %></td>
            <td><%= donor.get("city") %></td>
            <td><%= donor.get("address") %></td>
            <td>
                <a href="ViewDonorServlet?id=<%= donor.get("id") %>" class="btn btn-sm btn-info">View</a>
                <a href="EditDonorServlet?id=<%= donor.get("id") %>" class="btn btn-sm btn-warning">Edit</a>
                <a href="DeleteDonorServlet?id=<%= donor.get("id") %>" class="btn btn-sm btn-danger" onclick="return confirm('Are you sure?')">Delete</a>
            </td>
        </tr>
        <% } } else { %>
        <tr><td colspan="12" class="text-center">No donors found.</td></tr>
        <% } %>
        </tbody>
    </table>
</div>
</body>
</html>

