<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<!DOCTYPE html>

<%@ page import="com.food.Model.Order,java.util.List,com.food.DAOImpl.RestaurantDAOImpl,com.food.Model.Restaurant"%>

<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Foodies | Order History</title>
<style>
/* Global Brand Rules - Premium Dark Palette */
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
	--status-pending: #f59e0b;
	--status-delivered: #10b981;
	--status-failed: #ef4444;
}

body {
	background-color: var(--bg-dark);
	color: var(--text-main);
	display: flex;
	flex-direction: column;
	min-height: 100vh;
}

/* 1. Dark Navigation Bar */
.navbar {
	background-color: #0b0d14;
	padding: 1.2rem 10%;
	display: flex;
	justify-content: space-between;
	align-items: center;
	position: sticky;
	top: 0;
	z-index: 1000;
	border-bottom: 1px solid var(--border-dark);
	box-shadow: 0 4px 20px rgba(0, 0, 0, 0.3);
}

.nav-logo {
	color: var(--zomato-red);
	font-size: 2rem;
	font-weight: 800;
	text-decoration: none;
	font-style: italic;
	letter-spacing: -1.5px;
}

.nav-right {
	display: flex;
	align-items: center;
	gap: 1.5rem;
}

.btn-nav {
	font-size: 1.05rem;
	color: var(--text-main);
	background: none;
	border: none;
	cursor: pointer;
	font-weight: 500;
	transition: color 0.2s;
	text-decoration: none;
}

.btn-nav:hover {
	color: var(--zomato-red);
}

/* 2. Main Section Container */
.section-container {
	max-width: 1100px;
	width: 100%;
	margin: 3rem auto;
	padding: 0 2rem;
	flex: 1;
}

.section-title {
	font-size: 2rem;
	font-weight: 700;
	margin-bottom: 2rem;
	display: flex;
	align-items: center;
	gap: 12px;
}

/* 3. Order History Card Wrapper */
.history-card {
	background: var(--bg-card);
	border: 1px solid var(--border-dark);
	border-radius: 15px;
	padding: 24px;
	box-shadow: 0 8px 24px rgba(0, 0, 0, 0.4);
}

/* 4. Elegant Data Table */
.history-table {
	width: 100%;
	border-collapse: collapse;
	text-align: left;
}

.history-table th {
	border-bottom: 2px solid var(--border-dark);
	padding: 14px 16px;
	color: var(--text-muted);
	font-weight: 600;
	text-transform: uppercase;
	font-size: 0.8rem;
	letter-spacing: 0.5px;
}

.history-table td {
	padding: 18px 16px;
	border-bottom: 1px solid var(--border-dark);
	vertical-align: middle;
	font-size: 0.95rem;
}

.restaurant-name {
	font-weight: 600;
	color: var(--text-main);
	font-size: 1.05rem;
}

.order-id {
	color: var(--text-muted);
	font-family: monospace;
	font-size: 0.9rem;
}

.amount {
	font-weight: 600;
	color: var(--text-main);
}

/* 5. Status Badges */
.status-badge {
	display: inline-block;
	padding: 4px 10px;
	border-radius: 20px;
	font-size: 0.8rem;
	font-weight: 600;
	text-transform: uppercase;
}

.status-pending {
	background-color: rgba(245, 158, 11, 0.15);
	color: var(--status-pending);
	border: 1px solid rgba(245, 158, 11, 0.3);
}

.status-delivered {
	background-color: rgba(16, 185, 129, 0.15);
	color: var(--status-delivered);
	border: 1px solid rgba(16, 185, 129, 0.3);
}

.status-failed {
	background-color: rgba(239, 68, 68, 0.15);
	color: var(--status-failed);
	border: 1px solid rgba(239, 68, 68, 0.3);
}

