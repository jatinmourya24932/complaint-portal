package com.complaint.DAO;

import java.sql.Connection;
import java.sql.DriverManager;

public class DB {

	private static String url = "jdbc:mysql://localhost:3306/complaint_portal";
	private static String username = "root";
	private static String password = "jatin1234"; // change this

	public static Connection getConnection() {
		Connection con = null;
		try {
			Class.forName("com.mysql.cj.jdbc.Driver");
			con = DriverManager.getConnection(url, username, password);
		} catch (Exception e) {
			e.printStackTrace();
		}
		return con;
	}

}
