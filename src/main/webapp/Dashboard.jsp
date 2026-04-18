<%@page import="com.crm.dto.User"%>
<%@page import="java.util.List"%>

<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Dashboard</title>

<style>
    * {
        margin: 0;
        padding: 0;
        box-sizing: border-box;
        font-family: 'Segoe UI', sans-serif;
    }

    body {
        background: linear-gradient(135deg, #eef2f3, #dfe9f3);
        padding: 20px;
    }

    .header {
        background: linear-gradient(135deg, #6a11cb, #2575fc);
        padding: 20px;
        border-radius: 12px;
        color: white;
        box-shadow: 0 5px 15px rgba(0,0,0,0.2);
        margin-bottom: 20px;
    }

    .header h1 {
        margin-bottom: 5px;
    }

    .container {
        background: #fff;
        padding: 25px;
        border-radius: 12px;
        box-shadow: 0 8px 20px rgba(0,0,0,0.1);
    }

    table {
        width: 100%;
        border-collapse: collapse;
        margin-top: 10px;
    }

    th {
        background: #2575fc;
        color: white;
        padding: 12px;
        text-transform: uppercase;
        font-size: 14px;
    }

    td {
        padding: 12px;
        text-align: center;
        color: #333;
    }

    tr:nth-child(even) {
        background: #f8f9fc;
    }

    tr:hover {
        background: #eef3ff;
        transition: 0.3s;
    }

    .btn {
        padding: 6px 12px;
        border-radius: 6px;
        text-decoration: none;
        font-size: 14px;
        margin: 2px;
        display: inline-block;
        transition: 0.3s;
    }

    .edit-btn {
        background: #28a745;
        color: white;
    }

    .edit-btn:hover {
        background: #218838;
    }

    .delete-btn {
        background: #dc3545;
        color: white;
    }

    .delete-btn:hover {
        background: #c82333;
    }

    .title {
        margin-bottom: 15px;
        color: #333;
        font-size: 22px;
        font-weight: 600;
    }
</style>

<%@ include file="Navbar.jsp" %>
</head>
<body>

<%
    User user = (User) session.getAttribute("us");
    if(user == null){
        request.setAttribute("error","please login first");
        request.getRequestDispatcher("Login.jsp").forward(request,response);
        return;
    }
%>

<div class="header">
    <h1>Welcome, <%= user.getUserName() %> 👋</h1>
    <p>Your Dashboard Overview</p>
</div>

<div class="container">
    <div class="title">All User Details</div>

    <table>
        <tr>
            <th>ID</th>
            <th>NAME</th>
            <th>EMAIL</th>
            <th>ROLE</th>
            <th>ACTION</th>
        </tr>

        <%
            List<User> ulist = (List<User>) request.getAttribute("userlist");
            for (User usr : ulist) {
        %>
        <tr>
            <td><%= usr.getUserId() %></td>
            <td><%= usr.getUserName() %></td>
            <td><%= usr.getEmail() %></td>
            <td><%= usr.getRole() %></td>
            <td>
                <a class="btn edit-btn" href="Edit?uid=<%= usr.getUserId() %>">Edit</a>
                <a class="btn delete-btn" href="Delete?uid=<%= usr.getUserId()%>">Delete</a>
            </td>
        </tr>
        <%
            }
        %>
    </table>
</div>

</body>
</html>