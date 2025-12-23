package com.achyuta.transaction_dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;

import com.achyuta.connection.ConnectionProvider;
import com.achyuta.txn_bean.TransactionBean;

public class TransactionsHistoryDAO {

	 ArrayList<TransactionBean> al = new ArrayList<>();
	public ArrayList<TransactionBean> viewTransactionHistory(String account_number){
	
		
		Connection con = null;
		try{
 con = ConnectionProvider.getConnection();
 PreparedStatement pstmt = con.prepareStatement("select sender_account,receiver_account,amount,txn_type,description,status,txn_date from bank_transactions where sender_account =? or receiver_account=?");
   pstmt.setString(1, account_number);
   pstmt.setString(2, account_number);
 ResultSet rs = pstmt.executeQuery();
			 while(rs.next()) {
				 TransactionBean txn_bean = new TransactionBean();
				 txn_bean.setSenderAccount(rs.getString(1));
				 txn_bean.setReceiverAccount(rs.getString(2));
				 txn_bean.setAmount(rs.getDouble(3));
				 txn_bean.setTxn_Type(rs.getString(4));
				 txn_bean.setDescription(rs.getString(5));
				 txn_bean.setStatus(rs.getString(6));
				 txn_bean.setTxn_date(rs.getDate(7));
				 al.add(txn_bean);
			 }
			 
		}
		catch(Exception e) {
			e.printStackTrace();
		}
		return al;
	}
}
