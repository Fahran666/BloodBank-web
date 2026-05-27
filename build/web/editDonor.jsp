<%-- 
    Document   : editDonor
    Created on : May 18, 2025, 12:46:17 AM
    Author     : muham
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ page import="java.util.*" %>
<%@ page import="revisi.dbcon" %>
<%@ page import="revisi.ViewDonorServlet" %>
<%@ page import="revisi.DonorListServlet" %>

<!DOCTYPE html>
<html>
<head>
    <title>Edit Donor</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="style/bootstrap.min.css" rel="stylesheet">
    <script src="script/bootstrap.bundle.min.js"></script>
</head>
<body class="p-4">
<div class="container">
    <h2 class="mb-4">Edit Donor</h2>
    <%
        Map<String, String> donor = (Map<String, String>) request.getAttribute("donor");
        if (donor != null) {
    %>
    <form method="post" action="EditDonorServlet">
        <input type="hidden" name="id" value="<%= donor.get("id") %>">
        <div class="mb-3">
            <label>Name</label>
            <input type="text" name="name" class="form-control" value="<%= donor.get("name") %>" required>
        </div>
        <div class="mb-3">
            <label>Date of Birth</label>
            <input type="date" name="date_of_birth" class="form-control" value="<%= donor.get("date_of_birth") %>" required>    
        </div>
        <div class="mb-3">
            <label>Mobile No</label>
            <input type="text" name="mobile_no" class="form-control" value="<%= donor.get("mobile_no") %>" required>
        </div>
        <div class="mb-3">
            <label>Gender</label>
            <select name="gender" class="form-control" required>
                <option <%= donor.get("gender").equals("Male") ? "selected" : "" %>>Male</option>
                <option <%= donor.get("gender").equals("Female") ? "selected" : "" %>>Female</option>
                <option <%= donor.get("gender").equals("Other") ? "selected" : "" %>>Other</option>
            </select>
        </div>
        <div class="mb-3">
            <label>Email</label>
            <input type="email" name="email" class="form-control" value="<%= donor.get("email") %>">
        </div>
        <div class="mb-3">
            <label>Weight (kg)</label>
            <input type="text" name="weight" class="form-control" value="<%= donor.get("weight") %>">
        </div>
        <div class="mb-3">
            <label>Blood Type</label>
            <select name="blood_type" class="form-control" required>
                <%
                    String[] bloodTypes = {"A+","A-","B+","B-","AB+","AB-","O+","O-"};
                    for (String type : bloodTypes) {
                %>
                <option <%= type.equals(donor.get("blood_type")) ? "selected" : "" %>><%= type %></option>
                <% } %>
            </select>
        </div>
        <div class="mb-3">
            <label>Last Donation Date</label>
            <input type="date" name="last_donation_date" class="form-control" value="<%=donor.get("last_donation_date")%>">
        </div>
        <div class="mb-3">
            <label>City</label>
            <input type="text" name="city" class="form-control" value="<%= donor.get("city") %>">
        </div>
        <div class="mb-3">
            <label>Address</label>
            <textarea name="address" class="form-control"><%= donor.get("address") %></textarea>
        </div>
        <button type="submit" class="btn btn-primary">Update</button>
        <a href="DonorListServlet" class="btn btn-secondary">Cancel</a>
    </form>
    <% } else { %>
    <p class="text-danger">Donor not found.</p>
    <% } %>
</div>
</body>
</html>
