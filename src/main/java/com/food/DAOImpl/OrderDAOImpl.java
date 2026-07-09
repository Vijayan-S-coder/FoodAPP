package com.food.DAOImpl;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;
import java.sql.Timestamp;
import java.util.ArrayList;
import java.util.List;

import com.food.DAO.OrderDAO;
import com.food.Model.Order;
import com.food.utility.DBConnection;

public class OrderDAOImpl implements OrderDAO {

	private static final String INSERT_QUERY = "INSERT INTO `orders`(userId,restaurantId,totalAmount,status,paymentMethod,deliveryAddress) "
			+ "VALUES(?,?,?,?,?,?) ";
	private static final String GET_ORDER = "SELECT * FROM orders " + "WHERE orderId = ? ";
	private static final String GET_ALL_ORDERS = "SELECT * FROM orders";
	private static final String STATUS_UPDATE = "UPDATE orders SET status = ? " + "WHERE orderId = ? ";
	private static final String GET_ALL_ORDERS_BY_USER_ID = "SELECT * FROM orders WHERE userId = ?";
	private static final String GET_ALL_ORDERS_BY_RESTAURANT = "SELECT * FROM orders WHERE restaurantId = ?";

	@Override
	public int addOrder(Order order) {
		
		int generatedOrderId = 0;
		
		boolean isAdded = false;
		try (Connection connection = DBConnection.getConnection();
				PreparedStatement st = connection.prepareStatement(INSERT_QUERY,Statement.RETURN_GENERATED_KEYS);

		) {

			st.setInt(1, order.getUserId());
			st.setInt(2, order.getRestaurantId());
			st.setDouble(3, order.getTotalAmount());
			st.setString(4, order.getStatus());
			st.setString(5, order.getPaymentMethod());
			st.setString(6, order.getDeliveryAddress());

			int row = st.executeUpdate();

			if (row > 0) {
				ResultSet rs = st.getGeneratedKeys();
				if(rs.next()) {
					generatedOrderId = rs.getInt(1);
					return generatedOrderId;
				}
			}

		} catch (SQLException e) {
			e.printStackTrace();
		}
		return 0;
	}

	@Override
	public Order getOrder(int orderId) {

		Order order = null;

		try (Connection connection = DBConnection.getConnection();
				PreparedStatement st = connection.prepareStatement(GET_ORDER);

		) {

			st.setInt(1, orderId);
			ResultSet result = st.executeQuery();

			if (result.next()) {
				int id = result.getInt("orderId");
				int userId = result.getInt("userId");
				int restaurantId = result.getInt("restaurantId");
				Timestamp orderDate = result.getTimestamp("orderDate");
				double totalAmount = result.getDouble("totalAmount");
				String status = result.getString("status");
				String paymentMethod = result.getString("paymentMethod");
				String deliveryAddress = result.getString("delivery_address");

				order = new Order(id, userId, restaurantId, orderDate, totalAmount, status, paymentMethod,deliveryAddress);

			}

		} catch (SQLException e) {
			e.printStackTrace();
		}

		return order;
	}

	@Override
	public List<Order> getAllOrders() {

		List<Order> orders = new ArrayList<Order>();

		try (Connection connection = DBConnection.getConnection();
				Statement st = connection.createStatement();
				ResultSet result = st.executeQuery(GET_ALL_ORDERS);

		) {

			while (result.next()) {
				int id = result.getInt("orderId");
				int userId = result.getInt("userId");
				int restaurantId = result.getInt("restaurantId");
				Timestamp orderDate = result.getTimestamp("orderDate");
				double totalAmount = result.getDouble("totalAmount");
				String status = result.getString("status");
				String paymentMethod = result.getString("paymentMethod");
				String deliveryAddress = result.getString("delivery_address");

				Order order = new Order(id, userId, restaurantId, orderDate, totalAmount, status, paymentMethod,deliveryAddress);

				orders.add(order);
			}

		} catch (SQLException e) {
			e.printStackTrace();
		}

		return orders;
	}
	@Override
	public List<Order> getAllOrdersByRestaurant(int restaurantId) {
		
		List<Order> orders = new ArrayList<Order>();
		
		try (Connection connection = DBConnection.getConnection();
				PreparedStatement statement = connection.prepareStatement(GET_ALL_ORDERS_BY_RESTAURANT);
				
				) {
			statement.setInt(1, restaurantId);
			ResultSet result = statement.executeQuery();
			
			while (result.next()) {
				int id = result.getInt("orderId");
				int userId = result.getInt("userId");
				Timestamp orderDate = result.getTimestamp("orderDate");
				double totalAmount = result.getDouble("totalAmount");
				String status = result.getString("status");
				String paymentMethod = result.getString("paymentMethod");
				String deliveryAddress = result.getString("delivery_address");
				
				Order order = new Order(id, userId, restaurantId, orderDate, totalAmount, status, paymentMethod,deliveryAddress);
				
				orders.add(order);
			}
			
		} catch (SQLException e) {
			e.printStackTrace();
		}
		
		return orders;
	}
	
	@Override
	public List<Order> getAllOrdersByUserId(int userId) {
		
		List<Order> orders = new ArrayList<Order>();
		
		try (Connection connection = DBConnection.getConnection();
				PreparedStatement st = connection.prepareStatement(GET_ALL_ORDERS_BY_USER_ID);
				
				) {
			st.setInt(1,userId);
			ResultSet result = st.executeQuery();
			
			while (result.next()) {
				int id = result.getInt("orderId");
				int restaurantId = result.getInt("restaurantId");
				Timestamp orderDate = result.getTimestamp("orderDate");
				double totalAmount = result.getDouble("totalAmount");
				String status = result.getString("status");
				String paymentMethod = result.getString("paymentMethod");
				String deliveryAddress = result.getString("delivery_address");
				
				Order order = new Order(id, userId, restaurantId, orderDate, totalAmount, status, paymentMethod,deliveryAddress);
				
				orders.add(order);
			}
			
		} catch (SQLException e) {
			e.printStackTrace();
		}
		
		return orders;
	}

	@Override
	public boolean updateOrderStatus(int orderId, String status) {

		boolean isStatusUpdated = false;

		try (Connection connection = DBConnection.getConnection();
				PreparedStatement st = connection.prepareStatement(STATUS_UPDATE);

		) {

			st.setString(1, status);
			st.setInt(2, orderId);

			int row = st.executeUpdate();
			if (row > 0) {
				isStatusUpdated = true;
			}

		} catch (SQLException e) {
			e.printStackTrace();
		}

		return isStatusUpdated;
	}

}
