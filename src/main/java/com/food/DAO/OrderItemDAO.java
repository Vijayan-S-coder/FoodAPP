package com.food.DAO;

import java.util.List;

import com.food.Model.OrderItem;

public interface OrderItemDAO {

	boolean addOrderItem(OrderItem orderitem);
	OrderItem getOrderItem(int orderitemId);
	List<OrderItem> getAllOrderItems();
	List<OrderItem> getOrderItemByOrderId(int orderId);
}
