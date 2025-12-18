package Appointment;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession; 
import java.io.IOException;

@WebServlet("/Appointmentservlet")
public class Appointmentservlet extends HttpServlet {
	private static final long serialVersionUID = 1L;

	public Appointmentservlet() {
		super();
	}

	protected void doPost(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {

		String full_name = request.getParameter("full_name");
		String specializatin = request.getParameter("specializatin");
		String preferred_time = request.getParameter("preffed_time");

		try {

			AppointmentDTO dt = new AppointmentDTO();
			dt.setFull_name(full_name);

			dt.setspecializatin(specializatin);;

			dt.setPreffered_time(preferred_time);

			AppointmentDAOimplemets dao = new AppointmentDAOimplemets();

			boolean status = dao.insertion(dt);

			if (status) {

				RequestDispatcher rd = request.getRequestDispatcher("Appointment.jsp");
				rd.forward(request, response);
			} else {

				HttpSession session = request.getSession();
				session.setAttribute("error_message", "Appointment booking failed. Please check data.");

				response.sendRedirect("Home.jsp");
			}

		} catch (Exception e) {
			e.printStackTrace();

			HttpSession session = request.getSession();
			session.setAttribute("error_message", "An unexpected error occurred during booking: " + e.getMessage());

			response.sendRedirect("Home.jsp");
		}
	}
}