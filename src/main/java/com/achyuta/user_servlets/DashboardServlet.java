package com.achyuta.user_servlets;

import java.io.IOException;
import java.util.ArrayList;

import com.achyuta.bean.UserBean;
import com.achyuta.transaction_dao.RecentTransactions;
import com.achyuta.txn_bean.TransactionBean;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/Dashboard")
public class DashboardServlet extends HttpServlet{

	@Override
	protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		HttpSession session = req.getSession(false);
		if(session == null) {
			req.setAttribute("msg","Session Expired Kindly please Login");
			req.getRequestDispatcher("index.jsp").forward(req, resp);
			return;
		}
		 UserBean user =(UserBean) session.getAttribute("userdetails");
		  ArrayList<TransactionBean> recentTransactions = new RecentTransactions().recentTransactions(user.getAccount_Number());
		  req.setAttribute("recent_txn", recentTransactions);
		  req.getRequestDispatcher("Dashboard.jsp").forward(req, resp);
	}
	

}
