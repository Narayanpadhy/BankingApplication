package com.achyuta.transaction;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

import com.achyuta.bean.UserBean;
import com.achyuta.connection.ConnectionProvider;
import com.achyuta.transaction_dao.TransactionDAO;
import com.achyuta.txn_bean.TransactionBean;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@SuppressWarnings("serial")
@WebServlet("/sendmoney")
public class SendMoneyServlet extends HttpServlet{

	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		
		HttpSession session = req.getSession(false);
		if(session==null) {
			 req.setAttribute("msg","Session Expired");
			req.getRequestDispatcher("index.jsp").forward(req, resp);
		}
		else {
			
			 UserBean userBean=(UserBean)  session.getAttribute("userdetails");
			 if(userBean == null) {
				 req.setAttribute("msg","User not Found");
				 req.getRequestDispatcher("index.jsp").forward(req, resp);
				 return;
			 }
			   String account_Number = userBean.getAccount_Number();
			   
			  String sendingAccount = req.getParameter("sendingmoneyaccount");
			  double sendingAmount = Double.parseDouble(req.getParameter("sendingmoney"));
			  if(sendingAmount<=0) {
				  req.setAttribute("msg", "Invalid amount");
				  req.getRequestDispatcher("SendMoney.jsp").forward(req, resp);
				  return;
			  }
			  String description = req.getParameter("description");
			  TransactionBean txn_bean = new TransactionBean();
//			  System.out.println(account_Number);
//			  System.out.println(sendingAmount);
//			  System.out.println(sendingAccount);
			  txn_bean.setSenderAccount(account_Number);
			  txn_bean.setAmount(sendingAmount);
			  
			  txn_bean.setReceiverAccount(sendingAccount);
			  txn_bean.setDescription(description);
			  txn_bean.setTxn_Type("TRANSFER");
			  txn_bean.setStatus("SUCCESS");
			   int transaction = new TransactionDAO().transaction(txn_bean);
			   if(transaction>0) {
				   if(transaction > 0) {
					    System.out.println("success");

					    // 🔥 Fetch updated balance from DB and update session
					    try(Connection con = ConnectionProvider.getConnection()) {
					        PreparedStatement pst = con.prepareStatement("select balance from bank_users where account_number=? or phone_number=?");
					        pst.setString(1, account_Number);
					        pst.setString(2, userBean.getPhone());
					        ResultSet rs = pst.executeQuery();
					        if(rs.next()) {
					            double updatedBalance = rs.getDouble("balance");
					            userBean.setBalance(updatedBalance);      // Update UserBean
					            session.setAttribute("userdetails", userBean);  // Save back to session
					        }
					    } catch (Exception e) { e.printStackTrace(); }

					    req.setAttribute("moneytransfer", "Money Transfer Successfully");
					    req.getRequestDispatcher("SendMoney.jsp").forward(req, resp);
					}
					else {
					    req.setAttribute("msg", "Money not Transfer Kindly check the amount and account number or phone number");
					    req.getRequestDispatcher("SendMoney.jsp").forward(req, resp);
					}
			   }
		}
	}
	
}
