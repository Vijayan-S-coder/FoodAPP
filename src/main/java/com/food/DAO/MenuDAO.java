package com.food.DAO;

import java.util.List;

import com.food.Model.Menu;

public interface MenuDAO {
	
	void addMenu(Menu menu);
	Menu getMenu(int menuId);
	List<Menu> getAllMenu();
	boolean updateMenu(Menu menu);
	boolean deleteMenu(int menuId);
	
}
