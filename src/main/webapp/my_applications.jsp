<%@ page import="java.util.*" %>
<%@ page contentType="text/html; charset=UTF-8" %>

<html>
<head>
    <title>My Applications</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            margin: 30px;
            background-color: #f4f6f9;
        }
        h2 {
            text-align: center;
            color: #333;
        }
        table {
            width: 90%;
            margin: 20px auto;
            border-collapse: collapse;
            background: white;
            box-shadow: 0px 4px 8px rgba(0,0,0,0.1);
        }
        th, td {
            border: 1px solid #ddd;
            padding: 12px;
            text-align: center;
        }
        th {
            background-color: #007bff;
            color: white;
        }
        tr:nth-child(even) {
            background-color: #f9f9f9;
        }
        tr:hover {
            background-color: #eaf2ff;
        }
        .btn-back {
            display: inline-block;
            margin: 20px auto;
            padding: 10px 20px;
            background-color: #007bff;
            color: white;
            text-decoration: none;
            border-radius: 6px;
            transition: background 0.3s;
        }
        .btn-back:hover {
            background-color: #0056b3;
        }
        .no-app {
            text-align: center;
            font-size: 18px;
            color: #888;
            margin: 30px 0;
        }
    </style>
</head>
<body>

<h2>📌 My Job Applications</h2>

<table>
<tr>
    <th>Title</th>
    <th>Company</th>
    <th>Location</th>
    <th>Salary</th>
    <th>Description</th>
    <th>Applied On</th>
</tr>

<%
    List<Map<String, String>> apps = (List<Map<String, String>>) request.getAttribute("applications");
    if (apps != null && !apps.isEmpty()) {
        for (Map<String, String> job : apps) {
%>
<tr>
    <td><%= job.get("title") %></td>
    <td><%= job.get("company") %></td>
    <td><%= job.get("location") %></td>
    <td>₹<%= job.get("salary") %></td>
    <td><%= job.get("description") %></td>
    <td><%= job.get("applied_on") %></td>
</tr>
<%
        }
    } else {
%>
<tr>
    <td colspan="6" class="no-app">No job applications found.</td>
</tr>
<%
    }
%>

</table>

<div style="text-align:center;">
    <a href="dashboard.jsp" class="btn-back">← Back to Dashboard</a>
</div>

</body>
</html>
