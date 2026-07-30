package com.food.servlets;

import java.io.IOException;
import java.util.List;

import com.tap.DAOImpl.MenuDAOImpl;
import com.tap.DAOImpl.OrderTableDAOImpl;
import com.tap.DAOImpl.RestaurantDAOImpl;
import com.tap.model.Menu;
import com.tap.model.OrderTable;
import com.tap.model.Restaurant;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/ownerDashboard")
public class OwnerDashboardServlet extends HttpServlet {

	@Override
	protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {

		HttpSession session = req.getSession();

		Integer userId = (Integer) session.getAttribute("userId");
		String role = (String) session.getAttribute("role");

		if (userId == null) {
			resp.sendRedirect("login.jsp?redirectTo=ownerDashboard");
			return;
		}

		if (!"restaurantAdmin".equals(role)) {
			resp.sendRedirect("restaurent");
			return;
		}

		RestaurantDAOImpl restaurantDAOImpl = new RestaurantDAOImpl();
		Restaurant restaurant = restaurantDAOImpl.getRestaurantByOwner(userId);

		if (restaurant == null) {
			// This owner hasn't set up their restaurant yet
			RequestDispatcher rd = req.getRequestDispatcher("restaurant-setup.jsp");
			rd.forward(req, resp);
			return;
		}

		MenuDAOImpl menuDAOImpl = new MenuDAOImpl();
		List<Menu> menuList = menuDAOImpl.getAllMenusByRestaurant(restaurant.getRestaurantId());

		OrderTableDAOImpl orderTableDAOImpl = new OrderTableDAOImpl();
		List<OrderTable> orderList = orderTableDAOImpl.getOrdersByRestaurant(restaurant.getRestaurantId());

		req.setAttribute("restaurant", restaurant);
		req.setAttribute("menuList", menuList);
		req.setAttribute("orderList", orderList);

		RequestDispatcher rd = req.getRequestDispatcher("owner-dashboard.jsp");
		rd.forward(req, resp);
	}
}