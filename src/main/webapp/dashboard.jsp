<%@ page pageEncoding="UTF-8" contentType="text/html; charset=UTF-8" %>

<%@ page import="javax.servlet.http.*, javax.servlet.*" %>
<%@ page session="true" %>
<%
    String name = (String) session.getAttribute("userName");
    String role = (String) session.getAttribute("userRole");
    if (name == null || role == null) {
        response.sendRedirect("login.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html>
<head>
    <title>Dashboard</title>
    <!-- Bootstrap CDN -->
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css">
    <style>
        body {
            background: #f7f9fc;
            font-family: Arial, sans-serif;
        }
        .dashboard-card {
            margin-top: 50px;
            padding: 30px;
            border-radius: 12px;
            box-shadow: 0px 4px 15px rgba(0,0,0,0.1);
            background: #fff;
        }
        .welcome-text {
            font-size: 24px;
            font-weight: bold;
        }
        .role-badge {
            font-size: 14px;
            padding: 6px 12px;
        }
        .btn-custom {
            width: 200px;
            margin: 10px;
        }
    </style>
</head>
<body>

<div class="container">
    <div class="dashboard-card text-center">
        <p class="welcome-text">Welcome, <%= name %> 👋</p>
        <p>
            Your Role: 
            <span class="badge bg-primary role-badge"><%= role %></span>
        </p>

        <div class="mt-4">
            <% if ("recruiter".equals(role)) { %>
                <a href="job_post.jsp" class="btn btn-success btn-custom">➕ Post a Job</a>
                <a href="RecruiterDashboard" class="btn btn-warning btn-custom">📋 My Posted Jobs</a>
            <% } else { %>
                <a href="JobListServlet" class="btn btn-info btn-custom">🔍 Browse Jobs</a>
                <a href="MyApplicationsServlet" class="btn btn-secondary btn-custom">📌 My Applications</a>
            <% } %>
        </div>

        <div class="mt-4">
            <a href="logout.jsp" class="btn btn-danger">🚪 Logout</a>
        </div>
    </div>
</div>

</body>
</html>
