package Loginpackage;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

import com.DAO.HospitalJDBC;
import com.registration.HospitalDto;

public class LoginDAOimplements implements Logininterface {
	static HospitalJDBC h = new HospitalJDBC();

	
	@Override
	public boolean Verify(String username,String password) {
		Connection con = h.connect();
		try {
			PreparedStatement ps = con.prepareStatement("select*from hospital where username=? and pass_word=?");
			ps.setString(1, username);
			ps.setString(2, password);
			return ps.execute();

		} catch (Exception e) {
			e.printStackTrace();
		}
		return false;
	}

}
