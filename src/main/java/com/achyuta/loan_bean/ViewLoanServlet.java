package com.achyuta.loan_bean;

import java.io.IOException;
import java.util.ArrayList;

import com.achyuta.bean.UserBean;
import com.achyuta.loan_dao.ViweLoanDAO;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/viewloan")
public class ViewLoanServlet extends HttpServlet {

	@Override
	protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
	   HttpSession session = req.getSession(false);
	   if(session==null) {
			req.setAttribute("msg", "Session Expired Kindly please Login");
			req.getRequestDispatcher("index.jsp").forward(req, resp);
			return;
	   }
	   UserBean user =(UserBean) session.getAttribute("userdetails");
	     ArrayList<LoanBean> loanDetails = new ViweLoanDAO().getLoanDetails(user.getUser_Id());
	     if(loanDetails==null) {
	    	 req.setAttribute("loanlist", "No loan record is available");
	    	 req.getRequestDispatcher("ViewLoan.jsp").forward(req, resp);
	    	 return;
	     }
	     req.setAttribute("loanlist", loanDetails);
	     req.getRequestDispatcher("ViewLoan.jsp").forward(req, resp);
	}
}
