<%@page import="com.crm.dto.User"%>
<%
    User existingUser = (User) request.getAttribute("euser");
    if (existingUser == null) {
        response.sendRedirect("Dashboard.jsp");
        return;
    }
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Edit User</title>

<style>
    * {
        margin: 0;
        padding: 0;
        box-sizing: border-box;
        font-family: 'Segoe UI', sans-serif;
    }

    body {
        height: 100vh;
        display: flex;
        justify-content: center;
        align-items: center;
        background: linear-gradient(135deg, #6a11cb, #2575fc);
    }

    .container {
        background: #fff;
        padding: 35px;
        width: 350px;
        border-radius: 15px;
        box-shadow: 0 10px 30px rgba(0,0,0,0.2);
        animation: fadeIn 0.8s ease-in-out;
    }

    h1 {
        text-align: center;
        margin-bottom: 20px;
        color: #333;
    }

    label {
        font-weight: 600;
        font-size: 14px;
        color: #555;
        display: block;
        margin-bottom: 5px;
    }

    input {
        width: 100%;
        padding: 10px;
        margin-bottom: 15px;
        border-radius: 8px;
        border: 1px solid #ccc;
        outline: none;
        transition: 0.3s;
    }

    input:focus {
        border-color: #2575fc;
        box-shadow: 0 0 8px rgba(37,117,252,0.3);
    }

    input[type="submit"] {
        background: linear-gradient(135deg, #6a11cb, #2575fc);
        color: white;
        font-weight: bold;
        border: none;
        cursor: pointer;
        transition: 0.3s;
    }

    input[type="submit"]:hover {
        transform: translateY(-2px);
        box-shadow: 0 8px 15px rgba(0,0,0,0.2);
    }

    @keyframes fadeIn {
        from {
            opacity: 0;
            transform: translateY(20px);
        }
        to {
            opacity: 1;
            transform: translateY(0);
        }
    }
</style>

</head>
<body>

<div class="container">
    <form action="Update" method="post">
        <h1>Edit User</h1>

        <input type="hidden" name="uid" value="<%= existingUser.getUserId() %>">

        <label>User Name</label>
        <input type="text" name="uname" value="<%= existingUser.getUserName() %>" required>

        <label>Email</label>
        <input type="email" name="email" value="<%= existingUser.getEmail() %>" required>

        <label>Password</label>
        <input type="password" name="pass" value="<%= existingUser.getPassword() %>" required>

        <label>Role</label>
        <input type="text" name="role" value="<%= existingUser.getRole() %>" required>

        <input type="submit" value="Update User">
    </form>
</div>

</body>
</html>