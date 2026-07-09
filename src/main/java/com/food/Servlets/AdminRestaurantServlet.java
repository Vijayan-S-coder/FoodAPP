package com.food.Servlets;

import java.io.IOException;
import java.util.List;

import com.food.DAOImpl.RestaurantDAOImpl;
import com.food.Model.Restaurant;
import com.food.Model.User;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/AdminRestaurantServlet")
public class AdminRestaurantServlet extends HttpServlet {

	@Override
	protected void service(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {

		HttpSession session = req.getSession();

		String action = req.getParameter("action");
		User user = (User) session.getAttribute("user");

		int restaurantId = 0;
		String idparam = req.getParameter("restaurantId");
		if (idparam != null) {
			restaurantId = Integer.parseInt(req.getParameter("restaurantId"));

		}

		List<Restaurant> restaurants = (List<Restaurant>) session.getAttribute("restaurants");

		if (action.equalsIgnoreCase("delete")) {

			deleteRestaurant(restaurants, restaurantId);
		} else if (action.equalsIgnoreCase("add")) {

			String name = req.getParameter("name");
			String cuisine = req.getParameter("cuisine");
			double rating = Double.parseDouble(req.getParameter("rating"));
			String address = req.getParameter("address");
			String imageUrl = req.getParameter("imageUrl");

			RestaurantDAOImpl restaurantDAOImpl = new RestaurantDAOImpl();
			Restaurant restaurant = new Restaurant(name, cuisine, rating, address, imageUrl, user.getUserId());

			restaurantDAOImpl.addRestaurant(restaurant);
			
		} else if (action.equalsIgnoreCase("update")) {
			int ownerId = Integer.parseInt(req.getParameter("ownerId"));
			int restId = Integer.parseInt(req.getParameter("restaurantId"));
			String name = req.getParameter("name");
			String cuisine = req.getParameter("cuisine");
			double rating = Double.parseDouble(req.getParameter("rating"));
			String address = req.getParameter("address");
			String imageUrl = req.getParameter("imageUrl");

			RestaurantDAOImpl restaurantDAOImpl = new RestaurantDAOImpl();
			Restaurant restaurant = new Restaurant(restId,name, cuisine, rating, address, imageUrl, ownerId);
			
			restaurantDAOImpl.updateRestaurant(restaurant);

		}
		if(user.getRole().equalsIgnoreCase("Admin")) {
			resp.sendRedirect("AdminServlet");
		}
		else if(user.getRole().equalsIgnoreCase("Restaurant Owner")) {
			resp.sendRedirect("OwnerDashBoardServlet");
		}

	}

	private void deleteRestaurant(List<Restaurant> restaurants, int restaurantId) {

		RestaurantDAOImpl restaurantDAOImpl = new RestaurantDAOImpl();
		restaurantDAOImpl.deleteRestaurant(restaurantId);

	}

}
