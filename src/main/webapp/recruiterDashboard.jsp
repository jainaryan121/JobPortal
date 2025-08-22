<%@ page import="java.util.List, com.jobportal.controller.Job" %>
<%@ page session="true" %>
<html>
<head>
    <title>Recruiter Dashboard - Job Portal</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            margin: 0;
            padding: 0;
            background: #f4f6f8;
        }
        header {
            background: #0077b6;
            color: white;
            padding: 15px;
            text-align: center;
        }
        h2, h3 {
            margin: 10px;
        }
        .container {
            width: 90%;
            margin: 20px auto;
            background: white;
            padding: 20px;
            border-radius: 8px;
            box-shadow: 0px 2px 6px rgba(0,0,0,0.1);
        }
        table {
            width: 100%;
            border-collapse: collapse;
            margin-top: 15px;
        }
        table th, table td {
            padding: 12px;
            text-align: left;
            border-bottom: 1px solid #ddd;
        }
        table th {
            background: #0077b6;
            color: white;
        }
        table tr:hover {
            background: #f1f1f1;
        }
        .btn {
            display: inline-block;
            padding: 6px 12px;
            background: #0096c7;
            color: white;
            text-decoration: none;
            border-radius: 5px;
        }
        .btn:hover {
            background: #023e8a;
        }
        .logout {
            float: right;
            margin-top: -40px;
            margin-right: 20px;
        }
    </style>
</head>
<body>
    <header>
        <h2>Recruiter Dashboard</h2>
        <a href="logout.jsp" class="btn logout">Logout</a>
    </header>

    <div class="container">
        <h3>Welcome, <%= session.getAttribute("userName") %></h3>
        <h3>Your Posted Jobs</h3>

        <table>
            <tr>
                <th>Job Title</th>
                <th>Company</th>
                <th>Location</th>
                <th>Salary</th>
                <th>Total Applications</th>
                <th>Action</th>
            </tr>

            <%
                List<Job> jobs = (List<Job>) request.getAttribute("jobs");
                if (jobs != null && !jobs.isEmpty()) {
                    for (Job job : jobs) {
            %>
                <tr>
                    <td><%= job.getTitle() %></td>
                    <td><%= job.getCompany() %></td>
                    <td><%= job.getLocation() %></td>
                    <td><%= job.getSalary() %></td>
                    <td><%= job.getTotalApplications() %></td>
                    <td><a class="btn" href="ViewApplicants?jobId=<%= job.getId() %>">View Applicants</a></td>
                </tr>
            <%
                    }
                } else {
            %>
                <tr><td colspan="6" style="text-align:center;">No jobs posted yet.</td></tr>
            <%
                }
            %>
        </table>
    </div>
</body>
</html>
