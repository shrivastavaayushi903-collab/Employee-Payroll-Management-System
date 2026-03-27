<%@ page import="java.sql.*" %>
<%@ page session="true" %>
<%
    String username = (String) session.getAttribute("username");
    if (username == null) {
        response.sendRedirect("login.jsp");
        return;
    }

    String name = request.getParameter("name");
    String fatherName = request.getParameter("fatherName");
    String dob = request.getParameter("dob");
    String email = request.getParameter("email");
    String phone = request.getParameter("phone");
    String address = request.getParameter("address");
    String designation = request.getParameter("designation");

    try {
        Class.forName("com.mysql.cj.jdbc.Driver");
        Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/EmployeeDB2", "root", "abhi@11");

        PreparedStatement pst = con.prepareStatement("UPDATE Employee SET name=?, father_name=?, dob=?, phone=?, address=?, designation=? WHERE email=?");
        pst.setString(1, name);
        pst.setString(2, fatherName);
        pst.setString(3, dob);
        pst.setString(4, phone);
        pst.setString(5, address);
        pst.setString(6, designation);
        pst.setString(7, username);

        int rows = pst.executeUpdate();

        if (rows > 0) {
            out.println("<script>alert('Profile updated successfully!'); window.location='edit-profile.jsp';</script>");
        } else {
            out.println("<script>alert('Profile update failed!'); history.back();</script>");
        }

        con.close();
    } catch (Exception e) {
        out.println("<script>alert('Error: " + e.getMessage() + "'); history.back();</script>");
    }
%>
