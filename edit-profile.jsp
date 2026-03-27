<%@ page import="java.sql.*" %>
<%@ page session="true" %>
<%
    String username = (String) session.getAttribute("username");
    if (username == null) {
        response.sendRedirect("login.jsp");
        return;
    }

    Connection con = null;
    PreparedStatement pst = null;
    ResultSet rs = null;
    String name = "", fatherName = "", dob = "", email = "", phone = "", address = "", designation = "";

    try {
        Class.forName("com.mysql.cj.jdbc.Driver");
        con = DriverManager.getConnection("jdbc:mysql://localhost:3306/EmployeeDB2", "root", "abhi@11");
        pst = con.prepareStatement(
          "SELECT * FROM Employee e JOIN users u ON e.email = u.username WHERE u.username = ?"
        );
        pst.setString(1, username);
        rs = pst.executeQuery();
        if (rs.next()) {
            name = rs.getString("name");
            fatherName = rs.getString("father_name");
            dob = rs.getDate("dob").toString();
            email = rs.getString("email");
            phone = rs.getString("phone");
            address = rs.getString("address");
            designation = rs.getString("designation");
        } else {
            out.println("<script>alert('User not found!'); window.location='login.jsp';</script>");
        }
    } catch (Exception e) {
        out.println("<script>alert('Error fetching data: " + e.getMessage() + "'); history.back();</script>");
    }
%>
<!DOCTYPE html>
<html>
<head>
    <title>Edit Profile</title>
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <style>
        /* Base reset */
        * { box-sizing: border-box; }

        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background: linear-gradient(135deg, #e0eafc, #cfdef3);
            margin: 0; padding: 20px 0;
        }

        .container {
            width: 90%;
            max-width: 700px;
            margin: 0 auto;
            background: #fff;
            padding: 30px;
            border-radius: 12px;
            box-shadow: 0 8px 20px rgba(0, 0, 0, 0.1);
        }

        .logo {
            text-align: center;
            margin-bottom: 25px;
        }
        .logo img {
            height: 80px;
        }

        h2 {
            text-align: center;
            font-size: 26px;
            margin: 0 0 25px;
            background: linear-gradient(to right, #3498db, #9b59b6);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
        }

        form {
            margin: 0;
        }

        label {
            display: block;
            font-weight: 600;
            margin: 12px 0 6px;
            color: #444;
        }

        input[type="text"],
        input[type="email"],
        input[type="tel"],
        input[type="date"],
        input[type="password"],
        textarea {
            width: 100%;
            padding: 14px;
            border: 1px solid #ccc;
            border-radius: 8px;
            font-size: 15px;
            margin-bottom: 10px;
        }

        textarea { resize: vertical; min-height: 80px; }

        .button-row {
            display: flex;
            flex-wrap: wrap;
            gap: 12px;
            justify-content: space-between;
            margin-top: 20px;
        }

        .button-row input,
        .button-row button {
            flex: 1 1 calc(33% - 12px);
            padding: 12px;
            font-size: 15px;
            background: linear-gradient(to right, #3498db, #2ecc71);
            color: #fff;
            border: none;
            border-radius: 8px;
            cursor: pointer;
            transition: background 0.3s ease;
            text-align: center;
        }
        .button-row input:hover,
        .button-row button:hover {
            background: linear-gradient(to right, #2ecc71, #3498db);
        }

        #passwordForm {
            margin-top: 20px;
            display: none;
        }
        #passwordForm label {
            margin-top: 10px;
        }

        hr {
            margin: 30px 0 20px;
            border: none;
            height: 1px;
            background: #eee;
        }

        @media (max-width: 600px) {
            .button-row {
                flex-direction: column;
            }
            .button-row input,
            .button-row button {
                flex: 1 1 100%;
            }
        }
    </style>
</head>
<body>
<div class="container">
    <div class="logo">
        <img src="logo.png" alt="Logo">
    </div>

    <h2>Edit Profile</h2>
    <form action="update-profile.jsp" method="post">
        <label>Name</label>
        <input type="text" name="name" value="<%= name %>" required>

        <label>Father's Name</label>
        <input type="text" name="fatherName" value="<%= fatherName %>" required>

        <label>Date of Birth</label>
        <input type="date" name="dob" value="<%= dob %>" required>

        <label>Email</label>
        <input type="email" name="email" value="<%= email %>" required>

        <label>Phone</label>
        <input type="tel" name="phone" value="<%= phone %>" required>

        <label>Address</label>
        <textarea name="address" required><%= address %></textarea>

        <label>Designation</label>
        <input type="text" name="designation" value="<%= designation %>" required>

        <div class="button-row">
            <input type="submit" value="Update Profile">
            <button type="button" onclick="togglePasswordForm()">Change Password</button>
          
            <button type="button" onclick="window.location.href='employee_profile.jsp'">
                Back to Profile
            </button>
            
        </div>
    </form>

    <hr>

    <form id="passwordForm" action="update-password.jsp" method="post">
        <h2 style="font-size:22px;margin-bottom:15px;">Change Password</h2>
        <label>New Password</label>
        <input type="password" name="newPassword" required>
        <label>Confirm Password</label>
        <input type="password" name="confirmPassword" required>
        <div class="button-row" style="margin-top:10px;">
            <input type="submit" value="Update Password">
        </div>
    </form>
</div>

<script>
    function togglePasswordForm() {
        const f = document.getElementById('passwordForm');
        f.style.display = f.style.display === 'block' ? 'none' : 'block';
        if (f.style.display === 'block') {
            f.scrollIntoView({behavior:'smooth'});
        }
    }
</script>
</body>
</html>
