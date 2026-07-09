<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<!DOCTYPE html>

<%@ page
	import="com.food.Model.User,java.util.List,com.food.Model.Restaurant,com.food.Model.Order"%>

<html lang="en">
<head>
<meta charset="UTF-8">
<title>Owner Dashboard | Foodies</title>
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
	--rating-green: #24963f;
}

body {
	background-color: var(--bg-dark);
	color: var(--text-main);
	min-height: 100vh;
	padding: 2rem 5%;
}

.dashboard-header {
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

.owner-badge {
	font-size: 0.8rem;
	background: rgba(226, 55, 68, 0.15);
	color: var(--zomato-red);
	padding: 4px 10px;
	border-radius: 20px;
	font-weight: 700;
	text-transform: uppercase;
	margin-left: 10px;
}

.logout-btn {
	background: transparent;
	border: 1px solid var(--border-dark);
	color: var(--text-muted);
	padding: 0.6rem 1.2rem;
	border-radius: 8px;
	text-decoration: none;
	transition: all 0.2s;
}

.logout-btn:hover {
	border-color: var(--zomato-red);
	color: var(--text-main);
}

.stats-grid {
	display: grid;
	grid-template-columns: repeat(auto-fit, minmax(260px, 1fr));
	gap: 1.5rem;
	margin-bottom: 3rem;
}

.stat-card {
	background: var(--bg-card);
	border: 1px solid var(--border-dark);
	border-radius: 16px;
	padding: 1.5rem;
}

.stat-card h3 {
	font-size: 0.85rem;
	color: var(--text-muted);
	text-transform: uppercase;
	margin-bottom: 0.5rem;
}

.stat-card .value {
	font-size: 2rem;
	font-weight: 800;
}

.tab-bar {
	display: flex;
	gap: 1.5rem;
	border-bottom: 1px solid var(--border-dark);
	margin-bottom: 2rem;
}

.tab-link {
	color: var(--text-muted);
	font-size: 1.1rem;
	font-weight: 600;
	padding: 0.8rem 0.5rem;
	text-decoration: none;
	border-bottom: 3px solid transparent;
}

.tab-link.active {
	color: var(--zomato-red);
	border-bottom-color: var(--zomato-red);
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

td img {
	width: 100px;
	height: 100px;
	object-fit: cover;
	border-radius: 8px;
}

.rating-badge {
	background: var(--rating-green);
	color: white;
	padding: 3px 8px;
	border-radius: 6px;
	font-size: 0.85rem;
	font-weight: 700;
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

.profile-icon {
	width: 40px;
	height: 40px;
	border-radius: 50%; /* Makes it a circle */
	object-fit: cover;
	border: 2px solid var(--border-dark);
	transition: transform 0.4s cubic-bezier(0.175, 0.885, 0.32, 1.275),
		box-shadow 0.3s ease, border-color 0.3s ease;
}

.profile-icon:hover {
	cursor: hand;
	 transform: scale(1.1); /* Zoom in by 10% */
    border-color: var(--zomato-red);
    box-shadow: 0 0 20px rgba(226, 55, 68, 0.5); /* Soft red glow */
}
</style>
</head>
<body>

	<header class="dashboard-header">
		<div>
			<a href="RestaurantServlet" class="brand-logo">foodies</a> <span
				class="owner-badge">Owner Console</span>
		</div>

		<%
		User user = (User) session.getAttribute("user");
		List<Restaurant> restaurants = (List<Restaurant>) request.getAttribute("restaurants");
		List<Order> orders = (List<Order>) request.getAttribute("orders");
		double total = (Double) request.getAttribute("total");
		%>

		<div style="display: flex; align-items: center; gap: 1.5rem;">
			<span>Welcome, <strong><%=user.getUserName()%></strong></span> <a
				href="profile.jsp"> <img
				src="https://ui-avatars.com/api/?name=<%=user.getUserName()%>&background=e23744&color=fff&rounded=true"
				alt="Profile" class="profile-icon">

			</a> <a href="login.html" class="logout-btn">Log Out</a>
		</div>
	</header>

	<section class="stats-grid">
		<div class="stat-card">
			<h3>Total Sales</h3>
			<span class="value">₹<%=total%></span>
		</div>
		<div class="stat-card">
			<%
			int active = 0;
			if (orders != null) {
				for (Order order : orders) {
					if (!("Delivered".equalsIgnoreCase(order.getStatus()))) {
				active++;
					}
				}
			}
			%>

			<h3>Active Orders</h3>
			<span class="value"> <%=active%>
			</span>
		</div>
		<div class="stat-card">
			<h3>My Restaurants</h3>
			<span class="value"><%=restaurants.size()%></span>
		</div>
	</section>

	<!-- Normal HTML Navigation links -->
	<nav class="tab-bar">
		<a href="OwnerDashBoardServlet" class="tab-link active">Restaurants</a>

	</nav>

	<section class="panel">
		<div class="panel-header">
			<h2 class="panel-title">My Registered Restaurants</h2>
			<a href="AddNewRestaurant.html" class="action-btn">Add New
				Restaurant</a>
		</div>

		<table class="data-table">
			<thead>
				<tr>
					<th>Image</th>
					<th>Restaurant Name</th>
					<th>Cuisine</th>
					<th>Rating</th>
					<th>Address</th>
					<th>Actions</th>
				</tr>
			</thead>
			<tbody>
				<%
				if (restaurants != null) {
					for (Restaurant restaurant : restaurants) {
				%>
				<tr>
					<td><img src="<%=restaurant.getImageURL()%>"></td>
					<td><strong><%=restaurant.getName()%></strong></td>
					<td><%=restaurant.getCuisine_type()%></td>
					<td><span class="rating-badge"><%=restaurant.getRating()%>★</span></td>
					<td><%=restaurant.getAddress()%></td>
					<td><a
						href="AdminMenuServlet?restaurantId=<%=restaurant.getRestaurantId()%>"
						class="btn-table-action">Manage Menu</a> <a
						href="editRestaurant.jsp?restaurantId=<%=restaurant.getRestaurantId()%>"
						class="btn-table-action">Edit Details</a> <a
						href="AdminRestaurantServlet?action=delete&restaurantId=<%=restaurant.getRestaurantId()%>"
						class="btn-table-action btn-table-delete">Delete</a></td>
				</tr>
				<%
				}
				}
				%>
			</tbody>
		</table>
	</section>

</body>
</html>