package com.food.Model;

import java.util.HashMap;
import java.util.Map;

public class Cart {

	private HashMap<Integer, CartItem> items;

	public Cart() {

		this.items = new HashMap<Integer, CartItem>();

	}

	public HashMap<Integer, CartItem> getItems() {
		return items;
	}

	public void addItem(CartItem item) {

		if (this.items.containsKey(item.getMenuId())) {

			CartItem existingCartItem = this.items.get(item.getMenuId());

			int updatedQuantity = existingCartItem.getQuantity() + 1;

			existingCartItem.setQuantity(updatedQuantity);

		} else {
			items.put(item.getMenuId(), item);
		}
	}

	public void updateItem(int menuId, int quantity) {

		if (this.items.containsKey(menuId)) {

			if (quantity <= 0) {
				removeItem(menuId);
			} else {
				CartItem item = items.get(menuId);
				item.setQuantity(quantity);
			}
		}
	}

	public void removeItem(int menuId) {
		if (this.items.containsKey(menuId)) {
			this.items.remove(menuId);
		}
	}
	
}
