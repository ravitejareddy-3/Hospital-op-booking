import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

import com.DAO.HospitalJDBC;
import com.registration.HospitalDto;

public class LoginDAOimplements implements Logininterface {
	static HospitalJDBC h = new HospitalJDBC();

	
	@Override
	public boolean Verify(HospitalDto d) {
		boolean verification_success = false;
		Connection con = h.connect();
		try {
			PreparedStatement ps = con.prepareStatement("select*from hospital where username=? and pass_word=?");
			ps.setString(1, d.getUsername());
			ps.setString(2, d.getPassword());
			ResultSet rs = ps.executeQuery();
			while (rs.next()) {
				verification_success = true;
			}

		} catch (Exception e) {
			e.printStackTrace();
		}
		return verification_success;
	}

}
