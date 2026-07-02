package com.food.DAOImpl;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;
import java.util.ArrayList;
import java.util.List;

import com.food.DAO.RestaurantDAO;
import com.food.Model.Restaurant;
import com.food.utility.DBConnection;

public class RestaurantDAOImpl implements RestaurantDAO {

	private static final String INSERT_QUERY = "INSERT INTO restaurants(name,cuisine_type,rating,address) VALUES (?,?,?,?); ";
	private static final String GET_ALL_RESTAURANT = "SELECT * FROM `restaurants`";
	private static final String GET_RESTAURANT = "SELECT * FROM `restaurants` WHERE restaurantId = ? ";
	private static final String UPDATE_RESTAURANT = "UPDATE `restaurants` SET name = ?, cuisine_type = ?, rating = ?, address = ?,image_url = ? where restaurantId = ?";
	private static final String DELETE_RESTAURANT = "DELETE FROM `restaurants` WHERE restaurantId = ?";

	@Override
	public boolean addRestaurant(Restaurant restaurant) {

		boolean isAdded = false;

		try (Connection connection = DBConnection.getConnection();
				PreparedStatement statement = connection.prepareStatement(INSERT_QUERY);) {

			statement.setString(1, restaurant.getName());
			statement.setString(2, restaurant.getCuisine_type());
			statement.setDouble(3, restaurant.getRating());
			statement.setString(4, restaurant.getAddress());
			statement.setString(5, restaurant.getImageURL());

			int res = statement.executeUpdate();
			if (res > 0) {
				isAdded = true;
			}

		} catch (SQLException e) {
			e.printStackTrace();
		}

		return isAdded;
	}

	@Override
	public List<Restaurant> getAllRestaurants() {

		List<Restaurant> restaurantList = new ArrayList<Restaurant>();

		try (Connection connection = DBConnection.getConnection(); Statement st = connection.createStatement();) {

			ResultSet res = st.executeQuery(GET_ALL_RESTAURANT);

			while (res.next()) {
				int restaurantId = res.getInt("restaurantId");
				String name = res.getString("name");
				String cusineType = res.getString("cuisine_type");
				double rating = res.getDouble("rating");
				String address = res.getString("address");
				String imageURL = res.getString("image_url");

				Restaurant restaurant = new Restaurant(restaurantId, name, cusineType, rating, address,imageURL);
				restaurantList.add(restaurant);

			}

		} catch (SQLException e) {
			e.printStackTrace();
		}

		return restaurantList;
	}

	@Override
	public Restaurant getRestaurant(int restaurantId) {

		Restaurant restaurant = null;

		try (Connection connection = DBConnection.getConnection();
				PreparedStatement st = connection.prepareStatement(GET_RESTAURANT);) {

			st.setInt(1, restaurantId);
			ResultSet res = st.executeQuery();
			if (res.next()) {
				int id = res.getInt("restaurantId");
				String name = res.getString("name");
				String cusineType = res.getString("cuisine_type");
				double rating = res.getDouble("rating");
				String address = res.getString("address");
				String imageURL = res.getString("imageURL");
				
				restaurant = new Restaurant(id, name, cusineType, rating, address,imageURL);
			}

		} catch (SQLException e) {
			e.printStackTrace();
		}

		return restaurant;
	}

	@Override
	public boolean updateRestaurant(Restaurant restaurant) {

		boolean isUpdated = false;

		try (Connection connection = DBConnection.getConnection();
				PreparedStatement st = connection.prepareStatement(UPDATE_RESTAURANT);

		) {
			st.setString(1, restaurant.getName());
			st.setString(2, restaurant.getCuisine_type());
			st.setDouble(3, restaurant.getRating());
			st.setString(4, restaurant.getAddress());
			st.setInt(5, restaurant.getRestaurantId());
			st.setString(5, restaurant.getImageURL());

			int rows = st.executeUpdate();

			if (rows > 0) {
				isUpdated = true;
			}

		} catch (SQLException e) {
			e.printStackTrace();
		}

		return isUpdated;
	}

	@Override
	public boolean deleteRestaurant(int id) {

		boolean isDeleted = false;

		try (Connection connection = DBConnection.getConnection();
				PreparedStatement st = connection.prepareStatement(DELETE_RESTAURANT);

		) {

			st.setInt(1, id);
			int res = st.executeUpdate();

			if (res > 0) {
				isDeleted = true;
			}

		} catch (SQLException e) {
			e.printStackTrace();
		}

		return isDeleted;
	}

}
