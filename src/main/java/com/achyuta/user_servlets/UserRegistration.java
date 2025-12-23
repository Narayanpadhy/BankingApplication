package com.achyuta.user_servlets;

import java.io.IOException;
import java.sql.Date;

import com.achyuta.bean.UserBean;
import com.achyuta.dao.UserRegistrationDAO;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@SuppressWarnings("serial")
@WebServlet("/register")
public class UserRegistration extends HttpServlet{

	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		
				String fullName = req.getParameter("fullname");
				String email = req.getParameter("email");
				String userName = req.getParameter("username");
				String password = req.getParameter("password");
				String confirmPassword = req.getParameter("confirmpassword");
				if(password.equals(confirmPassword)) {
					
				
				String phone = req.getParameter("phone");
				UserBean userBean = new UserBean();
				userBean.setFull_Name(fullName);
				userBean.setEmail(email);
				userBean.setUserName(userName);
				userBean.setPassword(password);
				userBean.setPhone(phone);
				long generateAccountNumber = Math.round(Math.random()*1000000000);
				String accountNumber="GRMN"+generateAccountNumber;
				userBean.setAccount_Number(accountNumber);
				userBean.setBalance(15000.0);
				userBean.setCreated_at(new java.sql.Date(System.currentTimeMillis()));
				 int row = new UserRegistrationDAO().insertUserRecords(userBean);
				 if(row>0) {
					 System.out.println("Inserted");
					 req.setAttribute("msg", "User Registered successfully\nPlease Login");
					 req.getRequestDispatcher("index.jsp").forward(req, resp);
					 
					 
					 
				 }
				 else {
					 System.out.println("Not inserted");
					 req.getRequestDispatcher("Register.html").forward(req, resp);
				 }
			}
			
			else {
				
				req.getRequestDispatcher("Register.html").forward(req, resp);
			}
			}
		}
