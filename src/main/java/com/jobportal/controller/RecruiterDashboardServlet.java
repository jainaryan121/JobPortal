package com.jobportal.controller;

import java.io.IOException;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

import com.jobportal.util.DBConnection;

@WebServlet("/RecruiterDashboard")
public class RecruiterDashboardServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("userEmail") == null) {
            response.sendRedirect("login.jsp"); // agar login nahi hai toh redirect
            return;
        }

        String recruiterName = (String) session.getAttribute("userName");
        List<Job> jobs = new ArrayList<>();

        try {
            Connection conn = DBConnection.getConnection();

            String sql = "SELECT j.id, j.title, j.company, j.location, j.salary, j.description, "
                    + "COUNT(a.id) AS total_applications "
                    + "FROM jobs j LEFT JOIN job_applications a ON j.id = a.job_id "
                    + "WHERE j.posted_by = ? "
                    + "GROUP BY j.id, j.title, j.company, j.location, j.salary, j.description "
                    + "ORDER BY j.id DESC";

            PreparedStatement ps = conn.prepareStatement(sql);
            ps.setString(1, recruiterName);
            ResultSet rs = ps.executeQuery();

            while (rs.next()) {
                Job job = new Job();
                job.setId(rs.getInt("id"));
                job.setTitle(rs.getString("title"));
                job.setCompany(rs.getString("company"));
                job.setLocation(rs.getString("location"));
                job.setSalary(rs.getDouble("salary"));
                job.setDescription(rs.getString("description"));
                job.setTotalApplications(rs.getInt("total_applications"));
                jobs.add(job);
            }

            conn.close();

        } catch (Exception e) {
            e.printStackTrace();
        }

        // jobs ko JSP bhej do
        request.setAttribute("jobs", jobs);
        request.getRequestDispatcher("recruiterDashboard.jsp").forward(request, response);
    }
}
