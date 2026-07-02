package com.food.DAOImpl;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;
import java.sql.Timestamp;
import java.util.ArrayList;
import java.util.List;

import com.food.DAO.UserDAO;
import com.food.Model.User;
import com.food.utility.DBConnection;

public class UserDAOImpl implements UserDAO {

	private static final String SELECT_USER = "SELECT * FROM users " + "WHERE userId = ? ";
	private static final String INSERT_QUERY = "INSERT INTO users(userName,password,email,address,role) "
			+ "values (?,?,?,?,?) ";
	private static final String UPDATE_QUERY = "UPDATE users SET userName = ?,password = ?,email = ?,address = ?, role = ?,createdDate = ?,lastLoginDate = ? "
			+ "where userId = ? ";
	private static final String DELETE_QUERY = "DELETE FROM users " + "WHERE userId = ?";
	private static final String GET_ALL_USERS = "SELECT * FROM users";
	private static final String GET_USER_BY_USERNAME = "SELECT * FROM users " + "WHERE email = ? ";

	@Override
	public boolean addUser(User user) {

		boolean isAdded = false;

		try (Connection connection = DBConnection.getConnection();
				PreparedStatement statement = connection.prepareStatement(INSERT_QUERY);

		) {

			statement.setString(1, user.getUserName());
			statement.setString(2, user.getPassword());
			statement.setString(3, user.getEmail());
			statement.setString(4, user.getAddress());
			statement.setString(5, user.getRole());

			int i = statement.executeUpdate();

			if (i > 0) {
				isAdded = true;
			}

		} catch (SQLException e) {
			e.printStackTrace();
		}

		return isAdded;
	}

	@Override
	public User getUser(int userId) {

		User user = null;

		try (Connection connection = DBConnection.getConnection();
				PreparedStatement st = connection.prepareStatement(SELECT_USER);) {

			st.setInt(1, userId);

			ResultSet i = st.executeQuery();

			while (i.next()) {
				int id = i.getInt("userId");
				String userName = i.getString("userName");
				String password = i.getString("password");
				String email = i.getString("email");
				String address = i.getString("address");
				String role = i.getString("role");
				Timestamp createdDate = i.getTimestamp("createdDate");
				Timestamp lastLoginDate = i.getTimestamp("lastLoginDate");

				user = new User(id, userName, password, email, address, role, createdDate, lastLoginDate);
			}

		} catch (SQLException e) {
			e.printStackTrace();
		}
		return user;
	}

	@Override
	public boolean updateUser(User user) {

		boolean isUpdated = false;

		try (Connection connection = DBConnection.getConnection();
				PreparedStatement st = connection.prepareStatement(UPDATE_QUERY);

		) {

			st.setString(1, user.getUserName());
			st.setString(2, user.getPassword());
			st.setString(3, user.getEmail());
			st.setString(4, user.getAddress());
			st.setString(5, user.getRole());
			st.setTimestamp(6, user.getCreatedDate());
			st.setTimestamp(7, user.getLastLoginDate());

			st.setInt(8, user.getUserId());

			int row = st.executeUpdate();

			if (row > 0) {
				isUpdated = true;
			}

		} catch (SQLException e) {
			e.printStackTrace();
		}

		return isUpdated;

	}

	@Override
	public boolean deleteUser(int userId) {

		boolean isDeleted = false;

		try (Connection connection = DBConnection.getConnection();
				PreparedStatement st = connection.prepareStatement(DELETE_QUERY);

		) {

			st.setInt(1, userId);
			int row = st.executeUpdate();

			if (row > 0) {
				isDeleted = true;
			}

		} catch (SQLException e) {
			e.printStackTrace();
		}

		return isDeleted;
	}

	@Override
	public List<User> getAllUsers() {

		List<User> users = new ArrayList<User>();

		try (Connection connection = DBConnection.getConnection(); Statement st = connection.createStatement();

		) {

			ResultSet result = st.executeQuery(GET_ALL_USERS);

			while (result.next()) {
				int userId = result.getInt("userId");
				String userName = result.getString("userName");
				String password = result.getString("password");
				String email = result.getString("email");
				String address = result.getString("address");
				String role = result.getString("role");
				Timestamp createdDate = result.getTimestamp("createdDate");
				Timestamp lastLoginDate = result.getTimestamp("lastLoginDate");

				User user = new User(userId, userName, password, email, address, role, createdDate, lastLoginDate);
				users.add(user);

			}

		} catch (SQLException e) {
			e.printStackTrace();
		}

		return users;
	}

	@Override
	public User getUserByEmail(String email) {

		User user = null ;
		
		try (Connection con = DBConnection.getConnection();
				PreparedStatement st = con.prepareStatement(GET_USER_BY_USERNAME);

		) {

			st.setString(1, email);
			ResultSet res = st.executeQuery();

			if (res.next()) {
				int id = res.getInt("userId");
				String username = res.getString("userName");
				String password = res.getString("password");
				String e_mail = res.getString("email");
				String address = res.getString("address");
				String role = res.getString("role");
				Timestamp createdDate = res.getTimestamp("createdDate");
				Timestamp lastLoginDate = res.getTimestamp("lastLoginDate");

				user = new User(id, username, password, e_mail, address, role, createdDate, lastLoginDate);
			}

		} catch (SQLException e) {
			e.printStackTrace();
		}
		return user;
	}

}
