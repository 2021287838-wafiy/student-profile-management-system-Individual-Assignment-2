<%@page import="model.ProfileBean"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>

<%
    ProfileBean p = (ProfileBean) request.getAttribute("profile");
%>

<!DOCTYPE html>
<html>
<head>
    <title>Profile Saved</title>
    <link rel="stylesheet" href="styles.css">
</head>
<body>

<h2>Profile Saved Successfully</h2>

<table border="1" cellpadding="8">
    <tr>
        <th>Student ID</th>
        <td><%= p.getStudentId() %></td>
    </tr>
    <tr>
        <th>Name</th>
        <td><%= p.getName() %></td>
    </tr>
    <tr>
        <th>Career</th>
        <td><%= p.getCareer() %></td>
    </tr>
    <tr>
        <th>Interest</th>
        <td><%= p.getInterest() %></td>
    </tr>
    <tr>
        <th>Program</th>
        <td><%= p.getProgram() %></td>
    </tr>
    <tr>
        <th>Email</th>
        <td><%= p.getEmail() %></td>
    </tr>
</table>

<br>
<a href="profileForm.jsp">Add New Profile</a> |
<a href="viewProfiles.jsp">View All Profiles</a>

</body>
</html>
