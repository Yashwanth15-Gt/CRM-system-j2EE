<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Login</title>

<style>
body {
  font-family: 'Segoe UI', Tahoma, sans-serif;
  background: linear-gradient(135deg, #6a11cb, #2575fc);
  display: flex;
  justify-content: center;
  align-items: center;
  height: 100vh;
  margin: 0;
}

.login-container {
  background: #fff;
  padding: 40px 35px;
  border-radius: 14px;
  box-shadow: 0 15px 35px rgba(0,0,0,0.25);
  width: 320px;
  text-align: center;
  animation: slideUp 0.8s ease;
}

@keyframes slideUp {
  from {
    transform: translateY(30px);
    opacity: 0;
  }
  to {
    transform: translateY(0);
    opacity: 1;
  }
}

.login-container h2 {
  margin-bottom: 25px;
  color: #333;
}

.login-container input {
  width: 100%;
  padding: 12px 14px;
  margin: 12px 0;
  border: 1px solid #ccc;
  border-radius: 8px;
  font-size: 14px;
  transition: 0.3s;
}

.login-container input:focus {
  border-color: #2575fc;
  outline: none;
  box-shadow: 0 0 6px rgba(37,117,252,0.6);
}

.login-container button {
  width: 100%;
  padding: 12px;
  margin-top: 15px;
  background: linear-gradient(to right, #2575fc, #6a11cb);
  color: #fff;
  border: none;
  border-radius: 8px;
  cursor: pointer;
  font-size: 16px;
  transition: transform 0.2s, box-shadow 0.2s;
}

.login-container button:hover {
  transform: translateY(-2px);
  box-shadow: 0 8px 20px rgba(0,0,0,0.25);
}

.login-container p {
  margin-top: 18px;
  font-size: 14px;
}

.login-container a {
  color: #2575fc;
  text-decoration: none;
  font-weight: 500;
}

.login-container a:hover {
  text-decoration: underline;
}
</style>

</head>
<body>

<div class="login-container">
  <h2>Login</h2>

  <form action="Login" method="post">
    <input type="email" name="email" placeholder="Email" required name="email">
    <input type="password" name="pass" placeholder="Password" required name="pass">
    <button type="submit">Login</button>
  </form>

  <p>Forgot your password? <a href="#">Click here</a></p>
</div>

</body>
</html>
