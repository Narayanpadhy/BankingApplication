package com.achyuta.user_servlets;

import java.io.IOException;

import com.achyuta.bean.UserBean;
import com.achyuta.dao.UserUpdataDAO;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/updateuser")
public class UpdateUserDetailsServlet extends HttpServlet{

	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		
		HttpSession session = req.getSession(false);
		if(session==null) {
			req.setAttribute("msg", "Session Expired Kindly please Login");
			req.getRequestDispatcher("index.jsp").forward(req, resp);
		}
		else {
			int user_ID =Integer.parseInt( req.getParameter("userid"));
			UserBean bean =(UserBean) session.getAttribute("userdetails");
			String fullName = req.getParameter("fullname");
			String email = req.getParameter("mail");
			String phone = req.getParameter("phone");
			bean.setUser_Id(user_ID);
			bean.setEmail(email);
			bean.setFull_Name(fullName);
			bean.setPhone(phone);
			int updateUserData = new UserUpdataDAO().updateUserData(bean);
			if(updateUserData>0) {
				req.setAttribute("updateprofile", "Profile Updated successfully");
				req.getRequestDispatcher("UpdateProfile.jsp").forward(req, resp);
			}
			else {
				req.setAttribute("updateprofiledenied","Profile cannot updated");
				req.getRequestDispatcher("UpdateProfile.jsp").forward(req, resp);
			}
		}
	}
}
