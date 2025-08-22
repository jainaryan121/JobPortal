package com.jobportal.controller;

import java.io.*;
import java.sql.*;
import javax.servlet.*;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import com.jobportal.util.DBConnection;

@WebServlet("/PostJobServlet")
public class JobPostServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String title = request.getParameter("title");
        String company = request.getParameter("company");
        String location = request.getParameter("location");
        String salaryStr = request.getParameter("salary");
        String description = request.getParameter("description");

        HttpSession session = request.getSession(false);
        String postedBy = (String) session.getAttribute("userName"); // recruiter name/email

        try {
            Connection conn = DBConnection.getConnection();

            String query = "INSERT INTO jobs (title, company, location, salary, description, posted_by) " +
                           "VALUES (?, ?, ?, ?, ?, ?)";

            PreparedStatement ps = conn.prepareStatement(query);
            ps.setString(1, title);
            ps.setString(2, company);
            ps.setString(3, location);
            ps.setDouble(4, Double.parseDouble(salaryStr));
            ps.setString(5, description);
            ps.setString(6, postedBy);

            int rows = ps.executeUpdate();

            if (rows > 0) {
                response.sendRedirect("dashboard.jsp");
            } else {
                response.getWriter().println("Job not posted. Try again.");
            }

            conn.close();
        } catch (Exception e) {
            e.printStackTrace();
            response.getWriter().println("Error: " + e.getMessage());
        }
    }
}
