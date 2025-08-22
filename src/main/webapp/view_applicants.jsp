<%@ page import="java.util.List, com.jobportal.controller.Applicant" %>
<%@ page session="true" %>
<html>
<head>
    <title>View Applicants</title>
    <!-- Bootstrap CSS -->
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css">
    <style>
        body {
            background-color: #f8f9fa;
        }
        .container {
            margin-top: 50px;
        }
        h2 {
            text-align: center;
            margin-bottom: 30px;
            font-weight: bold;
            color: #343a40;
        }
        .table {
            background: white;
            border-radius: 10px;
            overflow: hidden;
            box-shadow: 0px 4px 12px rgba(0,0,0,0.1);
        }
        thead {
            background-color: #198754;
            color: white;
        }
        .btn-custom {
            display: block;
            margin: 25px auto;
            background-color: #198754;
            color: white;
            border-radius: 8px;
            padding: 10px 20px;
            transition: 0.3s;
            text-decoration: none;
        }
        .btn-custom:hover {
            background-color: #146c43;
            color: #fff;
        }
    </style>
</head>
<body>
    <div class="container">
        <h2>Applicants for this Job</h2>

        <table class="table table-bordered table-hover text-center">
            <thead>
                <tr>
                    <th>Applicant Name</th>
                    <th>Email</th>
                    <th>Applied On</th>
                </tr>
            </thead>
            <tbody>
                <%
                    List<Applicant> applicants = (List<Applicant>) request.getAttribute("applicants");
                    if (applicants != null && !applicants.isEmpty()) {
                        for (Applicant applicant : applicants) {
                %>
                    <tr>
                        <td><%= applicant.getName() %></td>
                        <td><%= applicant.getEmail() %></td>
                        <td><%= applicant.getAppliedAt() %></td>
                    </tr>
                <%
                        }
                    } else {
                %>
                    <tr>
                        <td colspan="3">No applicants for this job yet.</td>
                    </tr>
                <%
                    }
                %>
            </tbody>
        </table>

        <a href="RecruiterDashboard" class="btn btn-custom">Back to Dashboard</a>
    </div>
</body>
</html>
