<%@ page import="java.sql.*" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%
    String id = request.getParameter("employee_id");
    String status = request.getParameter("status");

    // MySQL connection details
    String url = "jdbc:mysql://localhost:3306/EmployeeDB2";
    String username = "root";
    String password = "abhi@11";
    
    try {
        // Establish connection
        Connection conn = DriverManager.getConnection(url, username, password);
        PreparedStatement stmt = conn.prepareStatement("UPDATE Employee SET status = ? WHERE id = ?");
        stmt.setString(1, status);
        stmt.setInt(2, Integer.parseInt(id));
        stmt.executeUpdate();
        response.sendRedirect("empworking.jsp"); // Redirect to refresh the page
    } catch (SQLException e) {
        out.println("<p>Error: " + e.getMessage() + "</p>");
    }
%>
