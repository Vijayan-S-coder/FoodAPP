package com.food.DAOImpl;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;
import java.util.ArrayList;
import java.util.List;

import com.food.DAO.MenuDAO;
import com.food.Model.Menu;
import com.food.utility.DBConnection;

public class MenuDAOImpl implements MenuDAO {

	private static final String INSERT_QUERY = "INSERT INTO `menuitems`(`name`,`price`,`category`,`restaurantId`,`image_url`) " + "VALUES (?,?,?,?,?); ";
	private static final String GET_MENU = "SELECT * FROM `menuitems` " + "WHERE menuId = ? ";
	private static final String GET_ALL_MENU = "SELECT * FROM `menuitems`;";
	private static final String UPDATE_MENU = "UPDATE `menuitems` set name = ?, price = ? , category = ? , restaurantId = ? , image_url = ? "
			+ "WHERE menuId = ? ";
	private static final String DELETE_MENU = "DELETE FROM `menuitems` WHERE menuId = ? ";
	private static final String GET_MENU_BY_RESTAURANT_ID = "SELECT * FROM `menuitems` " + "WHERE restaurantId = ? ";

	@Override
	public void addMenu(Menu menu) {

		try (Connection connection = DBConnection.getConnection();
				PreparedStatement st = connection.prepareStatement(INSERT_QUERY);

				) {

			st.setString(1, menu.getName());
			st.setDouble(2, menu.getPrice());
			st.setString(3, menu.getCategory());
			st.setInt(4, menu.getRestaurantId());
			st.setString(5, menu.getMenuImg());

			int row = st.executeUpdate();

			if (row > 0) {
				System.out.println("Menu added successfully...");
			}

		} catch (SQLException e) {
			e.printStackTrace();
		}

	}

	@Override
	public Menu getMenu(int menuId) {

		Menu menu = new Menu();

		try (Connection connection = DBConnection.getConnection();
				PreparedStatement st = connection.prepareStatement(GET_MENU);) {

			st.setInt(1, menuId);

			ResultSet result = st.executeQuery();

			if (result.next()) {
				int id = result.getInt("menuId");
				String name = result.getString("name");
				double price = result.getDouble("price");
				String category = result.getString("category");
				int resId = result.getInt("restaurantId");
				String menuImg = result.getString("image_url");

				menu = new Menu(id, name, price, category, resId, menuImg);

			}
		} catch (SQLException e) {
			e.printStackTrace();
		}
		return menu;
	}

	@Override
	public List<Menu> getAllMenu() {

		List<Menu> menuList = new ArrayList<Menu>();

		try (Connection connection = DBConnection.getConnection(); Statement st = connection.createStatement();) {

			ResultSet result = st.executeQuery(GET_ALL_MENU);

			while (result.next()) {
				int menuId = result.getInt("menuId");
				String name = result.getString("name");
				double price = result.getDouble("price");
				String category = result.getString("category");
				int restaurantId = result.getInt("restaurantId");
				String menuImg = result.getString("image_url");

				Menu menu = new Menu(menuId, name, price, category, restaurantId, menuImg);
				menuList.add(menu);
			}

		} catch (SQLException e) {
			e.printStackTrace();
		}

		return menuList;
	}

	@Override
	public boolean updateMenu(Menu menu) {

		boolean isUpdated = false;

		try (Connection connection = DBConnection.getConnection();
				PreparedStatement st = connection.prepareStatement(UPDATE_MENU);) {

			st.setString(1, menu.getName());
			st.setDouble(2, menu.getPrice());
			st.setString(3, menu.getCategory());
			st.setInt(4, menu.getRestaurantId());
			st.setString(5, menu.getMenuImg());
			st.setInt(6, menu.getMenuId());

			int res = st.executeUpdate();

			if (res > 0) {
				isUpdated = true;
			}

		} catch (SQLException e) {
			e.printStackTrace();
		}

		return isUpdated;
	}

	@Override
	public boolean deleteMenu(int menuId) {

		boolean isDeleted = false;

		try (Connection connection = DBConnection.getConnection();
				PreparedStatement st = connection.prepareStatement(DELETE_MENU);) {

			st.setInt(1, menuId);
			int res = st.executeUpdate();

			if (res > 0) {
				isDeleted = true;
			}

		} catch (SQLException e) {
			e.printStackTrace();
		}

		return isDeleted;
	}

	public List<Menu> getMenuByRestaurant(int restaurantId) {

		List<Menu> menuList = new ArrayList<Menu>();

		try (Connection connection = DBConnection.getConnection(); PreparedStatement st = connection.prepareStatement(GET_MENU_BY_RESTAURANT_ID);) {

			st.setInt(1,restaurantId);
			ResultSet result = st.executeQuery();
			

			while (result.next()) {
				int menuId = result.getInt("menuId");
				String name = result.getString("name");
				double price = result.getDouble("price");
				String category = result.getString("category");
				String menuImg = result.getString("image_url");

				Menu menu = new Menu(menuId, name, price, category, restaurantId, menuImg);
				menuList.add(menu);
			}

		} catch (SQLException e) {
			e.printStackTrace();
		}

		return menuList;

	}

}
