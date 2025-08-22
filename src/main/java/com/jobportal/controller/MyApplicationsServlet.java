package com.jobportal.controller;

import java.io.IOException;
import java.sql.*;
import java.util.*;
import javax.servlet.*;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

import com.jobportal.util.DBConnection;

@WebServlet("/MyApplicationsServlet")
public class MyApplicationsServlet extends HttpServlet {
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);
        String userEmail = (String) session.getAttribute("userEmail");

        if (userEmail == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        List<Map<String, String>> applications = new ArrayList<>();

        try {
            Connection conn = DBConnection.getConnection();
            PreparedStatement ps = conn.prepareStatement(
                "SELECT j.title, j.company, j.location, j.salary, j.description, a.applied_on " +
                "FROM job_applications a " +
                "JOIN jobs j ON a.job_id = j.id " + 
                "WHERE a.user_email = ?"
            );
            ps.setString(1, userEmail);

            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                Map<String, String> job = new HashMap<>();
                job.put("title", rs.getString("title"));
                job.put("company", rs.getString("company"));
                job.put("location", rs.getString("location"));
                job.put("salary", rs.getString("salary"));
                job.put("description", rs.getString("description"));
                job.put("applied_on", rs.getString("applied_on"));
                applications.add(job);
            }

            conn.close();
        } catch (Exception e) {
            e.printStackTrace();
        }

        request.setAttribute("applications", applications);
        RequestDispatcher rd = request.getRequestDispatcher("my_applications.jsp");
        rd.forward(request, response);
    }
}
