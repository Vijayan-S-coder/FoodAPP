package com.food.DAO;

import java.util.List;

import com.food.Model.Order;

public interface OrderDAO {
	
	int addOrder(Order order);
	Order getOrder(int orderId);
	List<Order> getAllOrders();
	boolean updateOrderStatus(int orderId, String status);
	List<Order> getAllOrdersByUserId(int userId);
	List<Order> getAllOrdersByRestaurant(int restaurantId);
	
}
