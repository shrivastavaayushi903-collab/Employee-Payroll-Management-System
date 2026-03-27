<%@ page import="java.sql.*" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%
    String id = request.getParameter("id");
    
    if (id != null) {
        // MySQL connection details
        String url = "jdbc:mysql://localhost:3306/EmployeeDB2";
        String username = "root";
        String password = "abhi@11";

        try {
            // Establish connection
            Connection conn = DriverManager.getConnection(url, username, password);
            PreparedStatement stmt = conn.prepareStatement("DELETE FROM Employee WHERE id = ?");
            stmt.setInt(1, Integer.parseInt(id));
            int rowsAffected = stmt.executeUpdate();

            if (rowsAffected > 0) {
                response.sendRedirect("index.jsp");
            } else {
                out.println("Error: Employee could not be deleted.");
            }
        } catch (Exception e) {
            out.println("Error: " + e.getMessage());
        }
    }
%>
