package com.registration.controller;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;

import com.DAO.DAOimplements;
import com.registration.HospitalDto;

@WebServlet("/HospitalServlet")
public class HospitalServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;

	public HospitalServlet() {

	}

	protected void doPost(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {
		String username = request.getParameter("username");
		String pass_word = request.getParameter("pass_word");
		String phone = request.getParameter("phone");

		HospitalDto dt = new HospitalDto();// setting the values into setters and getters
		dt.setUsername(username);
		dt.setPassword(pass_word);
		dt.setPhone(phone);

		DAOimplements dao = new DAOimplements();// calling the insert method of dao class
		boolean status = dao.Insertvalues(dt);
		if (status) {
			RequestDispatcher rd = request.getRequestDispatcher("login.jsp");
			rd.forward(request, response);
		} else {
			RequestDispatcher rd = request.getRequestDispatcher("index.jsp");
			rd.forward(request, response);

		

		}

	}
}
