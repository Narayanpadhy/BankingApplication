package com.achyuta.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;

import com.achyuta.connection.ConnectionProvider;

public class UpdatePasswordDAO {

	public int updatePassword(String userName,String password) {
		int result=0;
		try {
			Connection con = ConnectionProvider.getConnection();
			PreparedStatement pstmt = con.prepareStatement("update bank_users set password=? where username=?");
			
			pstmt.setString(1, password);
			pstmt.setString(2, userName);
			result = pstmt.executeUpdate();
		}
		catch(Exception e) {
			e.printStackTrace();
		}
		return result;
	}
}
