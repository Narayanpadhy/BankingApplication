package com.achyuta.user_servlets;

import java.io.IOException;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
@WebServlet("/ProfileView")
public class UserProfileView extends HttpServlet {

	@Override
	protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		HttpSession session = req.getSession(false);
		if(session==null) {
			req.setAttribute("msg", "Session Expired Kindly please Login");
			req.getRequestDispatcher("index.jsp").forward(req, resp);
		}
		else {
			
			req.getRequestDispatcher("ViewProfile.jsp").forward(req, resp);
		}
	}
	
}
