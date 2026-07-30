package com.food.servlets;

import java.io.IOException;

import com.tap.DAOImpl.RestaurantDAOImpl;
import com.tap.model.Restaurant;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/restaurantSetup")
public class RestaurantSetupServlet extends HttpServlet {

	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {

		HttpSession session = req.getSession();
		Integer userId = (Integer) session.getAttribute("userId");
		String role = (String) session.getAttribute("role");

		if (userId == null || !"restaurantAdmin".equals(role)) {
			resp.sendRedirect("login.jsp?redirectTo=ownerDashboard");
			return;
		}

		String name = req.getParameter("name");
		String cuisineType = req.getParameter("cuisineType");
		String address = req.getParameter("address");
		String imagePath = req.getParameter("imagePath");
		int deliveryTime;

		try {
			deliveryTime = Integer.parseInt(req.getParameter("deliveryTime"));
		} catch (NumberFormatException e) {
			deliveryTime = 30;
		}

		RestaurantDAOImpl restaurantDAOImpl = new RestaurantDAOImpl();

		// Does this owner already have a restaurant? If so, this is an edit.
		Restaurant existing = restaurantDAOImpl.getRestaurantByOwner(userId);

		if (existing == null) {
			// First-time setup
			Restaurant newRestaurant = new Restaurant(
					name, cuisineType, deliveryTime, address, 0.0, true,
					(imagePath == null || imagePath.trim().isEmpty()) ? "" : imagePath.trim());
			newRestaurant.setOwnerUserId(userId);
			restaurantDAOImpl.addRestaurant(newRestaurant);
		} else {
			// Editing their existing restaurant
			existing.setName(name);
			existing.setCuisineType(cuisineType);
			existing.setDeliveryTime(deliveryTime);
			existing.setAddress(address);
			if (imagePath != null && !imagePath.trim().isEmpty()) {
				existing.setImagePath(imagePath.trim());
			}
			restaurantDAOImpl.updateRestaurant(existing);
		}

		resp.sendRedirect("ownerDashboard");
	}
}