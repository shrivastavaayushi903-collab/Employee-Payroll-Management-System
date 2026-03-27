<%@ page import="java.sql.*" %>
<%@ page session="true" %>
<%@ page errorPage="error.jsp" %>
<%
    if (session.getAttribute("employee_id") == null) {
        response.sendRedirect("login.jsp");
        return;
    }

    int empId = (int) session.getAttribute("employee_id");
%>
<!DOCTYPE html>
<html>
<head>
    <title>My Profile</title>
    <style>
        body {
            font-family: 'Segoe UI', sans-serif;
            background: linear-gradient(135deg, #fdfcfb, #e2d1c3);
            margin: 0;
            padding: 0;
        }
        .profile-container {
            max-width: 800px;
            margin: 50px auto;
            background: rgba(255,255,255,0.95);
            border-radius: 20px;
            padding: 30px;
            box-shadow: 0 8px 20px rgba(0,0,0,0.1);
        }
        .logo {
            text-align: center;
            margin-bottom: 20px;
        }
        .logo img {
            max-height: 80px;
        }
        h2 {
            text-align: center;
            color: #2d3436;
            margin-bottom: 30px;
        }
        table {
            width: 100%;
            border-collapse: collapse;
            font-size: 1rem;
        }
        th, td {
            padding: 12px 15px;
            border-bottom: 1px solid #ddd;
            text-align: left;
        }
        th {
            background-color: #f2f2f2;
            color: #2d3436;
        }
        tr:hover {
            background-color: #f9f9f9;
        }
        .button-group {
            display: flex;
            justify-content: center;
            gap: 20px;
            margin-top: 30px;
        }
        .btn {
            background-color: #ff6a00;
            color: white;
            padding: 12px 24px;
            text-align: center;
            text-decoration: none;
            border-radius: 10px;
            transition: background-color 0.3s ease;
        }
        .btn:hover {
            background-color: #e95c00;
        }
    </style>
</head>
<body>
<div class="profile-container">
    <div class="logo">
        <img src="logo.png" alt="Company Logo">
    </div>
    <h2>Employee Profile</h2>
<%
    try {
        Class.forName("com.mysql.cj.jdbc.Driver");
        Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/EmployeeDB2", "root", "abhi@11");
        PreparedStatement pst = con.prepareStatement("SELECT * FROM Employee WHERE id = ?");
        pst.setInt(1, empId);
        ResultSet rs = pst.executeQuery();

        if (rs.next()) {
%>
        <table>
            <tr><th>Name</th><td><%= rs.getString("name") %></td></tr>
            <tr><th>Father's Name</th><td><%= rs.getString("father_name") %></td></tr>
            <tr><th>Date of Birth</th><td><%= rs.getDate("dob") %></td></tr>
            <tr><th>Email</th><td><%= rs.getString("email") %></td></tr>
            <tr><th>Phone</th><td><%= rs.getString("phone") %></td></tr>
            <tr><th>Address</th><td><%= rs.getString("address") %></td></tr>
            <tr><th>Designation</th><td><%= rs.getString("designation") %></td></tr>
            <tr><th>Date of Joining</th><td><%= rs.getDate("date_of_joining") %></td></tr>
            <tr><th>Basic Salary</th><td><%= rs.getDouble("basic_salary") %></td></tr>
            <tr><th>Allowance</th><td><%= rs.getDouble("allowance") %></td></tr>
        </table>
<%
        } else {
            out.println("<p style='color:red; text-align:center;'>Profile not found.</p>");
        }
        con.close();
    } catch(Exception e) {
        out.println("<p style='color:red; text-align:center;'>Error: " + e.getMessage() + "</p>");
    }
%>

    <div class="button-group">
        <a href="employee-dashboard.jsp" class="btn">Back to Dashboard</a>

        <a href="edit-profile.jsp" class="btn">Edit Profile</a>
        <a href="logout.jsp" class="btn">Logout</a>
    </div>
</div>
</body>
</html>
