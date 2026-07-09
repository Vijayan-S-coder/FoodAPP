package com.food.Model;

public class Menu {
	
	private int menuId;
	private String name;
	private double price;
	private String category;
	private int restaurantId;
	private String menuImg;

	public Menu() {
		super();
	}
	
	public Menu(String name, double price, String category) {
		super();
		this.name = name;
		this.price = price;
		this.category = category;
	}
	

	public Menu(int menuId, String name, double price, String category,int restaurantId,String menuImg) {
		super();
		this.menuId = menuId;
		this.name = name;
		this.price = price;
		this.category = category;
		this.restaurantId = restaurantId;
		this.menuImg = menuImg;
	}


	public Menu(String name, double price, String category,int restaurantId, String menuImg) {
		this.name = name;
		this.price = price;
		this.category = category;
		this.restaurantId = restaurantId;
		this.menuImg = menuImg;
	}

	public int getMenuId() {
		return menuId;
	}

	public void setMenuId(int menuId) {
		this.menuId = menuId;
	}

	public String getName() {
		return name;
	}

	public void setName(String name) {
		this.name = name;
	}

	public double getPrice() {
		return price;
	}

	public void setPrice(double price) {
		this.price = price;
	}

	public String getCategory() {
		return category;
	}

	public void setCategory(String category) {
		this.category = category;
	}
	
	public int getRestaurantId() {
		return restaurantId;
	}

	public void setRestaurantId(int restaurantId) {
		this.restaurantId = restaurantId;
	}
	

	public String getMenuImg() {
		return menuImg;
	}

	public void setMenuImg(String menuImg) {
		this.menuImg = menuImg;
	}

	@Override
	public String toString() {
		return "Menu [menuId=" + menuId + ", restaurantId= " + restaurantId +", name=" + name + ", price=" + price + ", category=" + category + ", menu image = " + menuImg + "]";
	}

	public static void main(String[] args) {
		
		
	}
}
