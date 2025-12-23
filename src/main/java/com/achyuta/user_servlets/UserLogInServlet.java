package com.achyuta.user_servlets;

import java.io.IOException;
import java.net.URLEncoder;
import java.util.ArrayList;

import com.achyuta.bean.UserBean;
import com.achyuta.dao.UserLogInDAO;
import com.achyuta.transaction_dao.RecentTransactions;
import com.achyuta.txn_bean.TransactionBean;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.Cookie;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
@SuppressWarnings("serial")
@WebServlet("/login")
public class UserLogInServlet extends HttpServlet{

	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		String userName = req.getParameter("username");
		String password = req.getParameter("userpassword");
		UserBean checkUserAvailability = new UserLogInDAO().checkUser(userName.trim(), password.trim());
		if(checkUserAvailability==null) {
			
		req.setAttribute("msg", "Invalid Credential");
		req.getRequestDispatcher("index.jsp").forward(req, resp);
		
		}
		else {
			HttpSession session = req.getSession(true);
			session.setAttribute("userdetails", checkUserAvailability);
			   ArrayList<TransactionBean> recentTransactions = new RecentTransactions().recentTransactions(checkUserAvailability.getAccount_Number());
			   req.setAttribute("recent_txn", recentTransactions);
			req.getRequestDispatcher("Dashboard.jsp").forward(req, resp);
		}
	}
}
