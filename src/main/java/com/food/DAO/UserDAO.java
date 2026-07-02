package com.food.DAO;

import java.util.List;

import com.food.Model.User;

public interface UserDAO {
	
	boolean addUser(User user);
	User getUser(int userId);
	User getUserByEmail(String email);
	boolean updateUser(User user);
	boolean deleteUser(int userId);
	List<User> getAllUsers();
	
	
}
