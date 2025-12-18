package Appointment;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.SQLException;

import com.DAO.HospitalJDBC;

public class AppointmentDAOimplemets implements AppointmentDAOinterface {
	static HospitalJDBC h = new HospitalJDBC();

	@Override
	public boolean insertion(AppointmentDTO o) {

		boolean b = false;
		Connection con = h.connect();
		try {
			PreparedStatement ps = con.prepareStatement("insert  into Appointment(full_name,specalization,preffered_time) values(?,?,?)");
			ps.setString(1, o.getFull_name());
			ps.setString(2, o.getspecializatin());
			ps.setString(3, o.getPreffered_time());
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
