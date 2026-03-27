<%@ page import="java.sql.*" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <title>Employee Status</title>
    <style>
        table {
            width: 100%;
            border-collapse: collapse;
        }
        table, th, td {
            border: 1px solid black;
        }
        th, td {
            padding: 8px;
            text-align: center;
        }
        select {
            width: 150px;
            padding: 5px;
        }
        button {
            padding: 5px 10px;
            background-color: red;
            color: white;
            border: none;
            cursor: pointer;
        }
        button:hover {
            background-color: darkred;
        }
    </style>
</head>
<body>
    <h2>Employee Status</h2>
    <table>
        <tr>
            <th>Name</th>
            <th>Status</th>
            <th>Designation</th> <!-- Added Designation Column -->
            <th>Actions</th>
        </tr>
        <%
            // MySQL connection details
            String url = "jdbc:mysql://localhost:3306/EmployeeDB2";
            String username = "root";
            String password = "abhi@11";
            
            try {
                // Establish connection
                Connection conn = DriverManager.getConnection(url, username, password);
                Statement stmt = conn.createStatement();
                ResultSet rs = stmt.executeQuery("SELECT * FROM Employee");

                // Iterate through the result set and display data
                while (rs.next()) {
        %>
            <tr>
                <td><%= rs.getString("name") %></td>
                <td>
                    <form action="updateEmployeeStatus.jsp" method="POST">
                        <input type="hidden" name="employee_id" value="<%= rs.getInt("id") %>">
                        <select name="status">
                            <option value="Active" <%= rs.getString("status").equals("Active") ? "selected" : "" %>>Active</option>
                            <option value="On Leave" <%= rs.getString("status").equals("On Leave") ? "selected" : "" %>>On Leave</option>
                            <option value="Pending" <%= rs.getString("status").equals("Pending") ? "selected" : "" %>>Pending</option>
                        </select>
                        <button type="submit">Update</button>
                    </form>
                </td>
                <td><%= rs.getString("designation") %></td> <!-- Displaying Designation -->
                <td>
                    <button onclick="deleteRow(<%= rs.getInt("id") %>)">Delete</button>
                </td>
            </tr>
        <%
                }
            } catch (Exception e) {
                out.println("Error: " + e.getMessage());
            }
        %>
    </table>

    <script>
        function deleteRow(id) {
            if (confirm("Are you sure you want to delete this employee?")) {
                window.location.href = "deleteEmployee.jsp?id=" + id;
            }
        }
    </script>
</body>
</html>
