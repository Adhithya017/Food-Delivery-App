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

@WebServlet("/forgotPassword")
public class ForgotPasswordServlet extends HttpServlet {

	@Override
	protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		RequestDispatcher rd = req.getRequestDispatcher("forgot-password.jsp");
		rd.forward(req, resp);
	}

	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {

		HttpSession session = req.getSession();
		String action = req.getParameter("action");
		UserDAOImpl userDAOImpl = new UserDAOImpl();

		if ("verifyEmail".equals(action)) {

			String email = req.getParameter("email");
			User user = userDAOImpl.getUserByEmail(email);

			if (user == null) {
				req.setAttribute("errorMessage", "No account found with that email.");
			} else {
				// Email confirmed -- move to step 2 (set new password)
				session.setAttribute("resetEmail", email);
			}

		} else if ("resetPassword".equals(action)) {

			String resetEmail = (String) session.getAttribute("resetEmail");

			if (resetEmail == null) {
				req.setAttribute("errorMessage", "Session expired. Please start over.");
			} else {
				String newPassword = req.getParameter("newPassword");
				String confirmPassword = req.getParameter("confirmPassword");

				if (newPassword == null || newPassword.length() < 6) {
					req.setAttribute("errorMessage", "Password must be at least 6 characters.");
				} else if (!newPassword.equals(confirmPassword)) {
					req.setAttribute("errorMessage", "Passwords do not match.");
				} else {
					User user = userDAOImpl.getUserByEmail(resetEmail);
					if (user != null) {
						String hashed = BCrypt.hashpw(newPassword, BCrypt.gensalt());
						user.setPassword(hashed);
						userDAOImpl.updateUser(user);
					}
					session.removeAttribute("resetEmail");
					resp.sendRedirect("login.jsp?passwordReset=true");
					return;
				}
			}

		} else if ("startOver".equals(action)) {
			session.removeAttribute("resetEmail");
		}

		RequestDispatcher rd = req.getRequestDispatcher("forgot-password.jsp");
		rd.forward(req, resp);
	}
}
