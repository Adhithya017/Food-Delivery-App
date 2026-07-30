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

@WebServlet("/register")
public class RegisterServlet extends HttpServlet {

	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {

		String userName = req.getParameter("userName");
		String email = req.getParameter("email");
		String password = req.getParameter("password");
		String confirmPassword = req.getParameter("confirmPassword");
		String address = req.getParameter("address");
		String role = req.getParameter("role");

		UserDAOImpl userDAOImpl = new UserDAOImpl();

		// Basic validation
		if (userName == null || userName.trim().isEmpty()
				|| email == null || email.trim().isEmpty()
				|| password == null || password.isEmpty()
				|| address == null || address.trim().isEmpty()
				|| role == null || role.trim().isEmpty()) {

			req.setAttribute("errorMessage", "All fields are required.");
			RequestDispatcher rd = req.getRequestDispatcher("register.jsp");
			rd.forward(req, resp);
			return;
		}

		if (!password.equals(confirmPassword)) {
			req.setAttribute("errorMessage", "Passwords do not match.");
			RequestDispatcher rd = req.getRequestDispatcher("register.jsp");
			rd.forward(req, resp);
			return;
		}

		if (userDAOImpl.isEmailTaken(email)) {
			req.setAttribute("errorMessage", "An account with this email already exists.");
			RequestDispatcher rd = req.getRequestDispatcher("register.jsp");
			rd.forward(req, resp);
			return;
		}

		// Hash the password before storing
		String hashedPassword = BCrypt.hashpw(password, BCrypt.gensalt());

		User newUser = new User(userName, email, hashedPassword, address, role);

		userDAOImpl.addUser(newUser);

		resp.sendRedirect("login.jsp?registered=true");
	}
}
