<%@page import="java.sql.*"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
    <title>All Profiles</title>
    <link rel="stylesheet" href="styles.css">
</head>
<body>

<h2>All Student Profiles</h2>
<form method="get" action="viewProfiles.jsp">
    <input type="text" name="keyword" placeholder="Search by Student ID or Name">
    <input type="submit" value="Search">
</form>
<br>

<table border="1" cellpadding="8">
    <tr>
        <th>Student ID</th>
        <th>Name</th>
        <th>Career</th>
        <th>Interest</th>
        <th>Program</th>
        <th>Email</th>
    </tr>

<%
    try {
        Class.forName("com.mysql.cj.jdbc.Driver");
        Connection conn = DriverManager.getConnection(
            "jdbc:mysql://localhost:3306/student_profiles", "root", "");

       String keyword = request.getParameter("keyword");

String sql;
PreparedStatement ps;

if (keyword != null && !keyword.trim().isEmpty()) {
    sql = "SELECT * FROM profiles WHERE student_id LIKE ? OR name LIKE ?";
    ps = conn.prepareStatement(sql);
    ps.setString(1, "%" + keyword + "%");
    ps.setString(2, "%" + keyword + "%");
} else {
    sql = "SELECT * FROM profiles";
    ps = conn.prepareStatement(sql);
}

ResultSet rs = ps.executeQuery();

        while (rs.next()) {
%>
    <tr>
        <td><%= rs.getString("student_id") %></td>
        <td><%= rs.getString("name") %></td>
        <td><%= rs.getString("career") %></td>
        <td><%= rs.getString("interest") %></td>
        <td><%= rs.getString("program") %></td>
        <td><%= rs.getString("email") %></td>
    </tr>
<%
        }
        conn.close();
    } catch (Exception e) {
        out.println("Error: " + e.getMessage());
    }
%>

</table>

<br>
<a href="profileForm.jsp">Add New Profile</a>

</body>
</html>
