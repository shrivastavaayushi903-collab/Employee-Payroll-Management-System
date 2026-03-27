<%@ page import="java.sql.*" %>
<%
    String empid = request.getParameter("empid");
    String date = request.getParameter("date");
    String status = request.getParameter("status");

    try {
        Class.forName("com.mysql.cj.jdbc.Driver");
        Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/EmployeeDB2", "root", "abhi@11");

        // Check if attendance for the selected employee and date already exists
        String checkQuery = "SELECT * FROM attendance WHERE employee_id = ? AND date = ?";
        PreparedStatement checkStmt = con.prepareStatement(checkQuery);
        checkStmt.setString(1, empid);
        checkStmt.setString(2, date);
        ResultSet rs = checkStmt.executeQuery();

        if (rs.next()) {
            // Attendance already recorded for today
            out.println("<script>alert('Your attendance for today has already been recorded. No further action is required.'); window.location='attendance.jsp';</script>");
        } else {
            // Insert new attendance record
            PreparedStatement pst = con.prepareStatement("INSERT INTO attendance(employee_id, date, status) VALUES (?, ?, ?)");
            pst.setString(1, empid);
            pst.setString(2, date);
            pst.setString(3, status);

            int row = pst.executeUpdate();
            if (row > 0) {
                out.println("<script>alert('Attendance saved successfully'); window.location='attendance.jsp';</script>");
            } else {
                out.println("<script>alert('Failed to save attendance'); window.location='attendance.jsp';</script>");
            }
        }

        con.close();
    } catch (Exception e) {
        out.println("<script>alert('Error: " + e.getMessage() + "');</script>");
    }
%>
