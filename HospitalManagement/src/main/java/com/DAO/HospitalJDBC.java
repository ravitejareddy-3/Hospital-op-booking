package com.DAO;

import java.sql.Connection;
import java.sql.DriverManager;

public class HospitalJDBC {

	
		public Connection connect() {
			Connection con=null;
			try {
				Class.forName("com.mysql.cj.jdbc.Driver");
				con= DriverManager.getConnection("jdbc:mysql://localhost:3306/student","root","root");
			}catch(Exception e){
				System.err.println("something went wrong ");
			}
			
     return con;
	}

}
