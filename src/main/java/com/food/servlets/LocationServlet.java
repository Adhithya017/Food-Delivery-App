package com.food.servlets;

import java.io.IOException;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/LocationServlet")
public class LocationServlet extends HttpServlet {

	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		String location = req.getParameter("location");
		if (location != null && !location.trim().isEmpty()) {
			HttpSession session = req.getSession();
			session.setAttribute("selectedLocation", location.trim());
		}
		resp.getWriter().write("ok");
	}
}