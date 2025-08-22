package com.jobportal.controller;

import java.io.IOException;
import java.sql.*;
import javax.servlet.*;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

import com.jobportal.util.DBConnection;

@WebServlet("/ApplyServlet")
public class ApplyServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String jobId = request.getParameter("jobId");
        HttpSession session = request.getSession(false);  // Prevent creating new session

        // ✅ Check if user is logged in
        String userEmail = (String) session.getAttribute("userEmail");
        if (userEmail == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        try {
            Connection conn = DBConnection.getConnection();

            // ✅ Check if already applied
            PreparedStatement checkStmt = conn.prepareStatement(
                "SELECT COUNT(*) FROM job_applications WHERE job_id = ? AND user_email = ?"
            );
            checkStmt.setInt(1, Integer.parseInt(jobId));
            checkStmt.setString(2, userEmail);

            ResultSet rs = checkStmt.executeQuery();
            rs.next();
            int count = rs.getInt(1);

            if (count > 0) {
                // ⚠️ Already applied
                response.sendRedirect("JobListServlet?status=duplicate");
            } else {
                // ✅ Not applied before, insert
                PreparedStatement ps = conn.prepareStatement(
                    "INSERT INTO job_applications (job_id, user_email) VALUES (?, ?)"
                );
                ps.setInt(1, Integer.parseInt(jobId));
                ps.setString(2, userEmail);
                ps.executeUpdate();

                response.sendRedirect("JobListServlet?status=applied");
            }

            conn.close();

        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("JobListServlet?status=error");
        }
    }
}
