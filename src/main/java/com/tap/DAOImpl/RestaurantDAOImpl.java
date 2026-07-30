package com.tap.DAOImpl;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;
import java.util.ArrayList;
import java.util.List;

import com.tap.DAO.RestaurantDAO;
import com.tap.model.Restaurant;
import com.tap.utility.DBConnection;

public class RestaurantDAOImpl implements RestaurantDAO {

	String INSERT_QUERY = "INSERT INTO restaurant(Name, CuisineType, DeliveryTime, Address, Rating, IsActive, ImagePath, OwnerUserID) "
			+ "VALUES (?, ?, ?, ?, ?, ?, ?, ?)";

	String GET_QUERY = "SELECT * FROM restaurant WHERE RestaurantID = ?";

	String GET_BY_OWNER_QUERY = "SELECT * FROM restaurant WHERE OwnerUserID = ?";

	@Override
	public void addRestaurant(Restaurant restaurant) {

		Connection connection = DBConnection.getConnection();

		try {

			PreparedStatement pstmt = connection.prepareStatement(INSERT_QUERY);

			pstmt.setString(1, restaurant.getName());
			pstmt.setString(2, restaurant.getCuisineType());
			pstmt.setInt(3, restaurant.getDeliveryTime());
			pstmt.setString(4, restaurant.getAddress());
			pstmt.setDouble(5, restaurant.getRating());
			pstmt.setBoolean(6, restaurant.isActive());
			pstmt.setString(7, restaurant.getImagePath());

			if (restaurant.getOwnerUserId() != null) {
				pstmt.setInt(8, restaurant.getOwnerUserId());
			} else {
				pstmt.setNull(8, java.sql.Types.INTEGER);
			}

			int i = pstmt.executeUpdate();
			System.out.println(i);

		} catch (SQLException e) {
			e.printStackTrace();
		}
	}

	@Override
	public Restaurant getRestaurant(int restaurantId) {

		Restaurant restaurant = null;

		Connection connection = DBConnection.getConnection();

		try {

			PreparedStatement pstmt = connection.prepareStatement(GET_QUERY);

			pstmt.setInt(1, restaurantId);

			ResultSet rs = pstmt.executeQuery();

			while (rs.next()) {
				restaurant = mapRow(rs);
			}

			return restaurant;

		} catch (SQLException e) {
			e.printStackTrace();
		}

		return null;
	}

	@Override
	public Restaurant getRestaurantByOwner(int ownerUserId) {

		Restaurant restaurant = null;

		Connection connection = DBConnection.getConnection();

		try {

			PreparedStatement pstmt = connection.prepareStatement(GET_BY_OWNER_QUERY);

			pstmt.setInt(1, ownerUserId);

			ResultSet rs = pstmt.executeQuery();

			while (rs.next()) {
				restaurant = mapRow(rs);
			}

			return restaurant;

		} catch (SQLException e) {
			e.printStackTrace();
		}

		return null;
	}

	@Override
	public void updateRestaurant(Restaurant restaurant) {

		String UPDATE_QUERY = "UPDATE restaurant SET Name=?, CuisineType=?, DeliveryTime=?, Address=?, Rating=?, IsActive=?, ImagePath=?, OwnerUserID=? WHERE RestaurantID=?";

		Connection connection = DBConnection.getConnection();

		try {

			PreparedStatement pstmt = connection.prepareStatement(UPDATE_QUERY);

			pstmt.setString(1, restaurant.getName());
			pstmt.setString(2, restaurant.getCuisineType());
			pstmt.setInt(3, restaurant.getDeliveryTime());
			pstmt.setString(4, restaurant.getAddress());
			pstmt.setDouble(5, restaurant.getRating());
			pstmt.setBoolean(6, restaurant.isActive());
			pstmt.setString(7, restaurant.getImagePath());

			if (restaurant.getOwnerUserId() != null) {
				pstmt.setInt(8, restaurant.getOwnerUserId());
			} else {
				pstmt.setNull(8, java.sql.Types.INTEGER);
			}

			pstmt.setInt(9, restaurant.getRestaurantId());

			int i = pstmt.executeUpdate();
			System.out.println(i);

		} catch (SQLException e) {
			e.printStackTrace();
		}
	}

	@Override
	public void deleteRestaurant(int restaurantId) {

		String DELETE_QUERY = "DELETE FROM restaurant WHERE RestaurantID = ?";

		Connection connection = DBConnection.getConnection();

		try {

			PreparedStatement pstmt = connection.prepareStatement(DELETE_QUERY);

			pstmt.setInt(1, restaurantId);

			int i = pstmt.executeUpdate();
			System.out.println(i);

		} catch (SQLException e) {
			e.printStackTrace();
		}
	}

	@Override
	public List<Restaurant> getAllRestaurant() {

		String GET_ALL_RESTAURANT = "SELECT * FROM restaurant";

		ArrayList<Restaurant> list = new ArrayList<>();

		Connection connection = DBConnection.getConnection();

		try {

			Statement stmt = connection.createStatement();

			ResultSet rs = stmt.executeQuery(GET_ALL_RESTAURANT);

			while (rs.next()) {
				list.add(mapRow(rs));
			}

			return list;

		} catch (SQLException e) {
			e.printStackTrace();
		}

		return null;
	}

	@Override
	public List<Restaurant> searchRestaurants(String keyword) {

		String SEARCH_QUERY = "SELECT DISTINCT r.* FROM restaurant r " +
			"LEFT JOIN menu m ON r.RestaurantID = m.RestaurantID " +
			"WHERE r.Name LIKE ? OR r.CuisineType LIKE ? OR m.ItemName LIKE ?";

		ArrayList<Restaurant> list = new ArrayList<>();

		Connection connection = DBConnection.getConnection();

		try {
			PreparedStatement pstmt = connection.prepareStatement(SEARCH_QUERY);

			String likeKeyword = "%" + keyword + "%";
			pstmt.setString(1, likeKeyword);
			pstmt.setString(2, likeKeyword);
			pstmt.setString(3, likeKeyword);

			ResultSet rs = pstmt.executeQuery();

			while (rs.next()) {
				list.add(mapRow(rs));
			}

		} catch (SQLException e) {
			e.printStackTrace();
		}

		return list;
	}

	// Shared row-mapping helper so every method builds Restaurant objects identically
	private Restaurant mapRow(ResultSet rs) throws SQLException {
		int id = rs.getInt("RestaurantID");
		String name = rs.getString("Name");
		String cuisineType = rs.getString("CuisineType");
		int deliveryTime = rs.getInt("DeliveryTime");
		String address = rs.getString("Address");
		double rating = rs.getDouble("Rating");
		boolean isActive = rs.getBoolean("IsActive");
		String imagePath = rs.getString("ImagePath");

		int ownerRaw = rs.getInt("OwnerUserID");
		Integer ownerUserId = rs.wasNull() ? null : ownerRaw;

		return new Restaurant(id, name, cuisineType, deliveryTime, address, rating, isActive, imagePath, ownerUserId);
	}
}