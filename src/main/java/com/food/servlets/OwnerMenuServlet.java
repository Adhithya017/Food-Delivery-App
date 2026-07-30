package com.food.servlets;

import java.io.IOException;

import com.tap.DAOImpl.MenuDAOImpl;
import com.tap.DAOImpl.RestaurantDAOImpl;
import com.tap.model.Menu;
import com.tap.model.Restaurant;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/ownerMenu")
public class OwnerMenuServlet extends HttpServlet {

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

		MenuDAOImpl menuDAOImpl = new MenuDAOImpl();
		String action = req.getParameter("action");

		if ("add".equals(action)) {
			String itemName = req.getParameter("itemName");
			String description = req.getParameter("description");
			String imagePath = req.getParameter("imagePath");
			double price = parseDoubleSafe(req.getParameter("price"), 0);

			Menu newDish = new Menu(myRestaurant.getRestaurantId(), itemName, description, price, true, 0.0,
					(imagePath == null ? "" : imagePath.trim()));
			menuDAOImpl.addMenu(newDish);

		} else if ("update".equals(action)) {
			int menuId = Integer.parseInt(req.getParameter("menuId"));
			Menu existing = menuDAOImpl.getMenu(menuId);

			// Security check: only allow editing dishes that belong to THIS owner's restaurant
			if (existing != null && existing.getRestaurantId() == myRestaurant.getRestaurantId()) {
				existing.setItemName(req.getParameter("itemName"));
				existing.setDescription(req.getParameter("description"));
				existing.setPrice(parseDoubleSafe(req.getParameter("price"), existing.getPrice()));
				String imagePath = req.getParameter("imagePath");
				if (imagePath != null && !imagePath.trim().isEmpty()) {
					existing.setImagePath(imagePath.trim());
				}
				menuDAOImpl.updateMenu(existing);
			}

		} else if ("toggleAvailability".equals(action)) {
			int menuId = Integer.parseInt(req.getParameter("menuId"));
			Menu existing = menuDAOImpl.getMenu(menuId);

			if (existing != null && existing.getRestaurantId() == myRestaurant.getRestaurantId()) {
				existing.setAvailable(!existing.isAvailable());
				menuDAOImpl.updateMenu(existing);
			}

		} else if ("delete".equals(action)) {
			int menuId = Integer.parseInt(req.getParameter("menuId"));
			Menu existing = menuDAOImpl.getMenu(menuId);

			if (existing != null && existing.getRestaurantId() == myRestaurant.getRestaurantId()) {
				menuDAOImpl.deleteMenu(menuId);
			}
		}

		resp.sendRedirect("ownerDashboard");
	}

	private double parseDoubleSafe(String value, double fallback) {
		try {
			return Double.parseDouble(value);
		} catch (Exception e) {
			return fallback;
		}
	}
}