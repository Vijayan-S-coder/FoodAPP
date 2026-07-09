package com.food.Servlets;

import java.io.IOException;
import java.util.List;

import com.food.DAOImpl.MenuDAOImpl;
import com.food.Model.Menu;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/AdminMenuServlet")
public class AdminMenuServlet extends HttpServlet {

	@Override
	protected void service(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {

		String resid = req.getParameter("restaurantId");
		MenuDAOImpl menuDAOImpl = new MenuDAOImpl();

		int restaurantId = 0;

		if (resid != null) {
			restaurantId = Integer.parseInt(resid.trim());
		}

		String action = req.getParameter("action");

		if (action != null) {
			if (action.equalsIgnoreCase("add")) {
				String name = req.getParameter("name");
				double price = Double.parseDouble(req.getParameter("price"));
				String category = req.getParameter("category");
				String menuImg = req.getParameter("imageUrl");

				Menu menu = new Menu(name, price, category, restaurantId, menuImg);

				menuDAOImpl.addMenu(menu);

				resp.sendRedirect("AdminMenuServlet?restaurantId=" + restaurantId);
				return;
			} else if (action.equalsIgnoreCase("delete")) {
				String menuid = req.getParameter("menuId");
				int menuId = 0;
				if (menuid != null) {
					menuId = Integer.parseInt(menuid);
				}
				menuDAOImpl.deleteMenu(menuId);
				resp.sendRedirect("AdminMenuServlet?restaurantId=" + restaurantId);
				return;
			} else if (action.equalsIgnoreCase("update")) {
				
				String menuid = req.getParameter("menuId");
				int menuId = 0;
				if (menuid != null) {
					menuId = Integer.parseInt(menuid);
				}
				
				String name = req.getParameter("name");
				double price = Double.parseDouble(req.getParameter("price"));
				String category = req.getParameter("category");
				String menuImg = req.getParameter("imageUrl");

				Menu menu = new Menu(menuId,name, price, category, restaurantId, menuImg);

				menuDAOImpl.updateMenu(menu);

				resp.sendRedirect("AdminMenuServlet?restaurantId=" + restaurantId);
				return;

			}
		}

		List<Menu> menus = menuDAOImpl.getMenuByRestaurant(restaurantId);

		req.setAttribute("menus", menus);
		req.setAttribute("restaurantId", restaurantId);

		RequestDispatcher rd = req.getRequestDispatcher("manageMenu.jsp");
		rd.forward(req, resp);
	}
}
