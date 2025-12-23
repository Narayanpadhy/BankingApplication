package com.achyuta.user_servlets;

import java.io.IOException;

import com.achyuta.dao.UpdatePasswordDAO;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/passwordupdate")
public class FogotPasswordServlet extends HttpServlet{

	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		HttpSession session = req.getSession(false);
		if(session==null) {
			req.getRequestDispatcher("index.jsp").forward(req, resp);
		}else {
		String userName = req.getParameter("username");
		String password = req.getParameter("newpassword");
		String confirmPassword = req.getParameter("confirmpassword");
		if(password.equals(confirmPassword)) {
			int row = new UpdatePasswordDAO().updatePassword(userName, password);
			if(row>0) {
				req.setAttribute("msg", "Password updated successfully\n please login");
				req.getRequestDispatcher("index.jsp").forward(req, resp);
			}
			else {
				req.getRequestDispatcher("forgetpassword.jsp").forward(req, resp);
			}
			return ;
			
		}
	}
}
}
