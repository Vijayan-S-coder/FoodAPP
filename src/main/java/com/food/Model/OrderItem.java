package com.food.Model;

public class OrderItem {
	
	private int orderitemId;
	private int orderId;
	private int menuId;
	private int quantity;
	private double totalItem;
	
	public OrderItem() {
		super();
	}

	public OrderItem(int orderId, int menuId, int quantity, double totalItem) {
		super();
		this.orderId = orderId;
		this.menuId = menuId;
		this.quantity = quantity;
		this.totalItem = totalItem;
	}

	public OrderItem(int orderitemId, int orderId, int menuId, int quantity, double totalItem) {
		super();
		this.orderitemId = orderitemId;
		this.orderId = orderId;
		this.menuId = menuId;
		this.quantity = quantity;
		this.totalItem = totalItem;
	}

	public int getOrderitemId() {
		return orderitemId;
	}

	public void setOrderitemId(int orderitemId) {
		this.orderitemId = orderitemId;
	}

	public int getOrderId() {
		return orderId;
	}

	public void setOrderId(int orderId) {
		this.orderId = orderId;
	}

	public int getMenuId() {
		return menuId;
	}

	public void setMenuId(int menuId) {
		this.menuId = menuId;
	}

	public int getQuantity() {
		return quantity;
	}

	public void setQuantity(int quantity) {
		this.quantity = quantity;
	}

	public double getTotalItem() {
		return totalItem;
	}

	public void setTotalItem(double totalItem) {
		this.totalItem = totalItem;
	}

	@Override
	public String toString() {
		return "OrderItem [orderitemId=" + orderitemId + ", orderId=" + orderId + ", menuId=" + menuId + ", quantity="
				+ quantity + ", totalItem=" + totalItem + "]";
	}
	
	
}
