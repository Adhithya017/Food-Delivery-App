package com.food.servlets;

import java.io.IOException;
import java.util.List;

import com.tap.DAOImpl.OrderTableDAOImpl;
import com.tap.model.OrderTable;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/myOrders")
public class MyOrdersServlet extends HttpServlet {

	@Override
	protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {

		HttpSession session = req.getSession();
		Integer userId = (Integer) session.getAttribute("userId");

		if (userId == null) {
			resp.sendRedirect("login.jsp?redirectTo=myOrders");
			return;
		}

		OrderTableDAOImpl orderTableDAOImpl = new OrderTableDAOImpl();
		List<OrderTable> orderList = orderTableDAOImpl.getOrdersByUser(userId);

		req.setAttribute("orderList", orderList);

		RequestDispatcher rd = req.getRequestDispatcher("my-orders.jsp");
		rd.forward(req, resp);
	}
}