package com.food.Servlets;

import java.io.IOException;
import java.util.ArrayList;
import java.util.List;

import com.food.DAOImpl.OrderDAOImpl;
import com.food.DAOImpl.RestaurantDAOImpl;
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

@WebServlet("/OwnerDashBoardServlet")
public class OwnerDashBoardServlet extends HttpServlet{
	
	@Override
	protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		
		HttpSession session = req.getSession();
		RestaurantDAOImpl restaurantDAOImpl = new RestaurantDAOImpl();
		OrderDAOImpl orderDAOImpl = new OrderDAOImpl();
		
		User user = (User)session.getAttribute("user");
		
		
		
		if(user != null && user.getRole().equals("Restaurant Owner")) {
			
			List<Restaurant> restaurants = restaurantDAOImpl.getAllRestaurantsByOwner(user.getUserId());
			List<Order> orders = new ArrayList<Order>();
			
			for (Restaurant restaurant : restaurants) {
				List<Order> ordersForEachRestaurant = orderDAOImpl.getAllOrdersByRestaurant(restaurant.getRestaurantId());
				orders.addAll(ordersForEachRestaurant);
			}
			
			double total = 0.0;
			for(Order order : orders) {
				total += order.getTotalAmount();
			}
			
			req.setAttribute("restaurants", restaurants);
			req.setAttribute("orders", orders);
			req.setAttribute("total", total);
			RequestDispatcher rd = req.getRequestDispatcher("ownerDashboard.jsp");
			rd.forward(req, resp);
			
		}
		else {
			resp.sendRedirect("login.html");
		}
		
		
	}
}
