package com.food.Servlets;

import java.io.IOException;
import java.util.List;

import com.food.DAOImpl.OrderItemDAOImpl;
import com.food.Model.OrderItem;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/viewdetails")
public class ViewDetailsServlet extends HttpServlet{

	@Override
	protected void service(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		int orderId = Integer.parseInt(req.getParameter("orderId"));
		
		OrderItemDAOImpl orderitemDAO = new OrderItemDAOImpl();
		List<OrderItem> orderitems = orderitemDAO.getOrderItemByOrderId(orderId);
		
		
		req.setAttribute("orderitems", orderitems);
		
		if(orderId != 0 || orderitems != null) {
			RequestDispatcher rd = req.getRequestDispatcher("viewDetails.jsp");
			rd.forward(req, resp);
		}
		else {
			resp.sendRedirect("orderHistory.jsp");
		}
		
		
	}
}













