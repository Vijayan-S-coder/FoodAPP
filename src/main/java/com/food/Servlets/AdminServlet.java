package com.food.Servlets;

import java.io.IOException;
import java.util.List;

import com.food.DAOImpl.OrderDAOImpl;
import com.food.DAOImpl.RestaurantDAOImpl;
import com.food.DAOImpl.UserDAOImpl;
import com.food.Model.Order;
import com.food.Model.Restaurant;
import com.food.Model.User;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/AdminServlet")
public class AdminServlet extends HttpServlet {

	@Override
	protected void service(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		
		HttpSession session = req.getSession();
		User user = (User)session.getAttribute("user");
		
		RestaurantDAOImpl restaurantDAOImpl = new RestaurantDAOImpl();
		OrderDAOImpl orderDAOImpl = new OrderDAOImpl();
		UserDAOImpl userDAOImpl = new UserDAOImpl();
		
		if(user != null && user.getRole().equalsIgnoreCase("Admin")) {
			
			List<User> users = userDAOImpl.getAllUsers();
			List<Restaurant> restaurants = restaurantDAOImpl.getAllRestaurants();
			List<Order> orders = orderDAOImpl.getAllOrders();
			
			double totalAmount = 0;
			
			for(Order order:orders) {
				totalAmount += order.getTotalAmount();
			}
			
			req.setAttribute("orders", orders);
			req.setAttribute("restaurants", restaurants);
			req.setAttribute("users", users);
			req.setAttribute("totalAmount", totalAmount);
			
			RequestDispatcher rd = req.getRequestDispatcher("adminDashBoard.jsp");
			rd.forward(req, resp);
			
		}
		
	}
}
