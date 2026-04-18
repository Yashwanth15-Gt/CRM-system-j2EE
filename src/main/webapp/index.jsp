<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>CRM Home</title>

<%@ include file="Navbar.jsp" %>

<style>
    * {
        margin: 0;
        padding: 0;
        box-sizing: border-box;
        font-family: 'Segoe UI', sans-serif;
    }

    body {
        min-height: 100vh;
        background: linear-gradient(120deg, #667eea, #764ba2, #6dd5ed);
    }

    .main {
        display: flex;
        justify-content: space-between;
        align-items: center;
        padding: 60px;
        color: white;
    }

    .left {
        width: 50%;
    }

    .left h1 {
        font-size: 40px;
        margin-bottom: 15px;
    }

    .left p {
        font-size: 18px;
        margin-bottom: 25px;
        opacity: 0.9;
    }

    .btn {
        padding: 12px 25px;
        border-radius: 25px;
        background: white;
        color: #333;
        font-weight: bold;
        text-decoration: none;
        transition: 0.3s;
    }

    .btn:hover {
        background: #f1f1f1;
        transform: translateY(-2px);
    }

    .right {
        width: 45%;
        display: flex;
        flex-wrap: wrap;
        gap: 20px;
        justify-content: center;
    }

    .card {
        width: 150px;
        height: 150px;
        background: white;
        border-radius: 15px;
        display: flex;
        justify-content: center;
        align-items: center;
        box-shadow: 0 8px 20px rgba(0,0,0,0.2);
        transition: 0.3s;
    }

    .card img {
        width: 80px;
        height: 80px;
    }

    .card:hover {
        transform: translateY(-10px) scale(1.05);
    }

</style>

</head>
<body>

<div class="main">

    <!-- LEFT CONTENT -->
    <div class="left">
        <h1>Welcome to CRM Application 🚀</h1>
        <p>
            Manage your customers, track interactions, and grow your business smarter
            with an easy-to-use dashboard.
        </p>

        <a href="Login.jsp" class="btn">Get Started</a>
    </div>

    <!-- RIGHT IMAGES -->
    <div class="right">

        <div class="card">
            <img src="https://cdn-icons-png.flaticon.com/512/2922/2922510.png" alt="Users">
        </div>

        <div class="card">
            <img src="https://cdn-icons-png.flaticon.com/512/3050/3050525.png" alt="Analytics">
        </div>

        <div class="card">
            <img src="https://cdn-icons-png.flaticon.com/512/906/906175.png" alt="Email">
        </div>

        <div class="card">
            <img src="https://cdn-icons-png.flaticon.com/512/1828/1828884.png" alt="Settings">
        </div>

    </div>

</div>

</body>
</html>