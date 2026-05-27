<%-- 
    Document   : requesterApproval
    Created on : May 18, 2025, 2:31:00 PM
    Author     : muham
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ page import="java.util.*" %>
<%@ page import="java.sql.*" %>
<%@ page import="revisi.dbcon" %>
<!DOCTYPE html>
<html>
<head>
    <title>Blood Requester Approval</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="style/bootstrap.min.css" rel="stylesheet">
    <script src="script/bootstrap.bundle.min.js"></script>
</head>
<body class="p-4">
<div class="container">
    <h2 class="mb-4">Blood Requester Approval</h2>
    <table class="table table-bordered table-striped">
        <thead class="table-dark">
        <tr>
            <th>ID</th><th>Name</th><th>Date of Birth</th><th>Mobile No</th><th>Gender</th>
            <th>Email</th><th>Weight</th><th>Blood Type</th><th>Status</th><th>Approval Status</th><th>Action</th>
        </tr>
        </thead>
        <tbody>
        <%
            List<Map<String, String>> requesters = (List<Map<String, String>>) request.getAttribute("requesters");
            for (Map<String, String> r : requesters) {
        %>
        <tr>
            <td><%= r.get("ID") %></td>
            <td><%= r.get("Name") %></td>
            <td><%= r.get("DateOfBirth") %></td>
            <td><%= r.get("MobileNo") %></td>
            <td><%= r.get("Gender") %></td>
            <td><%= r.get("Email") %></td>
            <td><%= r.get("Weight") %></td>
            <td><%= r.get("BloodType") %></td>
            <td><%= r.get("Status") %></td>
            <td><%= r.get("ApprovalStatus") %></td>
            <td>
                <form method="post" action="UpdateStatusServlet">
                    <input type="hidden" name="id" value="<%= r.get("ID") %>">
                    <button name="status" value="Pending" class="btn btn-secondary btn-sm">Pending</button>
                    <button name="status" value="Approved" class="btn btn-success btn-sm">Approve</button>
                    <button name="status" value="Rejected" class="btn btn-danger btn-sm">Reject</button>
                </form>
            </td>
        </tr>
        <% } %>
        </tbody>
    </table>
</div>
</body>
</html>
