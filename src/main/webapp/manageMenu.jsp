<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ page
	import="com.food.Model.Menu,com.food.DAOImpl.MenuDAOImpl,java.util.List"%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Manage Menu | Foodies</title>
<style>
* {
	margin: 0;
	padding: 0;
	box-sizing: border-box;
	font-family: 'Segoe UI', Helvetica, Arial, sans-serif;
}

:root {
	--zomato-red: #e23744;
	--bg-dark: #090a0f;
	--bg-card: #131520;
	--text-main: #f1f5f9;
	--text-muted: #94a3b8;
	--border-dark: #1e293b;
}

body {
	background-color: var(--bg-dark);
	color: var(--text-main);
	min-height: 100vh;
	padding: 2rem 5%;
}

.header {
	display: flex;
	justify-content: space-between;
	align-items: center;
	border-bottom: 1px solid var(--border-dark);
	padding-bottom: 1.5rem;
	margin-bottom: 2.5rem;
}

.brand-logo {
	font-size: 2rem;
	font-weight: 800;
	color: var(--zomato-red);
	font-style: italic;
	text-decoration: none;
}

.back-btn {
	background: transparent;
	border: 1px solid var(--border-dark);
	color: var(--text-muted);
	padding: 0.6rem 1.2rem;
	border-radius: 8px;
	text-decoration: none;
	transition: all 0.2s;
}

.back-btn:hover {
	border-color: var(--zomato-red);
	color: var(--text-main);
}

.panel {
	background: var(--bg-card);
	border: 1px solid var(--border-dark);
	border-radius: 16px;
	padding: 2rem;
}

.panel-header {
	display: flex;
	justify-content: space-between;
	align-items: center;
	margin-bottom: 1.5rem;
}

.action-btn {
	background: var(--zomato-red);
	color: #fff;
	padding: 0.7rem 1.4rem;
	border-radius: 8px;
	font-weight: 600;
	text-decoration: none;
	display: inline-block;
}

.action-btn:hover {
	background: #cb202d;
}

.data-table {
	width: 100%;
	border-collapse: collapse;
}

.data-table th, .data-table td {
	padding: 1.2rem;
	border-bottom: 1px solid var(--border-dark);
}

.data-table th {
	color: var(--text-muted);
	font-size: 0.9rem;
	text-transform: uppercase;
}

.item-img {
	width: 60px;
	height: 60px;
	object-fit: cover;
	border-radius: 8px;
}

.price-tag {
	font-weight: 700;
	color: var(--text-main);
}

.btn-table-action {
	background: transparent;
	border: 1px solid var(--border-dark);
	color: var(--text-muted);
	padding: 0.4rem 0.8rem;
	border-radius: 6px;
	text-decoration: none;
	font-size: 0.85rem;
	font-weight: 600;
	margin-right: 5px;
	display: inline-block;
}

.btn-table-action:hover {
	border-color: var(--zomato-red);
	color: var(--text-main);
}

.btn-table-delete:hover {
	background: var(--zomato-red);
	color: white;
}
</style>
</head>
<body>

	<header class="header">
		<a href="RestaurantServlet" class="brand-logo">foodies</a> <a
			href="OwnerDashBoardServlet" class="back-btn">← Back to Dashboard</a>
	</header>

	<section class="panel">
		<div class="panel-header">
			<h2 class="panel-title">Manage Dishes / Menu</h2>

			<%
				int restaurantId = 0;
				String resid = request.getParameter("restaurantId");
				if(resid != null){
					restaurantId = Integer.parseInt(resid.trim());
				}
			%>

			<!-- Link to add new menu item -->
			<a href="AddNewMenu.jsp?restaurantId=<%=restaurantId %>"
				class="action-btn">Add New Dish</a>
		</div>

		<table class="data-table">
			<thead>
				<tr>
					<th>Image</th>
					<th>Dish Name</th>
					<th>Category</th>
					<th>Price</th>
					<th>Actions</th>
				</tr>
			</thead>

			<%
					List<Menu> menus = (List<Menu>)request.getAttribute("menus");
					
					if(menus != null){
						for(Menu menu : menus){	
					
				%>

			<tbody>
				<!-- Dummy Row 1 -->
				<tr>

					<td><img src="<%=menu.getMenuImg()%>" class="item-img"
						alt="menu image"></td>
					<td><strong><%=menu.getName()%></strong></td>
					<td><%=menu.getCategory()%></td>
					<td><span class="price-tag">₹<%=menu.getPrice()%></span></td>
					<td><a href="editMenu.jsp?menuId=<%=menu.getMenuId()%>"
						class="btn-table-action">Edit</a> <a
						href="AdminMenuServlet?action=delete&menuId=<%=menu.getMenuId()%>&restaurantId=<%=restaurantId %>"
						class="btn-table-action btn-table-delete"
						>Delete</a>
					</td>

				</tr>
			</tbody>

			<%
						}
					}
					
					%>

		</table>
	</section>

</body>
</html>