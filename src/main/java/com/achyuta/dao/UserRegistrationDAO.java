package com.achyuta.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;

import com.achyuta.bean.UserBean;
import com.achyuta.connection.ConnectionProvider;

public class UserRegistrationDAO {

	public int insertUserRecords(UserBean bean) {
		int result=0;
		try {
		   Connection con = ConnectionProvider.getConnection();
		   PreparedStatement pstmt = con.prepareStatement("insert into bank_users(user_id,full_name,email,username,password,phone_number,account_number,balance,created_at) values (user_seq.nextVal,?,?,?,?,?,?,?,?)");
		   pstmt.setString(1,bean.getFull_Name() );
		   pstmt.setString(2,bean.getEmail());
		   pstmt.setString(3, bean.getUserName());
		   pstmt.setString(4,bean.getPassword());
		   pstmt.setString(5, bean.getPhone());
		   pstmt.setString(6, bean.getAccount_Number());
		   pstmt.setDouble(7, bean.getBalance());
		   pstmt.setDate(8,bean.getCreated_at());
		   result = pstmt.executeUpdate();
		}
		catch(Exception e) {
			e.printStackTrace();
		}
		return result;
	}
}
