package com.achyuta.transaction_dao;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import com.achyuta.connection.ConnectionProvider;
import com.achyuta.txn_bean.TransactionBean;
public class RecentTransactions {

	public ArrayList<TransactionBean> recentTransactions(String accountNumber){
		ArrayList<TransactionBean> recentList = new ArrayList<TransactionBean>();
		try {
			Connection con = ConnectionProvider.getConnection();
			PreparedStatement pstmt = con.prepareStatement("select * from bank_transactions where sender_account =? or receiver_account=? order by txn_date desc fetch first 5 row only");
			
			pstmt.setString(1, accountNumber);
			pstmt.setString(2, accountNumber);
			ResultSet rs = pstmt.executeQuery();
			//i am checking the first 5 recent txn
			while(rs.next()) {
				TransactionBean txn_recent = new TransactionBean();
				txn_recent.setSenderAccount(rs.getString(1));
				txn_recent.setReceiverAccount(rs.getString(2));
				txn_recent.setAmount(rs.getDouble(3));
				txn_recent.setTxn_Type(rs.getString(4));
				txn_recent.setDescription(rs.getString(5));
				txn_recent.setStatus(rs.getString(6));
				txn_recent.setTxn_date(rs.getDate(7));
				recentList.add(txn_recent);
				
			}
		}
		catch(Exception e) {
			e.toString();
			e.printStackTrace();
		}
		return recentList;
	}
}