/* 6. Action Button */
.btn-view {
	background-color: #1e2230;
	color: var(--text-main);
	border: 1px solid var(--border-dark);
	padding: 6px 14px;
	border-radius: 8px;
	font-size: 0.85rem;
	font-weight: 600;
	text-decoration: none;
	cursor: pointer;
	transition: all 0.2s;
}

.btn-view:hover {
	background-color: var(--zomato-red);
	border-color: var(--zomato-red);
}

/* 7. Empty State (For reference if no orders exist) */
.empty-history {
	display: none; /* Toggle to flex/block if you want to show it */
	text-align: center;
	padding: 4rem 2rem;
	flex-direction: column;
	align-items: center;
}

.empty-icon {
	font-size: 4.5rem;
	margin-bottom: 1.5rem;
}

.empty-text {
	font-size: 1.25rem;
	color: var(--text-muted);
	margin-bottom: 2rem;
}

.btn-browse {
	background-color: var(--zomato-red);
	color: white;
	padding: 0.8rem 1.8rem;
	border-radius: 8px;
	font-weight: 700;
	text-decoration: none;
	transition: background-color 0.2s;
	font-size: 0.95rem;
	display: inline-block;
}

.btn-browse:hover {
	background-color: #cb202d;
}

/* Footer styling */
.footer {
	background-color: #0b0d14;
	color: var(--text-muted);
	text-align: center;
	padding: 2.5rem 10%;
	font-size: 0.9rem;
	border-top: 1px solid var(--border-dark);
	margin-top: auto;
}
</style>
</head>
<body>

	<!-- Dynamic Header -->
	<nav class="navbar">
		<a href="RestaurantServlet" class="nav-logo">foodies</a>
		<div class="nav-right">
			<a href="RestaurantServlet" class="btn-nav">Home</a> <a
				href="cart.jsp" class="btn-nav">Cart 🛒</a>
		</div>
	</nav>

	<!-- Main Content -->
	<main class="section-container">
		<h2 class="section-title">
			<span>📜</span> Your Order History
		</h2>

		<div class="history-card">
			<!-- Table containing sample static data to help you configure loops -->
			<table class="history-table">
				<thead>
					<tr>
						<th>Order ID</th>
						<th>Restaurant</th>
						<th>Date & Time</th>
						<th>Total Amount</th>
						<th>Payment</th>
						<th>Status</th>
						<th>Action</th>
					</tr>
				</thead>

				<%
				List<Order> orders = (List<Order>) session.getAttribute("orderHistory");
				
				RestaurantDAOImpl restaurantDAO = new RestaurantDAOImpl();
				
				
				if (orders != null ) {
					for (Order order : orders) {
				%>

				<tbody>
					<tr>
						<td><span class="order-id"><%=order.getOrderId()%></span></td>
						<%
							Restaurant restaurant = restaurantDAO.getRestaurant(order.getRestaurantId());
						
						%>
						<td><span class="restaurant-name"><%=restaurant.getName()%></span></td>
						<td><%=order.getOrderDate()%></td>
						<td><span class="amount"><%=order.getTotalAmount()%></span></td>
						<td><%=order.getPaymentMethod()%></td>
						<td><span class="status-badge status-delivered"><%=order.getStatus()%></span>
						</td>
						<td><a href="viewdetails?orderId=<%= order.getOrderId() %>" class="btn-view">View Details</a></td>
					</tr>

				</tbody>
				<%
				}
				}
				else {
					
				%>
			</table>

			<!-- Static Empty State (Reference Template) -->
			<div class="empty-history">
				<div class="empty-icon">🍽️</div>
				<p class="empty-text">You haven't placed any orders yet.</p>
				<a href="RestaurantServlet" class="btn-browse">Order Some
					Delicious Food</a>
			</div>
			<%
				}
				
			%>
		</div>
	</main>

	<!-- Footer -->
	<footer class="footer">
		<p>&copy; 2026 Foodies Dark Mode Tech Architecture. All rights
			reserved.</p>
	</footer>

</body>
</html>