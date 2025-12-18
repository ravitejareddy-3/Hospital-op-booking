package com.DAO;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;

import com.registration.HospitalDto;

public class DAOimplements implements HospitalInterface {
	static HospitalJDBC h = new HospitalJDBC();

	@Override
	public boolean Insertvalues(HospitalDto d) {
		boolean b = false;
		Connection con = h.connect();
		try {
			PreparedStatement ps = con.prepareStatement("insert  into hospital (username,pass_word,phone)values(?,?,?)");
			ps.setString(1, d.getUsername());
			ps.setString(2, d.getPassword());
			ps.setString(3, d.getPhone());
			int n = ps.executeUpdate();
			if (n > 0) {
				System.out.println("inserted successfully!!!!!!!!!!");
				return true;
			}
		} catch (SQLException e) {

			e.printStackTrace();
		}

		return b;

	}

	

}
