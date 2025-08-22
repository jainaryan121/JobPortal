package com.jobportal.controller;

import java.io.IOException;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

import com.jobportal.util.DBConnection;

@WebServlet("/ViewApplicants")
public class ViewApplicantsServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("userName") == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        int jobId = Integer.parseInt(request.getParameter("jobId"));
        List<Applicant> applicants = new ArrayList<>();

        try {
            Connection conn = DBConnection.getConnection();

            // Corrected SQL query to remove resume_path
            String sql = "SELECT u.name, u.email, a.id, a.applied_on "
                    + "FROM job_applications a "
                    + "JOIN users u ON a.user_email = u.email "
                    + "WHERE a.job_id = ?";

            PreparedStatement ps = conn.prepareStatement(sql);
            ps.setInt(1, jobId);
            ResultSet rs = ps.executeQuery();

            while (rs.next()) {
                Applicant applicant = new Applicant();
                applicant.setId(rs.getInt("id"));
                applicant.setName(rs.getString("name"));
                applicant.setEmail(rs.getString("email"));
                applicant.setAppliedAt(rs.getTimestamp("applied_on"));
                applicants.add(applicant);
            }

            conn.close();

        } catch (Exception e) {
            e.printStackTrace();
        }

        request.setAttribute("applicants", applicants);
        request.getRequestDispatcher("view_applicants.jsp").forward(request, response);
    }
}