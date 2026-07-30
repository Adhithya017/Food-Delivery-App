package com.food.servlets;

import java.io.IOException;

import org.mindrot.jbcrypt.BCrypt;

import com.tap.DAOImpl.UserDAOImpl;
import com.tap.model.User;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/login")
public class LoginServlet extends HttpServlet {

	@Override
	protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		RequestDispatcher rd = req.getRequestDispatcher("login.jsp");
		rd.forward(req, resp);
	}

	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {

		String email = req.getParameter("email");
		String password = req.getParameter("password");
		String redirectTo = req.getParameter("redirectTo");

		UserDAOImpl userDAOImpl = new UserDAOImpl();

		if (email == null || email.trim().isEmpty() || password == null || password.isEmpty()) {
			req.setAttribute("errorMessage", "Please enter both email and password.");
			RequestDispatcher rd = req.getRequestDispatcher("login.jsp");
			rd.forward(req, resp);
			return;
		}

		User user = userDAOImpl.getUserByEmail(email);

		if (user == null || !BCrypt.checkpw(password, user.getPassword())) {
			req.setAttribute("errorMessage", "Invalid email or password.");
			RequestDispatcher rd = req.getRequestDispatcher("login.jsp");
			rd.forward(req, resp);
			return;
		}

		userDAOImpl.updateUser(user);

		HttpSession session = req.getSession();
		session.setAttribute("userId", user.getUserId());
		session.setAttribute("userName", user.getUserName());
		session.setAttribute("role", user.getRole());

		if (redirectTo != null && !redirectTo.trim().isEmpty()) {
			resp.sendRedirect(redirectTo);
			return;
		}

		String role = user.getRole();

		if ("restaurantAdmin".equals(role)) {
		    resp.sendRedirect("ownerDashboard");
		} else if ("Admin".equals(role)) {
			resp.sendRedirect("restaurent"); // TODO: point to admin panel later
		} else {
			resp.sendRedirect("restaurent");
		}
	}
}
