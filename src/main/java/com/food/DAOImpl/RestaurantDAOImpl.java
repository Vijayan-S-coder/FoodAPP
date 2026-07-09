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

	private static final String INSERT_QUERY = "INSERT INTO restaurants(name,cuisine_type,rating,address,image_url,ownerId) VALUES (?,?,?,?,?,?); ";
	private static final String GET_ALL_RESTAURANT = "SELECT * FROM `restaurants`";
	private static final String GET_RESTAURANT = "SELECT * FROM `restaurants` WHERE restaurantId = ? ";
	private static final String UPDATE_RESTAURANT = "UPDATE `restaurants` SET name = ?, cuisine_type = ?, rating = ?, address = ?,image_url = ?, ownerId = ? where restaurantId = ?";
	private static final String DELETE_RESTAURANT = "DELETE FROM `restaurants` WHERE restaurantId = ?";
	private static final String GET_RESTAURANT_BY_OWNER = "SELECT * FROM `restaurants` WHERE ownerId = ? ";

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
			statement.setInt(6, restaurant.getOwnerId());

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
				int ownerId = res.getInt("ownerId");

				Restaurant restaurant = new Restaurant(restaurantId, name, cusineType, rating, address,imageURL,ownerId);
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
				String imageURL = res.getString("image_url");
				int ownerId = res.getInt("ownerId");
				
				restaurant = new Restaurant(id, name, cusineType, rating, address,imageURL,ownerId);
			}

		} catch (SQLException e) {
			e.printStackTrace();
		}

		return restaurant;
	}
	
	@Override
	public List<Restaurant> getAllRestaurantsByOwner(int ownerId) {
		
		List<Restaurant> restaurants = new ArrayList<Restaurant>();
		
		try (Connection connection = DBConnection.getConnection();
				PreparedStatement st = connection.prepareStatement(GET_RESTAURANT_BY_OWNER);) {
			
			st.setInt(1, ownerId);
			ResultSet res = st.executeQuery();
			while (res.next()) {
				int id = res.getInt("restaurantId");
				String name = res.getString("name");
				String cusineType = res.getString("cuisine_type");
				double rating = res.getDouble("rating");
				String address = res.getString("address");
				String imageURL = res.getString("image_url");
				
				Restaurant restaurant = new Restaurant(id, name, cusineType, rating, address,imageURL,ownerId);
				restaurants.add(restaurant);
			}
			
		} catch (SQLException e) {
			e.printStackTrace();
		}
		
		return restaurants;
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
			st.setString(5, restaurant.getImageURL());
			st.setInt(6, restaurant.getOwnerId());
			st.setInt(7, restaurant.getRestaurantId());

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
