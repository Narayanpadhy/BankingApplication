package com.achyuta.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

import com.achyuta.bean.UserBean;
import com.achyuta.connection.ConnectionProvider;

public class UserLogInDAO {

	public UserBean checkUser(String userName,String password) {
		UserBean bean = null;
		try {
			Connection con = ConnectionProvider.getConnection();
			 PreparedStatement pstmt = con.prepareStatement("select * from bank_users where username=? and password=?");
			 pstmt.setString(1, userName);
			 pstmt.setString(2, password);
			 ResultSet rs = pstmt.executeQuery();
			 if(rs.next()) {
				 bean = new UserBean();
				 bean.setUser_Id(rs.getInt(1));
				 bean.setFull_Name(rs.getString(2));
				 bean.setEmail(rs.getString(3));
				 bean.setUserName(rs.getString(4));
				 bean.setPassword(rs.getString(5));
				 bean.setPhone(rs.getString(6));
				 bean.setAccount_Number(rs.getString(7));
				 bean.setBalance(rs.getDouble(8));
				 bean.setCreated_at(rs.getDate("created_at"));
				 
				 
			 }
		}
		catch(Exception e) {
			e.printStackTrace();
		}
		return bean;
	}
}
