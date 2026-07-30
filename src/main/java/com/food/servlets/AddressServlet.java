package com.food.servlets;

import java.io.IOException;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/AddressServlet")
public class AddressServlet extends HttpServlet {

	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {

		String newAddress = req.getParameter("newAddress");
		String redirect = req.getParameter("redirect");

		if (newAddress != null && !newAddress.trim().isEmpty()) {
			HttpSession session = req.getSession();
			session.setAttribute("deliveryAddress", newAddress.trim());
		}

		if (redirect != null && !redirect.trim().isEmpty()) {
			resp.sendRedirect(redirect);
		} else {
			resp.sendRedirect("cart.jsp");
		}
	}
}