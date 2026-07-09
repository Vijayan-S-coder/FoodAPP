package com.food.DAOImpl;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;
import java.util.ArrayList;
import java.util.List;

import com.food.DAO.OrderItemDAO;
import com.food.Model.OrderItem;
import com.food.utility.DBConnection;

public class OrderItemDAOImpl implements OrderItemDAO{

	private static final String ADD_ORDERITEM = "INSERT INTO orderitems(orderId,menuId,quantity,itemTotal) "
			+ "VALUES (?,?,?,?) ";
	private static final String GET_ORDERITEM = "SELECT * FROM orderitems "
			+ "WHERE orderitemId = ? ";
	private static final String GET_ALL_ORDERITEM = "SELECT * FROM orderitems";
	private static final String GET_ORDERITEM_ORDER_ID = "SELECT * FROM orderitems WHERE orderId = ? ";

	@Override
	public boolean addOrderItem(OrderItem orderitem) {

		boolean isAdded = false;
		
		try(
				Connection connection = DBConnection.getConnection();
				PreparedStatement st = connection.prepareStatement(ADD_ORDERITEM);
				
				) {
			
			st.setInt(1, orderitem.getOrderId());
			st.setInt(2, orderitem.getMenuId());
			st.setInt(3, orderitem.getQuantity());
			st.setDouble(4, orderitem.getTotalItem());
			
			int row = st.executeUpdate();
			
			if(row > 0) {
				isAdded = true;
			}
			
		} catch (SQLException e) {
			e.printStackTrace();
		}
		
		return isAdded;
	}

	@Override
	public OrderItem getOrderItem(int orderitemId) {

		OrderItem orderitem = null;
		
		
		try (
				Connection connection = DBConnection.getConnection();
				PreparedStatement st = connection.prepareStatement(GET_ORDERITEM);

				){
			
			st.setInt(1, orderitemId);
			ResultSet res = st.executeQuery();
			
			if(res.next()) {
				int orderItemId = res.getInt("orderitemId");
				int orderId = res.getInt("orderId");
				int menuId = res.getInt("menuId");
				int quantity = res.getInt("quantity");
				double totalItem = res.getDouble("itemTotal");
				
				orderitem = new OrderItem(orderItemId,orderId,menuId,quantity,totalItem);
			}
			
		} catch (SQLException e) {
			e.printStackTrace();
		}
		
		return orderitem;
	}
	
	@Override
	public List<OrderItem> getOrderItemByOrderId(int orderId) {
		
		List<OrderItem> items = new ArrayList<>();
		
		
		try (
				Connection connection = DBConnection.getConnection();
				PreparedStatement st = connection.prepareStatement(GET_ORDERITEM_ORDER_ID);
				
				){
			
			st.setInt(1, orderId);
			ResultSet res = st.executeQuery();
			
			while(res.next()) {
				int orderItemId = res.getInt("orderitemId");
				int menuId = res.getInt("menuId");
				int quantity = res.getInt("quantity");
				double totalItem = res.getDouble("itemTotal");
				
				items.add(new OrderItem(orderItemId,orderId,menuId,quantity,totalItem));
			}
			
		} catch (SQLException e) {
			e.printStackTrace();
		}
		
		return items;
	}

	@Override
	public List<OrderItem> getAllOrderItems() {

		List<OrderItem> allOrderitem = new ArrayList<OrderItem>();
		
		
		try(
				Connection connection = DBConnection.getConnection();
				Statement st = connection.createStatement();
				
				) {
		
			ResultSet res = st.executeQuery(GET_ALL_ORDERITEM);
			
			while(res.next()) {
				int orderItemId = res.getInt("orderitemId");
				int orderId = res.getInt("orderId");
				int menuId = res.getInt("menuId");
				int quantity = res.getInt("quantity");
				double totalItem = res.getDouble("itemTotal");
				
				OrderItem orderitem = new OrderItem(orderItemId,orderId,menuId,quantity,totalItem);
				allOrderitem.add(orderitem);
			}
			
		} catch (SQLException e) {
			e.printStackTrace();
		}
		
		return allOrderitem;
	}

	
	
}
