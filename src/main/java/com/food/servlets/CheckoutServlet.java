package com.food.servlets;

import java.io.IOException;

import java.util.List;
import java.util.Map;

import com.tap.DAOImpl.OrderItemDAOImpl;
import com.tap.DAOImpl.OrderTableDAOImpl;
import com.tap.model.Menu;
import com.tap.model.OrderItem;
import com.tap.model.OrderTable;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import com.tap.DAOImpl.MenuDAOImpl;

@WebServlet("/checkout")
public class CheckoutServlet extends HttpServlet {

	@SuppressWarnings("unchecked")
	@Override
	protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {

		HttpSession session = req.getSession();

		if (session.getAttribute("userId") == null) {
			resp.sendRedirect("login.jsp?redirectTo=checkout");
			return;
		}

		List<Menu> cartItems = (List<Menu>) session.getAttribute("cartItems");
		if (cartItems == null || cartItems.isEmpty()) {
			resp.sendRedirect("cart.jsp");
			return;
		}

		RequestDispatcher rd = req.getRequestDispatcher("checkout.jsp");
		rd.forward(req, resp);
	}

	@SuppressWarnings("unchecked")
	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {

		HttpSession session = req.getSession();

		Integer userId = (Integer) session.getAttribute("userId");
		if (userId == null) {
			resp.sendRedirect("login.jsp?redirectTo=checkout");
			return;
		}

		List<Menu> cartItems = (List<Menu>) session.getAttribute("cartItems");
		Map<Integer, Integer> cartQuantities = (Map<Integer, Integer>) session.getAttribute("cartQuantities");
		Integer restaurantId = (Integer) session.getAttribute("cartRestaurantId");

		if (cartItems == null || cartItems.isEmpty() || restaurantId == null) {
		    resp.sendRedirect("cart.jsp");
		    return;
		}

		// Re-check availability against the DB right now -- the cart's copy could be stale
		// if the restaurant marked something unavailable after it was added to cart.
		MenuDAOImpl menuDAOImpl = new MenuDAOImpl();
		StringBuilder unavailableNames = new StringBuilder();

		for (Menu cartItem : cartItems) {
		    Menu freshItem = menuDAOImpl.getMenu(cartItem.getMenuId());
		    if (freshItem == null || !freshItem.isAvailable()) {
		        if (unavailableNames.length() > 0) unavailableNames.append(", ");
		        unavailableNames.append(cartItem.getItemName());
		    }
		}

		if (unavailableNames.length() > 0) {
		    req.setAttribute("errorMessage",
		            "These items are no longer available and were not ordered: " + unavailableNames
		                    + ". Please remove them from your cart and try again.");
		    RequestDispatcher rd = req.getRequestDispatcher("checkout.jsp");
		    rd.forward(req, resp);
		    return;
		}

		String paymentMethod = req.getParameter("paymentMethod");
		String promoCode = req.getParameter("promoCode");

		// Recompute everything server-side -- never trust client-submitted totals
		double itemTotal = 0;
		for (Menu item : cartItems) {
			int qty = cartQuantities.getOrDefault(item.getMenuId(), 1);
			itemTotal += item.getPrice() * qty;
		}

		double deliveryFee = 40.0;
		double platformFee = 6.0;
		double discount = 0.0;

		if (promoCode != null) {
			if ("CHATPATA60".equalsIgnoreCase(promoCode)) {
				discount = Math.min(itemTotal * 0.6, 120);
			} else if ("WELCOME".equalsIgnoreCase(promoCode)) {
				deliveryFee = 0.0;
			}
		}

		double gst = itemTotal * 0.05;
		double grandTotal = itemTotal + deliveryFee + platformFee + gst - discount;

		OrderTable order = new OrderTable(userId, restaurantId, grandTotal, "Placed", paymentMethod);

		OrderTableDAOImpl orderTableDAOImpl = new OrderTableDAOImpl();
		int orderId = orderTableDAOImpl.addOrder(order);

		if (orderId == -1) {
			req.setAttribute("errorMessage", "Something went wrong placing your order. Please try again.");
			RequestDispatcher rd = req.getRequestDispatcher("checkout.jsp");
			rd.forward(req, resp);
			return;
		}

		OrderItemDAOImpl orderItemDAOImpl = new OrderItemDAOImpl();
		for (Menu item : cartItems) {
			int qty = cartQuantities.getOrDefault(item.getMenuId(), 1);
			double lineTotal = item.getPrice() * qty;
			OrderItem orderItem = new OrderItem(orderId, item.getMenuId(), qty, lineTotal);
			orderItemDAOImpl.addOrderItem(orderItem);
		}

		// Order placed -- clear the cart
		session.removeAttribute("cartItems");
		session.removeAttribute("cartQuantities");
		session.removeAttribute("cartRestaurantId");

		resp.sendRedirect("order-confirmation.jsp?orderId=" + orderId);
	}
}
