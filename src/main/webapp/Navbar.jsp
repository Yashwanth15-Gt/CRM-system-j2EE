<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<style>
    * {
        margin: 0;
        padding: 0;
        box-sizing: border-box;
        font-family: 'Segoe UI', sans-serif;
    }

    .navbar {
        display: flex;
        justify-content: space-between;
        align-items: center;
        padding: 12px 40px;
        background: linear-gradient(135deg, #6a11cb, #2575fc);
        color: white;
        position: sticky;
        top: 0;
        z-index: 1000;
        box-shadow: 0 4px 10px rgba(0,0,0,0.2);
    }

    .logo {
        display: flex;
        align-items: center;
        gap: 10px;
    }

    .logo img {
        height: 40px;
        width: 40px;
        border-radius: 8px;
        object-fit: cover;
    }

    .logo span {
        font-size: 20px;
        font-weight: bold;
    }

    .nav-links {
        display: flex;
        align-items: center;
    }

    .nav-links a {
        color: white;
        text-decoration: none;
        margin: 0 12px;
        font-size: 15px;
        position: relative;
        transition: 0.3s;
    }

    .nav-links a::after {
        content: "";
        position: absolute;
        width: 0%;
        height: 2px;
        background: white;
        left: 0;
        bottom: -5px;
        transition: 0.3s;
    }

    .nav-links a:hover::after {
        width: 100%;
    }

    .nav-links a:hover {
        opacity: 0.85;
    }
</style>

<div class="navbar">

    <div class="logo">
        <img src="https://www.superoffice.co.uk/globalassets/home-com-website/resources/articles/visuals/crm-overview.jpg">
        <span>CRM System</span>
    </div>

    <div class="nav-links">
        <a href="index.jsp">Home</a>
        <a href="Dashboard">Dashboard</a>
        <a href="Register.jsp">Register</a>
        <a href="Login.jsp">Login</a>
        <a href="Logout">Logout</a>
    </div>

</div>