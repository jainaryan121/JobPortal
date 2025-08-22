package com.jobportal.controller;

import java.io.IOException;
import java.sql.*;
import java.util.*;
import javax.servlet.*;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

import com.jobportal.util.DBConnection;

@WebServlet("/JobListServlet")
public class JobListServlet extends HttpServlet {
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        List<Map<String, String>> jobs = new ArrayList<>();
        
        try {
            Connection conn = DBConnection.getConnection();
            Statement stmt = conn.createStatement();
            ResultSet rs = stmt.executeQuery("SELECT * FROM jobs");

            while (rs.next()) {
                Map<String, String> job = new HashMap<>();
                job.put("id", rs.getString("id"));
                job.put("title", rs.getString("title"));
                job.put("company", rs.getString("company"));
                job.put("location", rs.getString("location"));
                job.put("salary", rs.getString("salary"));
                job.put("description", rs.getString("description"));
                jobs.add(job);
            }

            conn.close();
        } catch (Exception e) {
            e.printStackTrace();
        }

        request.setAttribute("jobs", jobs);
        RequestDispatcher rd = request.getRequestDispatcher("jobs.jsp");
        rd.forward(request, response);
    }
}
