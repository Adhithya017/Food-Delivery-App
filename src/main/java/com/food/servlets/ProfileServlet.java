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

@WebServlet("/profile")
public class ProfileServlet extends HttpServlet {

	@Override
	protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {

		HttpSession session = req.getSession();
		Integer userId = (Integer) session.getAttribute("userId");

		if (userId == null) {
			resp.sendRedirect("login.jsp?redirectTo=profile");
			return;
		}

		UserDAOImpl userDAOImpl = new UserDAOImpl();
		User user = userDAOImpl.getUser(userId);

		req.setAttribute("user", user);

		RequestDispatcher rd = req.getRequestDispatcher("profile.jsp");
		rd.forward(req, resp);
	}

	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {

		HttpSession session = req.getSession();
		Integer userId = (Integer) session.getAttribute("userId");

		if (userId == null) {
			resp.sendRedirect("login.jsp?redirectTo=profile");
			return;
		}

		UserDAOImpl userDAOImpl = new UserDAOImpl();
		User user = userDAOImpl.getUser(userId);

		if (user == null) {
			resp.sendRedirect("login.jsp");
			return;
		}

		String action = req.getParameter("action");

		if ("updateInfo".equals(action)) {

			String newUserName = req.getParameter("userName");
			String newEmail = req.getParameter("email");
			String newAddress = req.getParameter("address");

			// If the email is changing, make sure nobody else already has it
			if (!newEmail.equalsIgnoreCase(user.getEmail()) && userDAOImpl.isEmailTaken(newEmail)) {
				req.setAttribute("errorMessage", "That email is already in use by another account.");
				req.setAttribute("user", user);
				RequestDispatcher rd = req.getRequestDispatcher("profile.jsp");
				rd.forward(req, resp);
				return;
			}

			user.setUserName(newUserName);
			user.setEmail(newEmail);
			user.setAddress(newAddress);
			userDAOImpl.updateUser(user);

			// Keep the navbar's "Hi, name" in sync with the change
			session.setAttribute("userName", newUserName);

			req.setAttribute("successMessage", "Profile updated successfully.");

		} else if ("changePassword".equals(action)) {

			String currentPassword = req.getParameter("currentPassword");
			String newPassword = req.getParameter("newPassword");
			String confirmPassword = req.getParameter("confirmPassword");

			if (!BCrypt.checkpw(currentPassword, user.getPassword())) {
				req.setAttribute("errorMessage", "Current password is incorrect.");
			} else if (!newPassword.equals(confirmPassword)) {
				req.setAttribute("errorMessage", "New passwords do not match.");
			} else if (newPassword.length() < 6) {
				req.setAttribute("errorMessage", "New password must be at least 6 characters.");
			} else {
				String hashed = BCrypt.hashpw(newPassword, BCrypt.gensalt());
				user.setPassword(hashed);
				userDAOImpl.updateUser(user);
				req.setAttribute("successMessage", "Password changed successfully.");
			}
		}

		// Refresh with latest data either way
		User refreshed = userDAOImpl.getUser(userId);
		req.setAttribute("user", refreshed);

		RequestDispatcher rd = req.getRequestDispatcher("profile.jsp");
		rd.forward(req, resp);
	}
}
