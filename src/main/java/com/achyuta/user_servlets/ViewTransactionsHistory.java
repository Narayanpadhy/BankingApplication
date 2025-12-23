package com.achyuta.user_servlets;

import java.io.IOException;
import java.util.ArrayList;

import com.achyuta.bean.UserBean;
import com.achyuta.transaction_dao.TransactionsHistoryDAO;
import com.achyuta.txn_bean.TransactionBean;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/transactions")
public class ViewTransactionsHistory extends HttpServlet {

	private static final long serialVersionUID = 1L;

	@Override
	protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		
		HttpSession session = req.getSession(false);
		
		if(session==null) {
			req.setAttribute("msg","Session Expired Kindly please Login");
			req.getRequestDispatcher("index.jsp").forward(req, resp);
		}
		else {
			  UserBean user= (UserBean)session.getAttribute("userdetails");
			
			ArrayList<TransactionBean> viewTransactionHistory = new TransactionsHistoryDAO().viewTransactionHistory(user.getAccount_Number());
			if(viewTransactionHistory==null) {
				req.setAttribute("norecords","No Trnsaction History Available");
				req.getRequestDispatcher("ViewTransactions.jsp").forward(req, resp);
			}
			else {
				session.setAttribute("transactionshistory", viewTransactionHistory);
				req.getRequestDispatcher("ViewTransactions.jsp").forward(req, resp);
			}
		}
	}
}
