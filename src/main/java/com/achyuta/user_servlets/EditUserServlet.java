package com.achyuta.user_servlets;

import java.io.IOException;

import com.achyuta.bean.UserBean;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/edit")
public class EditUserServlet extends HttpServlet{

	@Override
	protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
	
		HttpSession session = req.getSession(false);
		if(session == null) {
			req.setAttribute("msg","Session Expired Kindly please login");
			req.getRequestDispatcher("index.jsp").forward(req, resp);
		}
		else {
			UserBean userDetails =(UserBean) session.getAttribute("userdetails");
			if(userDetails==null) {
				req.setAttribute("invalidmsg", "No user Found in this user ID");
				req.getRequestDispatcher("Error.jsp").forward(req, resp);
				return;
			}
			
			req.setAttribute("userDetailsToUpdate", userDetails);
			req.getRequestDispatcher("UpdateUser.jsp").forward(req, resp);
			
		}
	}
	
}
