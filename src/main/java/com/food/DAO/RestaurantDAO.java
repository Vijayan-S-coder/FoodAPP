package com.food.DAO;

import java.util.List;

import com.food.Model.Restaurant;

public interface RestaurantDAO {
	
	boolean addRestaurant(Restaurant restaurant);
	List<Restaurant> getAllRestaurants();
	Restaurant getRestaurant(int restaurantId);
	boolean updateRestaurant(Restaurant restaurant);
	boolean deleteRestaurant(int restaurantId);
	List<Restaurant> getAllRestaurantsByOwner(int ownerId);
	
	
}
