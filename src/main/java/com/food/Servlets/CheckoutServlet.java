package com.food.Servlets;

import java.io.IOException;

import com.food.DAOImpl.OrderDAOImpl;
import com.food.DAOImpl.OrderItemDAOImpl;
import com.food.Model.Cart;
import com.food.Model.CartItem;
import com.food.Model.Order;
import com.food.Model.OrderItem;
import com.food.Model.User;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/callcheckoutServlet")
public class CheckoutServlet extends HttpServlet {

	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		
		HttpSession session = req.getSession();
		User user = (User)session.getAttribute("user");
		Cart cart = (Cart)session.getAttribute("cart");
		int restaurantId = (Integer)session.getAttribute("restaurantId");
		double finalAmount = (Double)session.getAttribute("finalAmount");
		
		System.out.println("=== DEBUGGING SESSION DATA ===");
		System.out.println("User object exists? " + (user != null));
		System.out.println("RestaurantId value in Session: " + restaurantId);
		System.out.println("Cart object exists? " + (cart != null));
		
		if(user == null) {
			RequestDispatcher requestDispatcher = req.getRequestDispatcher("login.html");
			requestDispatcher.forward(req, resp);
		}
		
		if(cart != null && !cart.getItems().isEmpty()) {
			Order order = new Order();
			order.setUserId(user.getUserId());
			order.setRestaurantId(restaurantId);
			order.setTotalAmount(finalAmount);
			order.setStatus("Pending");
			order.setPaymentMethod(req.getParameter("paymentMethod"));
			
			OrderDAOImpl orderDAO = new OrderDAOImpl();
			int generatedOrderId = orderDAO.addOrder(order);
			
			OrderItem orderitem = new OrderItem();
			orderitem.setOrderId(generatedOrderId);
			
			for(CartItem item :cart.getItems().values() ) {
				orderitem.setMenuId(item.getMenuId());
				orderitem.setQuantity(item.getQuantity());
				orderitem.setTotalItem(item.getTotalPrice());
				OrderItemDAOImpl oiDAO = new OrderItemDAOImpl();
				oiDAO.addOrderItem(orderitem);
			}
			
			session.removeAttribute("cart");
			session.removeAttribute("finalAmount");
			session.removeAttribute("restaurantId");
			
			
			resp.sendRedirect("orderConfirmation.jsp");
		}
		else {
			resp.sendRedirect("cart.jsp");
		}
	}

}


















