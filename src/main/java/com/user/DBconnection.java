package com.user;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

public class DBconnection {

	private static final String URL = "jdbc:mysql://localhost:3306/project_1_java";
	private static final String USERNAME = "root";
	private static final String PASSWORD = "root";

	public static Connection getConnection() throws SQLException {
		try {
			Class.forName("com.mysql.cj.jdbc.Driver");
		} catch (ClassNotFoundException exception) {
			throw new SQLException("MySQL JDBC Driver not found.", exception);
		}

		return DriverManager.getConnection(URL, USERNAME, PASSWORD);
	}
}


