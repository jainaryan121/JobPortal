<%@ page import="java.util.*, javax.servlet.http.*, javax.servlet.*" %>
<%@ page contentType="text/html; charset=UTF-8" %>
<%@ page session="true" %>

<%
    session = request.getSession(false);
    String name = (String) session.getAttribute("userName");
    String role = (String) session.getAttribute("userRole");

    if (name == null || role == null) {
        response.sendRedirect("login.jsp");
        return;
    }

    String status = request.getParameter("status");
%>

<html>
<head>
    <title>Available Jobs</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            background: #f4f6f9;
            margin: 0;
            padding: 20px;
        }
        h2 {
            color: #333;
        }
        .nav {
            margin-bottom: 20px;
        }
        .nav a {
            text-decoration: none;
            color: #007BFF;
            margin-right: 15px;
            font-weight: bold;
        }
        .status {
            padding: 10px;
            border-radius: 5px;
            margin-bottom: 15px;
            width: fit-content;
        }
        .success { background: #d4edda; color: #155724; }
        .warning { background: #fff3cd; color: #856404; }
        .error   { background: #f8d7da; color: #721c24; }
        table {
            width: 100%;
            border-collapse: collapse;
            margin-top: 15px;
            background: #fff;
            box-shadow: 0 2px 5px rgba(0,0,0,0.1);
        }
        th, td {
            padding: 12px;
            border-bottom: 1px solid #ddd;
            text-align: left;
        }
        th {
            background: #007BFF;
            color: white;
        }
        tr:hover {
            background: #f1f1f1;
        }
        input[type="submit"] {
            background: #28a745;
            color: white;
            padding: 6px 12px;
            border: none;
            border-radius: 4px;
            cursor: pointer;
        }
        input[type="submit"]:hover {
            background: #218838;
        }
    </style>
</head>
<body>

<h2>Welcome, <%= name %>!</h2>
<div class="nav">
    <a href="dashboard.jsp">← Back to Dashboard</a>
    <a href="logout.jsp">Logout</a>
</div>

<h2>Available Jobs</h2>

<%-- ✅ Status messages --%>
<%
    if ("applied".equals(status)) {
%>
    <div class="status success">✅ Job applied successfully!</div>
<%
    } else if ("duplicate".equals(status)) {
%>
    <div class="status warning">⚠️ You have already applied for this job.</div>
<%
    } else if ("error".equals(status)) {
%>
    <div class="status error">❌ Failed to apply for the job.</div>
<%
    }
%>

<%
    List<Map<String, String>> jobs = (List<Map<String, String>>) request.getAttribute("jobs");
    if (jobs != null && !jobs.isEmpty()) {
%>
    <table>
        <tr>
            <th>Title</th>
            <th>Company</th>
            <th>Location</th>
            <th>Salary</th>
            <th>Description</th>
            <th>Action</th>
        </tr>

        <% for (Map<String, String> job : jobs) { %>
            <tr>
                <td><%= job.get("title") %></td>
                <td><%= job.get("company") %></td>
                <td><%= job.get("location") %></td>
                <td>₹<%= job.get("salary") %></td>
                <td><%= job.get("description") %></td>
                <td>
                    <form action="ApplyServlet" method="post">
                        <input type="hidden" name="jobId" value="<%= job.get("id") %>"/>
                        <input type="submit" value="Apply"/>
                    </form>
                </td>
            </tr>
        <% } %>
    </table>
<%
    } else {
%>
    <p>No jobs available at the moment.</p>
<%
    }
%>

</body>
</html>
