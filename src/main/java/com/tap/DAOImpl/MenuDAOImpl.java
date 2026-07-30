package com.tap.DAOImpl;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;
import java.util.ArrayList;
import java.util.List;

import com.tap.DAO.MenuDAO;
import com.tap.model.Menu;
import com.tap.utility.DBConnection;

public class MenuDAOImpl implements MenuDAO {

	String INSERT_QUERY = "INSERT INTO menu(RestaurantID, ItemName, Description, Price, IsAvailable, Ratings, ImagePath) "
			+ "VALUES (?, ?, ?, ?, ?, ?, ?)";

	String GET_QUERY = "SELECT * FROM menu WHERE MenuID = ?";

	@Override
	public void addMenu(Menu menu) {

		Connection connection = DBConnection.getConnection();

		try {

			PreparedStatement pstmt = connection.prepareStatement(INSERT_QUERY);

			pstmt.setInt(1, menu.getRestaurantId());
			pstmt.setString(2, menu.getItemName());
			pstmt.setString(3, menu.getDescription());
			pstmt.setDouble(4, menu.getPrice());
			pstmt.setBoolean(5, menu.isAvailable());
			pstmt.setDouble(6, menu.getRatings());
			pstmt.setString(7, menu.getImagePath());

			int i = pstmt.executeUpdate();

			System.out.println(i);

		} catch (SQLException e) {
			e.printStackTrace();
		}

	}

	@Override
	public Menu getMenu(int menuId) {

		Menu menu = null;

		Connection connection = DBConnection.getConnection();

		try {

			PreparedStatement pstmt = connection.prepareStatement(GET_QUERY);

			pstmt.setInt(1, menuId);

			ResultSet rs = pstmt.executeQuery();

			while (rs.next()) {

				int id = rs.getInt("MenuID");
				int restaurantId = rs.getInt("RestaurantID");
				String itemName = rs.getString("ItemName");
				String description = rs.getString("Description");
				double price = rs.getDouble("Price");
				boolean isAvailable = rs.getBoolean("IsAvailable");
				double ratings = rs.getDouble("Ratings");
				String imagePath = rs.getString("ImagePath");

				menu = new Menu(id, restaurantId, itemName, description, price, isAvailable, ratings, imagePath);

			}

			return menu;

		} catch (SQLException e) {
			e.printStackTrace();
		}

		return null;
	}

	@Override
	public void updateMenu(Menu menu) {

		String UPDATE_QUERY = "UPDATE menu SET RestaurantID=?, ItemName=?, Description=?, Price=?, IsAvailable=?, Ratings=?, ImagePath=? WHERE MenuID=?";

		Connection connection = DBConnection.getConnection();

		try {

			PreparedStatement pstmt = connection.prepareStatement(UPDATE_QUERY);

			pstmt.setInt(1, menu.getRestaurantId());
			pstmt.setString(2, menu.getItemName());
			pstmt.setString(3, menu.getDescription());
			pstmt.setDouble(4, menu.getPrice());
			pstmt.setBoolean(5, menu.isAvailable());
			pstmt.setDouble(6, menu.getRatings());
			pstmt.setString(7, menu.getImagePath());
			pstmt.setInt(8, menu.getMenuId());

			int i = pstmt.executeUpdate();

			System.out.println(i);

		} catch (SQLException e) {
			e.printStackTrace();
		}

	}

	@Override
	public void deleteMenu(int menuId) {

		String DELETE_QUERY = "DELETE FROM menu WHERE MenuID = ?";

		Connection connection = DBConnection.getConnection();

		try {

			PreparedStatement pstmt = connection.prepareStatement(DELETE_QUERY);

			pstmt.setInt(1, menuId);

			int i = pstmt.executeUpdate();

			System.out.println(i);

		} catch (SQLException e) {
			e.printStackTrace();
		}

	}

	@Override
	public List<Menu> getAllMenu() {

		String GET_ALL_MENU = "SELECT * FROM menu";

		ArrayList<Menu> list = new ArrayList<Menu>();

		Connection connection = DBConnection.getConnection();

		try {

			Statement stmt = connection.createStatement();

			ResultSet rs = stmt.executeQuery(GET_ALL_MENU);

			while (rs.next()) {

				int id = rs.getInt("MenuID");
				int restaurantId = rs.getInt("RestaurantID");
				String itemName = rs.getString("ItemName");
				String description = rs.getString("Description");
				double price = rs.getDouble("Price");
				boolean isAvailable = rs.getBoolean("IsAvailable");
				double ratings = rs.getDouble("Ratings");
				String imagePath = rs.getString("ImagePath");

				Menu menu = new Menu(id, restaurantId, itemName, description, price, isAvailable, ratings,
						imagePath);

				list.add(menu);

			}

			return list;

		} catch (SQLException e) {
			e.printStackTrace();
		}

		return null;
	}
	
	@Override
	public List<Menu> getAllMenusByRestaurant(int restaurantId) {

	    String GET_MENU_BY_RESTAURANT =
	            "SELECT * FROM menu WHERE RestaurantID = ?";

	    List<Menu> list = new ArrayList<>();

	    Connection connection = DBConnection.getConnection();

	    try {

	        PreparedStatement pstmt = connection.prepareStatement(GET_MENU_BY_RESTAURANT);

	        pstmt.setInt(1, restaurantId);

	        ResultSet rs = pstmt.executeQuery();

	        while (rs.next()) {

	            Menu menu = new Menu(
	                    rs.getInt("MenuID"),
	                    rs.getInt("RestaurantID"),
	                    rs.getString("ItemName"),
	                    rs.getString("Description"),
	                    rs.getDouble("Price"),
	                    rs.getBoolean("IsAvailable"),
	                    rs.getDouble("Ratings"),
	                    rs.getString("ImagePath")
	            );

	            list.add(menu);
	        }

	    } catch (SQLException e) {
	        e.printStackTrace();
	    }

	    return list;
	}

}

