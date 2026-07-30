package com.food.servlets;
import java.io.IOException;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import com.tap.DAOImpl.MenuDAOImpl;
import com.tap.model.Menu;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
@WebServlet("/CartServlet")
public class CartServlet extends HttpServlet {
	@SuppressWarnings("unchecked")
	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		HttpSession session = req.getSession();
		String action = req.getParameter("action");
		String menuIdParam = req.getParameter("menuId");
		String redirect = req.getParameter("redirect");

		List<Menu> cartItems = (List<Menu>) session.getAttribute("cartItems");
		Map<Integer, Integer> cartQuantities = (Map<Integer, Integer>) session.getAttribute("cartQuantities");
		if (cartItems == null) cartItems = new ArrayList<>();
		if (cartQuantities == null) cartQuantities = new HashMap<>();

		MenuDAOImpl menuDAOImpl = new MenuDAOImpl();
		if ("add".equals(action)) {
			int menuId = Integer.parseInt(menuIdParam);
			Menu menu = menuDAOImpl.getMenu(menuId);

			if (menu != null) {
				Integer cartRestaurantId = (Integer) session.getAttribute("cartRestaurantId");

				// If the cart already has items from a DIFFERENT restaurant,
				// clear it first -- same behavior as Swiggy/Zomato.
				if (cartRestaurantId != null && cartRestaurantId != menu.getRestaurantId() && !cartItems.isEmpty()) {
					cartItems = new ArrayList<>();
					cartQuantities = new HashMap<>();
				}

				session.setAttribute("cartRestaurantId", menu.getRestaurantId());

				if (cartQuantities.containsKey(menuId)) {
					cartQuantities.put(menuId, cartQuantities.get(menuId) + 1);
				} else {
					cartItems.add(menu);
					cartQuantities.put(menuId, 1);
				}
			}
		} else if ("increase".equals(action)) {
			int menuId = Integer.parseInt(menuIdParam);
			if (cartQuantities.containsKey(menuId)) {
				cartQuantities.put(menuId, cartQuantities.get(menuId) + 1);
			}
		} else if ("decrease".equals(action)) {
			int menuId = Integer.parseInt(menuIdParam);
			if (cartQuantities.containsKey(menuId)) {
				int newQty = cartQuantities.get(menuId) - 1;
				if (newQty <= 0) {
					cartQuantities.remove(menuId);
					cartItems.removeIf(m -> m.getMenuId() == menuId);
				} else {
					cartQuantities.put(menuId, newQty);
				}
			}
		} else if ("remove".equals(action)) {
			int menuId = Integer.parseInt(menuIdParam);
			cartQuantities.remove(menuId);
			cartItems.removeIf(m -> m.getMenuId() == menuId);
		} else if ("clear".equals(action)) {
			cartItems = new ArrayList<>();
			cartQuantities = new HashMap<>();
			session.removeAttribute("cartRestaurantId");
		}

		session.setAttribute("cartItems", cartItems);
		session.setAttribute("cartQuantities", cartQuantities);

		if (redirect != null && !redirect.trim().isEmpty()) {
			resp.sendRedirect(redirect);
		} else {
			resp.sendRedirect("cart.jsp");
		}
	}

	@Override
	protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		resp.sendRedirect("cart.jsp");
	}
}