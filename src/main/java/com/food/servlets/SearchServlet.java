package com.food.servlets;

import java.io.IOException;
import java.util.List;

import com.tap.DAOImpl.RestaurantDAOImpl;
import com.tap.model.Restaurant;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/search")
public class SearchServlet extends HttpServlet {

	@Override
	protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {

		String query = req.getParameter("query");

		RestaurantDAOImpl restaurantDAOImpl = new RestaurantDAOImpl();
		List<Restaurant> results;

		if (query == null || query.trim().isEmpty()) {
			results = restaurantDAOImpl.getAllRestaurant();
		} else {
			results = restaurantDAOImpl.searchRestaurants(query.trim());
		}

		// Reuses the same attribute name restaurent.jsp already loops over --
		// no changes needed to the card-rendering code at all.
		req.setAttribute("allRestaurant", results);
		req.setAttribute("searchQuery", query);

		RequestDispatcher rd = req.getRequestDispatcher("restaurent.jsp");
		rd.forward(req, resp);
	}
}
