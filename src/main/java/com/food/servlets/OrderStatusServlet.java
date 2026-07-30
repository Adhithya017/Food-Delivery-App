package com.food.servlets;

import java.io.IOException;

import com.tap.DAOImpl.OrderTableDAOImpl;
import com.tap.DAOImpl.RestaurantDAOImpl;
import com.tap.model.OrderTable;
import com.tap.model.Restaurant;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/orderStatus")
public class OrderStatusServlet extends HttpServlet {

	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {

		HttpSession session = req.getSession();
		Integer userId = (Integer) session.getAttribute("userId");
		String role = (String) session.getAttribute("role");

		if (userId == null || !"restaurantAdmin".equals(role)) {
			resp.sendRedirect("login.jsp?redirectTo=ownerDashboard");
			return;
		}

		RestaurantDAOImpl restaurantDAOImpl = new RestaurantDAOImpl();
		Restaurant myRestaurant = restaurantDAOImpl.getRestaurantByOwner(userId);

		if (myRestaurant == null) {
			resp.sendRedirect("ownerDashboard");
			return;
		}

		int orderId = Integer.parseInt(req.getParameter("orderId"));
		String newStatus = req.getParameter("newStatus");

		OrderTableDAOImpl orderTableDAOImpl = new OrderTableDAOImpl();
		OrderTable order = orderTableDAOImpl.getOrder(orderId);

		// Security check: only allow updating orders that belong to THIS owner's restaurant
		if (order != null && order.getRestaurantId() == myRestaurant.getRestaurantId()) {
			order.setStatus(newStatus);
			orderTableDAOImpl.updateOrder(order);
		}

		resp.sendRedirect("ownerDashboard");
	}
}