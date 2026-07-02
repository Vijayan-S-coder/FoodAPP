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

	private static final String INSERT_QUERY = "INSERT INTO `orders`(userId,restaurantId,totalAmount,status,paymentMethod) "
			+ "VALUES(?,?,?,?,?) ";
	private static final String GET_ORDER = "SELECT * FROM orders " + "WHERE orderId = ? ";
	private static final String GET_ALL_ORDERS = "SELECT * FROM orders";
	private static final String STATUS_UPDATE = "UPDATE orders SET status = ? " + "WHERE orderId = ? ";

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

				order = new Order(id, userId, restaurantId, orderDate, totalAmount, status, paymentMethod);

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

				Order order = new Order(id, userId, restaurantId, orderDate, totalAmount, status, paymentMethod);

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
