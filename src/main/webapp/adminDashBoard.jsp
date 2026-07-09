<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ page
	import="com.food.Model.User,com.food.Model.Restaurant,com.food.Model.Order,java.util.List"%>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Admin Console | Foodies</title>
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

.admin-badge {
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
	grid-template-columns: repeat(auto-fit, minmax(240px, 1fr));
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

.panel {
	background: var(--bg-card);
	border: 1px solid var(--border-dark);
	border-radius: 16px;
	padding: 2rem;
}

.panel-title {
	margin-bottom: 1.5rem;
	font-size: 1.4rem;
}

.data-table {
	width: 100%;
	border-collapse: collapse;
}

.data-table th, .data-table td {
	padding: 1.2rem;
	border-bottom: 1px solid var(--border-dark);
	text-align: left;
}

.data-table th {
	color: var(--text-muted);
	font-size: 0.9rem;
	text-transform: uppercase;
}

.role-badge {
	background: rgba(226, 55, 68, 0.15);
	color: var(--zomato-red);
	padding: 3px 8px;
	border-radius: 6px;
	font-size: 0.8rem;
	font-weight: 700;
	text-transform: uppercase;
}
/* Container for the tabs */
.tabs {
	display: flex;
	gap: 2rem;
	border-bottom: 1px solid var(--border-dark);
	margin-bottom: 2rem;
	padding-bottom: 0.5rem;
}

/* Base style for each tab link */
.tabs a {
	color: var(--text-muted);
	text-decoration: none;
	font-size: 1.05rem;
	font-weight: 700;
	padding: 0.5rem 0.2rem;
	position: relative;
	transition: color 0.3s ease;
}

/* Hover style */
.tabs a:hover {
	color: var(--text-main);
}

/* Style for the active tab (currently open) */
.tabs a.active {
	color: var(--zomato-red);
}

/* Red indicator line under the active tab */
.tabs a.active::after {
	content: '';
	position: absolute;
	bottom: -9px;
	/* Aligns perfectly on top of the container's bottom border */
	left: 0;
	width: 100%;
	height: 3px;
	background-color: var(--zomato-red);
	border-radius: 3px 3px 0 0;
}

.role-badge.customer {
	background: rgba(148, 163, 184, 0.15);
	color: var(--text-muted);
}
/* Styling for table action buttons */
.btn-table-action {
    background: transparent;
    border: 1px solid var(--border-dark);
    color: var(--text-muted);
    padding: 0.5rem 1rem;
    border-radius: 8px;
    text-decoration: none;
    font-size: 0.85rem;
    font-weight: 600;
    display: inline-block;
    transition: all 0.2s ease;
}

/* Hover effect */
.btn-table-action:hover {
    border-color: var(--zomato-red);
    color: var(--text-main);
    background: rgba(226, 55, 68, 0.05); /* Very subtle red glow background */
}
</style>
</head>
<body>

	<header class="header">
		<div>
			<a href="RestaurantServlet" class="brand-logo">foodies</a> <span
				class="admin-badge">Super Admin Console</span>
		</div>
		<div style="display: flex; align-items: center; gap: 1.5rem;">
			<span>Welcome, <strong>Admin</strong></span> <a href="login.html"
				class="logout-btn">Log Out</a>
		</div>
	</header>

	<%
	List<User> users = (List<User>) request.getAttribute("users");
	List<Order> orders = (List<Order>) request.getAttribute("orders");
	List<Restaurant> restaurants = (List<Restaurant>) request.getAttribute("restaurants");
	double totalAmount = (Double) request.getAttribute("totalAmount");

	String currentTab = request.getParameter("tab");
	if (currentTab == null) {
		currentTab = "users";
	}

	if (users != null && orders != null && restaurants != null) {
	%>

	<section class="stats-grid">
		<div class="stat-card">
			<h3>Total Sales (Platform)</h3>
			<span class="value">₹<%=totalAmount%></span>
		</div>
		<div class="stat-card">
			<h3>Total Registered Users</h3>
			<span class="value"><%=users.size()%></span>
		</div>
		<div class="stat-card">
			<h3>Total Partner Restaurants</h3>
			<span class="value"><%=restaurants.size()%></span>
		</div>
		<div class="stat-card">
			<h3>Total Orders</h3>
			<span class="value"><%=orders.size()%></span>
		</div>
	</section>

	<div class="tabs">
		<a href="AdminServlet?tab=users"
			class="<%="users".equals(currentTab) ? "active" : ""%>">Users
			Directory</a> <a href="AdminServlet?tab=restaurants"
			class="<%="restaurants".equals(currentTab) ? "active" : ""%>">Partners</a>
		<a href="AdminServlet?tab=orders"
			class="<%="orders".equals(currentTab) ? "active" : ""%>">Orders
			Log</a>
	</div>

	<%
	if (currentTab.equalsIgnoreCase("users")) {
	%>
	<section class="panel">
		<h2 class="panel-title">User Accounts Management</h2>

		<table class="data-table">

			<thead>
				<tr>
					<th>User ID</th>
					<th>User Name</th>
					<th>Email Address</th>
					<th>Location</th>
					<th>Account Role</th>
				</tr>
			</thead>
			<tbody>
				<!-- Dummy Row -->
				<%
				for (User user : users) {
				%>
				<tr>
					<td><%=user.getUserId()%></td>
					<td><strong><%=user.getUserName()%></strong></td>
					<td><%=user.getEmail()%></td>
					<td><%=user.getAddress()%></td>
					<td><span class="role-badge customer"><%=user.getRole()%></span></td>
				</tr>
				<%
				}
				%>
			</tbody>
		</table>
	</section>
	<%
	}
	%>
	<%
	if (currentTab.equalsIgnoreCase("restaurants")) {
	%>
	<section class="panel">
		<h2 class="panel-title">Platform Partners (Restaurants)</h2>
		<table class="data-table">
			<thead>
				<tr>
					<th>ID</th>
					<th>Name</th>
					<th>Cuisine</th>
					<th>Address</th>
					<th>Owner ID</th>
					<th>Actions</th>
				</tr>
			</thead>
			<tbody>
				<%
				for (Restaurant restaurant : restaurants) {
				%>
				<tr>
					<td><%=restaurant.getRestaurantId()%></td>
					<td><strong><%=restaurant.getName()%></strong></td>
					<td><%=restaurant.getCuisine_type()%></td>
					<td><%=restaurant.getAddress()%></td>
					<td><%=restaurant.getOwnerId()%></td>
					<td><a href="editRestaurant.jsp?restaurantId=<%=restaurant.getRestaurantId() %>"
						class="btn-table-action">Edit Details</a></td>
				</tr>
				<%
				}
				%>
			</tbody>
		</table>
	</section>
	<%
	}

	if (currentTab.equalsIgnoreCase("orders")) {
	%>
	<section class="panel">
		<h2 class="panel-title">Global Orders Log</h2>
		<table class="data-table">
			<thead>

				<tr>
					<th>Order ID</th>
					<th>User ID</th>
					<th>Restaurant ID</th>
					<th>Date</th>
					<th>Total Amount</th>
					<th>Payment</th>
					<th>Status</th>
				</tr>
			</thead>
			<tbody>
				<%
				for (Order order : orders) {
				%>
				<tr>
					<td><%=order.getOrderId()%></td>
					<td><%=order.getUserId()%></td>
					<td><%=order.getRestaurantId()%></td>
					<td><%=order.getOrderDate()%></td>
					<td>₹<%=order.getTotalAmount()%></td>
					<td><%=order.getPaymentMethod()%></td>
					<td><span class="status-badge delivered"><%=order.getStatus()%></span></td>
				</tr>
			</tbody>
			<%
			}
			%>

		</table>
	</section>
	<%
	}
	} else {
		response.sendRedirect("login.html");
	}
	%>


</body>
</html>