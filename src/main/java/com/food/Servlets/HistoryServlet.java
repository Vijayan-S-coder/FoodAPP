package com.food.Servlets;

import java.io.IOException;
import java.util.List;

import com.food.DAOImpl.OrderDAOImpl;
import com.food.Model.Order;
import com.food.Model.User;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/orderhistory")
public class HistoryServlet extends HttpServlet{
	
	@Override
	protected void service(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {

		HttpSession session = req.getSession();
		
		User user = (User)session.getAttribute("user");
		
		if(user == null) {
			resp.sendRedirect("login.html");
			return;
		}
		
		int userId = user.getUserId();
		
		OrderDAOImpl orderDAO = new OrderDAOImpl();
		List<Order> orders = orderDAO.getAllOrdersByUserId(userId);
		
		RequestDispatcher rd = req.getRequestDispatcher("orderHistory.jsp");
		session.setAttribute("orderHistory", orders);
		
		
		rd.forward(req, resp);
		
	
	}
}









