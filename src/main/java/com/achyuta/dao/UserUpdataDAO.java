package com.achyuta.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;

import com.achyuta.bean.UserBean;
import com.achyuta.connection.ConnectionProvider;

public class UserUpdataDAO {

	public int updateUserData(UserBean bean) {
		int row = 0;
		try {
			Connection con = ConnectionProvider.getConnection();
			PreparedStatement pstmt = con.prepareStatement("update bank_users set full_name=?,phone_number=?,email=? where user_id = ?");
			pstmt.setString(1, bean.getFull_Name());
			pstmt.setString(2, bean.getPhone());
			pstmt.setString(3, bean.getEmail());
			pstmt.setInt(4,bean.getUser_Id());
			 row = pstmt.executeUpdate();
			
		}
		catch(Exception e) {
			e.printStackTrace();
		}
		
		return row;
	}
}
