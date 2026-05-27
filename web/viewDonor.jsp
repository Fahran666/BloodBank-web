<%-- 
    Document   : viewDonor
    Created on : 20 May 2025, 10.31.47
    Author     : user
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ page import="java.util.*" %>
<%@ page import="revisi.dbcon" %>
<%@ page import="revisi.ViewDonorServlet" %>
<%@ page import="revisi.DonorListServlet" %>

<!DOCTYPE html>
<html>
<head>
    <title>View Donor</title>
    <link href="style/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <script src="script/bootstrap.bundle.min.js"></script>
</head>
<body class="p-4">
<div class="container">
    <h2 class="mb-4">Donor Detail</h2>
    <%
        Map<String, String> donor = (Map<String, String>) request.getAttribute("donor");
        if (donor != null) {
    %>
    <table class="table table-bordered">
        <tr><th>ID</th><td><%= donor.get("id") %></td></tr>
        <tr><th>Name</th><td><%= donor.get("name") %></td></tr>
        <tr><th>Date of Birth</th><td><%= donor.get("date_of_birth") %></td></tr>
        <tr><th>Mobile No</th><td><%= donor.get("mobile_no") %></td></tr>
        <tr><th>Gender</th><td><%= donor.get("gender") %></td></tr>
        <tr><th>Email</th><td><%= donor.get("email") %></td></tr>
        <tr><th>Weight</th><td><%= donor.get("weight") %></td></tr>
        <tr><th>Blood Type</th><td><%= donor.get("blood_type") %></td></tr>
        <tr><th>Last Donation</th><td><%= donor.get("last_donation_date") %></td></tr>
        <tr><th>City</th><td><%= donor.get("city") %></td></tr>
        <tr><th>Address</th><td><%= donor.get("address") %></td></tr>
    </table>
    <a href="DonorListServlet" class="btn btn-secondary">Back</a>
    <% } else { %>
    <p class="text-danger">Donor not found.</p>
    <% } %>
</div>
</body>
</html>