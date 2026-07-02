package com.food.Servlets;

import java.io.IOException;

import org.mindrot.jbcrypt.BCrypt;

import com.food.DAOImpl.UserDAOImpl;
import com.food.Model.User;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/callLoginServlet")
public class LoginServlet extends HttpServlet{

	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {

		HttpSession session = req.getSession();
		
		String email = req.getParameter("email");
		String password = req.getParameter("password");
		
		UserDAOImpl userDAO = new UserDAOImpl();
		User user = userDAO.getUserByEmail(email);
		
		if((user.getEmail().equals(email)) && (BCrypt.checkpw(password, user.getPassword()))){
			session.setAttribute("email", email);
			session.setAttribute("user", user);
			resp.sendRedirect("RestaurantServlet");
		}
		else {
			resp.sendRedirect("login.html");
		}
	}
}
