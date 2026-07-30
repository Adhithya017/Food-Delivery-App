package com.tap.DAOImpl;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;
import java.sql.Timestamp;
import java.util.ArrayList;
import java.util.List;

import com.tap.DAO.OrderTableDAO;
import com.tap.model.OrderTable;
import com.tap.utility.DBConnection;

public class OrderTableDAOImpl implements OrderTableDAO {

	String INSERT_QUERY = "INSERT INTO ordertable(UserID, RestaurantID, OrderDate, TotalAmount, Status, PaymentMethod) "
			+ "VALUES (?, ?, ?, ?, ?, ?)";

	String GET_QUERY = "SELECT * FROM ordertable WHERE OrderID = ?";

	@Override
	public int addOrder(OrderTable order) {

	    Connection connection = DBConnection.getConnection();
	    int generatedOrderId = -1;

	    try {
	        PreparedStatement pstmt = connection.prepareStatement(INSERT_QUERY, Statement.RETURN_GENERATED_KEYS);

	        pstmt.setInt(1, order.getUserId());
	        pstmt.setInt(2, order.getRestaurantId());
	        pstmt.setTimestamp(3, new Timestamp(System.currentTimeMillis()));
	        pstmt.setDouble(4, order.getTotalAmount());
	        pstmt.setString(5, order.getStatus());
	        pstmt.setString(6, order.getPaymentMethod());

	        int i = pstmt.executeUpdate();
	        System.out.println(i);

	        ResultSet keys = pstmt.getGeneratedKeys();
	        if (keys.next()) {
	            generatedOrderId = keys.getInt(1);
	        }

	    } catch (SQLException e) {
	        e.printStackTrace();
	    }

	    return generatedOrderId;
	}

	@Override
	public OrderTable getOrder(int orderId) {

		OrderTable order = null;

		Connection connection = DBConnection.getConnection();

		try {

			PreparedStatement pstmt = connection.prepareStatement(GET_QUERY);

			pstmt.setInt(1, orderId);

			ResultSet rs = pstmt.executeQuery();

			while (rs.next()) {

				int id = rs.getInt("OrderID");
				int userId = rs.getInt("UserID");
				int restaurantId = rs.getInt("RestaurantID");
				Timestamp orderDate = rs.getTimestamp("OrderDate");
				double totalAmount = rs.getDouble("TotalAmount");
				String status = rs.getString("Status");
				String paymentMethod = rs.getString("PaymentMethod");

				order = new OrderTable(id, userId, restaurantId, orderDate,
						totalAmount, status, paymentMethod);
			}

			return order;

		} catch (SQLException e) {
			e.printStackTrace();
		}

		return null;
	}

	@Override
	public void updateOrder(OrderTable order) {

		String UPDATE_QUERY = "UPDATE ordertable SET UserID=?, RestaurantID=?, TotalAmount=?, Status=?, PaymentMethod=? WHERE OrderID=?";

		Connection connection = DBConnection.getConnection();

		try {

			PreparedStatement pstmt = connection.prepareStatement(UPDATE_QUERY);

			pstmt.setInt(1, order.getUserId());
			pstmt.setInt(2, order.getRestaurantId());
			pstmt.setDouble(3, order.getTotalAmount());
			pstmt.setString(4, order.getStatus());
			pstmt.setString(5, order.getPaymentMethod());
			pstmt.setInt(6, order.getOrderId());

			int i = pstmt.executeUpdate();

			System.out.println(i);

		} catch (SQLException e) {
			e.printStackTrace();
		}
	}

	@Override
	public void deleteOrder(int orderId) {

		String DELETE_QUERY = "DELETE FROM ordertable WHERE OrderID = ?";

		Connection connection = DBConnection.getConnection();

		try {

			PreparedStatement pstmt = connection.prepareStatement(DELETE_QUERY);

			pstmt.setInt(1, orderId);

			int i = pstmt.executeUpdate();

			System.out.println(i);

		} catch (SQLException e) {
			e.printStackTrace();
		}
	}

	@Override
	public List<OrderTable> getAllOrder() {

		String GET_ALL_ORDER = "SELECT * FROM ordertable";

		ArrayList<OrderTable> list = new ArrayList<>();

		Connection connection = DBConnection.getConnection();

		try {

			Statement stmt = connection.createStatement();

			ResultSet rs = stmt.executeQuery(GET_ALL_ORDER);

			while (rs.next()) {

				int id = rs.getInt("OrderID");
				int userId = rs.getInt("UserID");
				int restaurantId = rs.getInt("RestaurantID");
				Timestamp orderDate = rs.getTimestamp("OrderDate");
				double totalAmount = rs.getDouble("TotalAmount");
				String status = rs.getString("Status");
				String paymentMethod = rs.getString("PaymentMethod");

				OrderTable order = new OrderTable(id, userId, restaurantId,
						orderDate, totalAmount, status, paymentMethod);

				list.add(order);
			}

			return list;

		} catch (SQLException e) {
			e.printStackTrace();
		}

		return null;
	}
	
	@Override
	public List<OrderTable> getOrdersByRestaurant(int restaurantId) {

	    String GET_BY_RESTAURANT_QUERY = "SELECT * FROM ordertable WHERE RestaurantID = ? ORDER BY OrderDate DESC";

	    ArrayList<OrderTable> list = new ArrayList<>();

	    Connection connection = DBConnection.getConnection();

	    try {
	        PreparedStatement pstmt = connection.prepareStatement(GET_BY_RESTAURANT_QUERY);
	        pstmt.setInt(1, restaurantId);

	        ResultSet rs = pstmt.executeQuery();

	        while (rs.next()) {
	            int id = rs.getInt("OrderID");
	            int userId = rs.getInt("UserID");
	            int rId = rs.getInt("RestaurantID");
	            Timestamp orderDate = rs.getTimestamp("OrderDate");
	            double totalAmount = rs.getDouble("TotalAmount");
	            String status = rs.getString("Status");
	            String paymentMethod = rs.getString("PaymentMethod");

	            OrderTable order = new OrderTable(id, userId, rId, orderDate, totalAmount, status, paymentMethod);
	            list.add(order);
	        }

	    } catch (SQLException e) {
	        e.printStackTrace();
	    }

	    return list;
	}
	
	@Override
	public List<OrderTable> getOrdersByUser(int userId) {

	    String GET_BY_USER_QUERY = "SELECT * FROM ordertable WHERE UserID = ? ORDER BY OrderDate DESC";

	    ArrayList<OrderTable> list = new ArrayList<>();

	    Connection connection = DBConnection.getConnection();

	    try {
	        PreparedStatement pstmt = connection.prepareStatement(GET_BY_USER_QUERY);
	        pstmt.setInt(1, userId);

	        ResultSet rs = pstmt.executeQuery();

	        while (rs.next()) {
	            int id = rs.getInt("OrderID");
	            int uId = rs.getInt("UserID");
	            int restaurantId = rs.getInt("RestaurantID");
	            Timestamp orderDate = rs.getTimestamp("OrderDate");
	            double totalAmount = rs.getDouble("TotalAmount");
	            String status = rs.getString("Status");
	            String paymentMethod = rs.getString("PaymentMethod");

	            OrderTable order = new OrderTable(id, uId, restaurantId, orderDate, totalAmount, status, paymentMethod);
	            list.add(order);
	        }

	    } catch (SQLException e) {
	        e.printStackTrace();
	    }

	    return list;
	}
	
	

}