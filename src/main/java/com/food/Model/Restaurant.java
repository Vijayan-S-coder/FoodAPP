package com.food.Model;

public class Restaurant {
	private int restaurantId;
	private String name;
	private String cuisine_type;
	private double rating;
	private String address;
	private String imageURL;

	public Restaurant() {
		super();
	}

	public Restaurant(int restaurantId, String name, String cuisine_type, double rating, String address,String imageURL) {
		super();
		this.restaurantId = restaurantId;
		this.name = name;
		this.cuisine_type = cuisine_type;
		this.rating = rating;
		this.address = address;
		this.imageURL = imageURL;
		
	}

	public int getRestaurantId() {
		return restaurantId;
	}

	public void setRestaurantId(int restaurantId) {
		this.restaurantId = restaurantId;
	}

	public String getName() {
		return name;
	}

	public void setName(String name) {
		this.name = name;
	}

	public String getCuisine_type() {
		return cuisine_type;
	}

	public void setCuisine_type(String cuisine_type) {
		this.cuisine_type = cuisine_type;
	}

	public double getRating() {
		return rating;
	}

	public void setRating(double rating) {
		this.rating = rating;
	}

	public String getAddress() {
		return address;
	}

	public void setAddress(String address) {
		this.address = address;
	}
	

	public String getImageURL() {
		return imageURL;
	}

	public void setImageURL(String imageURL) {
		this.imageURL = imageURL;
	}

	@Override
	public String toString() {
		return "Restaurant [restaurantId=" + restaurantId + ", name=" + name + ", cuisine_type=" + cuisine_type + ", rating=" + rating
				+ ", address=" + address + "imageURL=" + imageURL + "]";
	}

	
}
