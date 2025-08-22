<%@ page language="java" contentType="text/html; charset=UTF-8"%>
<%
    session.invalidate();  // End the session
    response.sendRedirect("login.jsp");  // Redirect to login
%>
