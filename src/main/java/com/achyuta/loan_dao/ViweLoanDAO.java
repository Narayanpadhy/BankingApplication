package com.achyuta.loan_dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;

import com.achyuta.connection.ConnectionProvider;
import com.achyuta.loan_bean.LoanBean;

public class ViweLoanDAO {

	private ArrayList<LoanBean> al = new ArrayList<LoanBean>();
	public ArrayList<LoanBean> getLoanDetails(int customer_id) {
		try {
			Connection con = ConnectionProvider.getConnection();
			PreparedStatement pstmt = con.prepareStatement("select * from loans where customer_id=?");
			pstmt.setInt(1, customer_id);
			ResultSet rs = pstmt.executeQuery();
			while(rs.next()) {
				LoanBean loan = new LoanBean();
				loan.setLoan_id(rs.getInt(1));
				loan.setCustomer_id(rs.getInt(2));
				loan.setLoan_type(rs.getString(3));
				loan.setAmount(rs.getDouble(4));
				loan.setDuration(rs.getInt(5));
				loan.setStatus(rs.getString(6));
				loan.setApplyDate(rs.getDate(7));
				al.add(loan);
			}
		}
		catch(Exception e) {
			e.printStackTrace();
		}
		return al;
	}
}
