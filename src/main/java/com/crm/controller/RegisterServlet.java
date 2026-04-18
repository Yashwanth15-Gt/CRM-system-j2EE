package com.crm.controller;


import java.io.IOException;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import com.crm.dao.UserDAO;
import com.crm.dao.UserDAOImpl;
import com.crm.dto.User;

@WebServlet("/Register")
public class RegisterServlet extends HttpServlet{

	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException,IOException {
		int userId=Integer.parseInt(req.getParameter("uid"));
		String userName=req.getParameter("uname");
		String email=req.getParameter("email");
		String password=req.getParameter("pass");
		User user=new User(userId,userName,email,password,"CUSTOMER");
		UserDAO udao=new UserDAOImpl();
		boolean isRegistered = udao.registerUser(user);
		if(isRegistered) {
			resp.sendRedirect("Login.jsp");
		}else {
			resp.sendRedirect("Register.jsp");		
			}
		
	}
	
         
}
