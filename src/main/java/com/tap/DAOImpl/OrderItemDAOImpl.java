package com.tap.DAOImpl;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;
import java.util.ArrayList;
import java.util.List;

import com.tap.DAO.OrderItemDAO;
import com.tap.model.OrderItem;
import com.tap.utility.DBConnection;

public class OrderItemDAOImpl implements OrderItemDAO {

	String INSERT_QUERY = "INSERT INTO orderitem(OrderID, MenuID, Quantity, ItemTotal) VALUES (?, ?, ?, ?)";

	String GET_QUERY = "SELECT * FROM orderitem WHERE OrderItemID = ?";

	@Override
	public void addOrderItem(OrderItem orderItem) {

		Connection connection = DBConnection.getConnection();

		try {

			PreparedStatement pstmt = connection.prepareStatement(INSERT_QUERY);

			pstmt.setInt(1, orderItem.getOrderId());
			pstmt.setInt(2, orderItem.getMenuId());
			pstmt.setInt(3, orderItem.getQuantity());
			pstmt.setDouble(4, orderItem.getItemTotal());

			int i = pstmt.executeUpdate();

			System.out.println(i);

		} catch (SQLException e) {
			e.printStackTrace();
		}

	}

	@Override
	public OrderItem getOrderItem(int orderItemId) {

		OrderItem orderItem = null;

		Connection connection = DBConnection.getConnection();

		try {

			PreparedStatement pstmt = connection.prepareStatement(GET_QUERY);

			pstmt.setInt(1, orderItemId);

			ResultSet rs = pstmt.executeQuery();

			while (rs.next()) {

				int id = rs.getInt("OrderItemID");
				int orderId = rs.getInt("OrderID");
				int menuId = rs.getInt("MenuID");
				int quantity = rs.getInt("Quantity");
				double itemTotal = rs.getDouble("ItemTotal");

				orderItem = new OrderItem(id, orderId, menuId, quantity, itemTotal);

			}

			return orderItem;

		} catch (SQLException e) {
			e.printStackTrace();
		}

		return null;
	}

	@Override
	public void updateOrderItem(OrderItem orderItem) {

		String UPDATE_QUERY = "UPDATE orderitem SET OrderID=?, MenuID=?, Quantity=?, ItemTotal=? WHERE OrderItemID=?";

		Connection connection = DBConnection.getConnection();

		try {

			PreparedStatement pstmt = connection.prepareStatement(UPDATE_QUERY);

			pstmt.setInt(1, orderItem.getOrderId());
			pstmt.setInt(2, orderItem.getMenuId());
			pstmt.setInt(3, orderItem.getQuantity());
			pstmt.setDouble(4, orderItem.getItemTotal());
			pstmt.setInt(5, orderItem.getOrderItemId());

			int i = pstmt.executeUpdate();

			System.out.println(i);

		} catch (SQLException e) {
			e.printStackTrace();
		}

	}

	@Override
	public void deleteOrderItem(int orderItemId) {

		String DELETE_QUERY = "DELETE FROM orderitem WHERE OrderItemID = ?";

		Connection connection = DBConnection.getConnection();

		try {

			PreparedStatement pstmt = connection.prepareStatement(DELETE_QUERY);

			pstmt.setInt(1, orderItemId);

			int i = pstmt.executeUpdate();

			System.out.println(i);

		} catch (SQLException e) {
			e.printStackTrace();
		}

	}

	@Override
	public List<OrderItem> getAllOrderItem() {

		String GET_ALL_ORDERITEM = "SELECT * FROM orderitem";

		ArrayList<OrderItem> list = new ArrayList<>();

		Connection connection = DBConnection.getConnection();

		try {

			Statement stmt = connection.createStatement();

			ResultSet rs = stmt.executeQuery(GET_ALL_ORDERITEM);

			while (rs.next()) {

				int id = rs.getInt("OrderItemID");
				int orderId = rs.getInt("OrderID");
				int menuId = rs.getInt("MenuID");
				int quantity = rs.getInt("Quantity");
				double itemTotal = rs.getDouble("ItemTotal");

				OrderItem orderItem = new OrderItem(id, orderId, menuId, quantity, itemTotal);

				list.add(orderItem);

			}

			return list;

		} catch (SQLException e) {
			e.printStackTrace();
		}

		return null;
	}

}