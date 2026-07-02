package com.food.Servlets;

import java.io.IOException;
import java.util.List;

import com.food.DAOImpl.MenuDAOImpl;
import com.food.Model.Cart;
import com.food.Model.CartItem;
import com.food.Model.Menu;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/cartServlet")
public class CartServlet extends HttpServlet {

	@Override
	protected void service(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		HttpSession session = req.getSession();

		String action = req.getParameter("action");
		
		Integer restaurantId = (Integer)session.getAttribute("restaurantId");
		
		int newRestaruantId = Integer.parseInt(req.getParameter("restaurantId"));
		
		Cart cart = (Cart) session.getAttribute("cart");

		if (cart == null || restaurantId == null || restaurantId != newRestaruantId) {

			cart = new Cart();
			session.setAttribute("cart", cart);
			session.setAttribute("restaurantId", newRestaruantId);

		}

		if (action.equals("add")) {
			addItemToCart(req, cart);
		} else if (action.equals("update")) {
			updateItemInCart(req, cart);
		} else if (action.equals("delete")) {
			deleteItemFromCart(req, cart);
		}

		resp.sendRedirect("cart.jsp");

	}

	private void addItemToCart(HttpServletRequest req, Cart cart) {
		
		int menuId = Integer.parseInt(req.getParameter("menuId").trim());
		int restaurantId = Integer.parseInt(req.getParameter("restaurantId"));
		int quantity = Integer.parseInt(req.getParameter("quantity"));

		MenuDAOImpl menuDAO = new MenuDAOImpl();
		Menu menu = menuDAO.getMenu(menuId);

		CartItem cartitem = new CartItem(menu.getMenuId(), menu.getName(), menu.getPrice(), quantity, restaurantId);

		cart.addItem(cartitem);
	}

	private void updateItemInCart(HttpServletRequest req, Cart cart) {

		int menuId = Integer.parseInt(req.getParameter("menuId").trim());
		int quantity = Integer.parseInt(req.getParameter("quantity").trim());

		cart.updateItem(menuId, quantity);

	}

	private void deleteItemFromCart(HttpServletRequest req, Cart cart) {

		int menuId = Integer.parseInt(req.getParameter("menuId").trim());

		cart.removeItem(menuId);

	}
}
