<%@ page import="java.sql.*, java.io.*" %>
<%@ page session="true" %>
<%
    String username = (String) session.getAttribute("username");
    String newPassword = request.getParameter("newPassword");
    String confirmPassword = request.getParameter("confirmPassword");

    if (username == null || newPassword == null || !newPassword.equals(confirmPassword)) {
        out.println("<script>alert('Passwords do not match or are empty!'); history.back();</script>");
        return;
    }

    try {
        Class.forName("com.mysql.cj.jdbc.Driver");
        Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/EmployeeDB2", "root", "abhi@11");

        PreparedStatement pst = con.prepareStatement("UPDATE users SET password = ? WHERE username = ?");
        pst.setString(1, newPassword);
        pst.setString(2, username);

        int rows = pst.executeUpdate();

        if (rows > 0) {
            // Update credentials.txt
            String filePath = application.getRealPath("/") + "employee/credentials.txt";
            File file = new File(filePath);
            file.getParentFile().mkdirs();

            FileWriter fw = new FileWriter(file, true); // Append mode
            fw.write("Email: " + username + ", Password: " + newPassword + "\n");
            fw.close();

            out.println("<script>alert('Password updated successfully!'); window.location='edit-profile.jsp';</script>");
        } else {
            out.println("<script>alert('Password update failed!'); history.back();</script>");
        }

        con.close();
    } catch(Exception e) {
        out.println("<script>alert('Error: " + e.getMessage() + "'); history.back();</script>");
    }
%>
