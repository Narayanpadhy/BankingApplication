package com.achyuta.connection;


import java.sql.Connection;
import java.sql.DriverManager;

public class ConnectionProvider 
{
	static String DB_NAME="oracle.jdbc.driver.OracleDriver";
    static String DB_URL="jdbc:oracle:thin:@localhost:1521:orcl";
	static String USER_NAME="c##narayanpadhy";
	static String PASS="Narayan123";
	
	private static Connection con=null;
	  private ConnectionProvider() {}
	  static {
		  try {
			  Class.forName(DB_NAME);
			  con = DriverManager.getConnection(DB_URL,USER_NAME,PASS);
		  }
		  catch (Exception e) {
			e.printStackTrace();
		}
	  }
	  public static Connection getConnection() {
		  return con;
	  }
}
