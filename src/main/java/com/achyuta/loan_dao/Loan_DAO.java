package com.achyuta.loan_dao;

import java.sql.Connection;
import java.sql.PreparedStatement;

import java.sql.SQLException;

import com.achyuta.connection.ConnectionProvider;
import com.achyuta.loan_bean.LoanBean;

public class Loan_DAO {

	public int insertIntoLoanTable(LoanBean bean) {
		int result=0;
		PreparedStatement pstmt = null;
		Connection con =null;
		
		try {
			
			 con = ConnectionProvider.getConnection();
//			PreparedStatement checkingUser = con.prepareStatement("select * from bank_users where user_id=?");
//			checkingUser.setInt(1,bean.getCustomer_id());
//			ResultSet rs = checkingUser.executeQuery();
//			if(!rs.next()) {
//				System.out.println("User not found ");
//				return 0;
//			}
		     pstmt = con.prepareStatement("insert into loans (loan_id,customer_id,loan_type,amount,duration,status,apply_date) values (loans_seq.nextVal,?,?,?,?,?,sysdate)");
		    
		    pstmt.setInt(1, bean.getCustomer_id());
		    pstmt.setString(2,bean.getLoan_type());
		    pstmt.setDouble(3, bean.getAmount());
		    pstmt.setInt(4, bean.getDuration());
		   pstmt.setString(5, bean.getStatus());
		    result = pstmt.executeUpdate();
		    
		}
		catch(Exception e) {
			e.printStackTrace();
		}
		finally {
		
		}
		return result;
	}
}
