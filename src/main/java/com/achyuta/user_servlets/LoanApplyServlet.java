package com.achyuta.user_servlets;

import java.io.IOException;

import com.achyuta.bean.UserBean;
import com.achyuta.loan_bean.LoanBean;
import com.achyuta.loan_dao.Loan_DAO;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@SuppressWarnings("serial")
@WebServlet("/loan")
public class LoanApplyServlet extends HttpServlet{

	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		HttpSession session = req.getSession(false);
		if(session==null) {
			req.setAttribute("msg","Session Expired kindly please Login");
			req.getRequestDispatcher("index.jsp").forward(req, resp);
			return;
		}
		double amountToLoan= Double.parseDouble(req.getParameter("loanamount"));
		String loanType = req.getParameter("selectloantype");
		int duration =Integer.parseInt( req.getParameter("description"));
	
		LoanBean bean = new LoanBean();
		UserBean user =(UserBean) session.getAttribute("userdetails");
		int user_Id = user.getUser_Id();
		bean.setCustomer_id(user_Id);
		bean.setLoan_type(loanType);
		bean.setAmount(amountToLoan);
		if(bean.getAmount()<=0) {
			req.setAttribute("notapproved","Invalid Amount !");
			req.getRequestDispatcher("ApplyLoan.jsp").forward(req, resp);
			return;
		}
		bean.setDuration(duration);
		if(bean.getDuration()<=0) {
			req.setAttribute("notapproved","Invalid Duration !");
			req.getRequestDispatcher("ApplyLoan.jsp").forward(req, resp);
			return;
		}
		bean.setStatus("Pending");
		int row = new Loan_DAO().insertIntoLoanTable(bean);
		if(row>0) {
			System.out.println("suc");
			req.setAttribute("loan","Loan Approved Successfully");
			req.getRequestDispatcher("ApplyLoan.jsp").forward(req, resp);
		}
		else {
			System.out.println("unsuc");
			req.setAttribute("notapproved","Loan can't Approved please try later");
			req.getRequestDispatcher("ApplyLoan.jsp").forward(req, resp);
		}
		
		
		  
		
	}
}
