<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<!DOCTYPE html>

<%@ page
	import="com.food.Model.Order,java.util.List,com.food.Model.Restaurant,com.food.DAOImpl.RestaurantDAOImpl,
				com.food.DAOImpl.OrderItemDAOImpl,com.food.Model.OrderItem,com.food.Model.Menu,com.food.DAOImpl.MenuDAOImpl,
				com.food.DAOImpl.OrderDAOImpl,com.food.Model.User
				"%>

<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Foodies | Order Details</title>
<!-- Premium Font Family -->
<link
	href="https://fonts.googleapis.com/css2?family=Outfit:wght@300;400;500;600;700;800&display=swap"
	rel="stylesheet">
<style>
* {
	margin: 0;
	padding: 0;
	box-sizing: border-box;
	font-family: 'Outfit', sans-serif;
}

:root {
	--zomato-red: #e23744;
	--bg-dark: #090a0f;
	--bg-card: #131520;
	--text-main: #f1f5f9;
	--text-muted: #94a3b8;
	--border-dark: #1e293b;
	--status-delivered: #10b981;
	--status-pending: #f59e0b;
}

body {
	background-color: var(--bg-dark);
	color: var(--text-main);
	display: flex;
	flex-direction: column;
	min-height: 100vh;
}

/* 1. Navigation Bar */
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

.btn-back-nav {
	color: var(--text-main);
	text-decoration: none;
	font-weight: 500;
	font-size: 1rem;
	transition: color 0.2s;
	display: flex;
	align-items: center;
	gap: 6px;
}

.btn-back-nav:hover {
	color: var(--zomato-red);
}

/* 2. Container Layout */
.details-container {
	max-width: 900px;
	width: 100%;
	margin: 3rem auto;
	padding: 0 2rem;
	flex: 1;
}

/* 3. Invoice Header Card */
.invoice-header {
	background: var(--bg-card);
	border: 1px solid var(--border-dark);
	border-radius: 15px;
	padding: 24px;
	margin-bottom: 2rem;
	display: flex;
	justify-content: space-between;
	align-items: center;
	box-shadow: 0 8px 24px rgba(0, 0, 0, 0.4);
}

.invoice-title h2 {
	font-size: 1.6rem;
	font-weight: 700;
	margin-bottom: 5px;
}

.invoice-meta {
	color: var(--text-muted);
	font-size: 0.9rem;
	display: flex;
	gap: 15px;
}

.status-badge {
	display: inline-block;
	padding: 5px 12px;
	border-radius: 20px;
	font-size: 0.8rem;
	font-weight: 700;
	text-transform: uppercase;
}

.status-delivered {
	background-color: rgba(16, 185, 129, 0.15);
	color: var(--status-delivered);
	border: 1px solid rgba(16, 185, 129, 0.3);
}

.status-pending {
	background-color: rgba(245, 158, 11, 0.15);
	color: var(--status-pending);
	border: 1px solid rgba(245, 158, 11, 0.3);
}

/* 4. Info Cards Grid (Restaurant & Delivery Address) */
.info-grid {
	display: grid;
	grid-template-columns: 1fr 1fr;
	gap: 1.5rem;
	margin-bottom: 2rem;
}

@media ( max-width : 600px) {
	.info-grid {
		grid-template-columns: 1fr;
	}
}

.info-card {
	background: var(--bg-card);
	border: 1px solid var(--border-dark);
	border-radius: 15px;
	padding: 20px;
	box-shadow: 0 6px 18px rgba(0, 0, 0, 0.3);
}

.card-heading {
	font-size: 0.8rem;
	font-weight: 600;
	color: var(--text-muted);
	text-transform: uppercase;
	letter-spacing: 0.5px;
	margin-bottom: 12px;
	border-bottom: 1px solid var(--border-dark);
	padding-bottom: 8px;
}

.info-card h4 {
	font-size: 1.15rem;
	font-weight: 700;
	color: var(--text-main);
	margin-bottom: 5px;
}

.info-card p {
	font-size: 0.95rem;
	color: var(--text-muted);
	line-height: 1.5;
}

/* 5. Items List Table Card */
.items-card {
	background: var(--bg-card);
	border: 1px solid var(--border-dark);
	border-radius: 15px;
	padding: 24px;
	box-shadow: 0 8px 24px rgba(0, 0, 0, 0.4);
	margin-bottom: 2rem;
}

.items-table {
	width: 100%;
	border-collapse: collapse;
	text-align: left;
}

.items-table th {
	border-bottom: 2px solid var(--border-dark);
	padding: 12px 16px;
	color: var(--text-muted);
	font-weight: 600;
	text-transform: uppercase;
	font-size: 0.8rem;
	letter-spacing: 0.5px;
}

.items-table td {
	padding: 16px 16px;
	border-bottom: 1px solid var(--border-dark);
	vertical-align: middle;
}

.dish-column {
	display: flex;
	align-items: center;
	gap: 15px;
}

/* Dish Food Thumbnail */
.dish-thumb {
	width: 50px;
	height: 50px;
	border-radius: 8px;
	object-fit: cover;
	background-color: #0f111a;
	border: 1px solid var(--border-dark);
}

.dish-name {
	font-weight: 600;
	color: var(--text-main);
	font-size: 1rem;
}

.price-text {
	color: var(--text-muted);
	font-size: 0.95rem;
}

.qty-text {
	font-weight: 600;
	color: var(--text-main);
}

.total-text {
	font-weight: 600;
	color: var(--text-main);
	font-size: 1rem;
}

/* 6. Billing Breakdown Summary */
.billing-summary {
	margin-top: 1.5rem;
	width: 100%;
	max-width: 320px;
	margin-left: auto;
}

.billing-row {
	display: flex;
	justify-content: space-between;
	font-size: 0.95rem;
	color: var(--text-muted);
	margin-bottom: 8px;
}

.billing-divider {
	border-top: 1px solid var(--border-dark);
	margin: 12px 0;
}

.billing-row.grand-total {
	font-size: 1.25rem;
	font-weight: 700;
	color: var(--text-main);
}

.billing-row.grand-total span {
	color: var(--zomato-red);
}

/* 7. Action Back Button */
.btn-action-container {
	display: flex;
	justify-content: center;
	margin-top: 2.5rem;
}

.btn-back-history {
	background-color: var(--zomato-red);
	color: white;
	padding: 0.8rem 2.2rem;
	border-radius: 8px;
	font-weight: 700;
	text-decoration: none;
	transition: background-color 0.2s, transform 0.2s;
	box-shadow: 0 4px 15px rgba(226, 55, 68, 0.3);
	font-size: 0.95rem;
}

.btn-back-history:hover {
	background-color: #cb202d;
	transform: translateY(-2px);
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

	<!-- Header Navigation -->
	<nav class="navbar">
		<a href="RestaurantServlet" class="nav-logo">foodies</a> <a
			href="orderhistory" class="btn-back-nav">← Back to History</a>
	</nav>

	<!-- Details Container -->
	<main class="details-container">

		<%
		int orderId = Integer.parseInt(request.getParameter("orderId"));
		List<OrderItem> orderitems = (List<OrderItem>) request.getAttribute("orderitems");
		
		User user = (User)session.getAttribute("user");
		
		RestaurantDAOImpl restaurantDAO = new RestaurantDAOImpl();
		MenuDAOImpl menuDAO = new MenuDAOImpl();

		OrderDAOImpl orderDAO = new OrderDAOImpl();
		Order order = orderDAO.getOrder(orderId);
		%>


		<!-- Invoice/Order Info Header Card -->
		<div class="invoice-header">
			<div class="invoice-title">
				<h2><%=order.getOrderId()%></h2>
				<div class="invoice-meta">
					<span>📅<%=order.getOrderDate()%></span> <span>💵<%=order.getPaymentMethod()%></span>
				</div>
			</div>
			<div class="status-badge status-delivered"><%=order.getStatus()%>
			</div>
		</div>

		<!-- Info Grid (Restaurant details & Delivery Address) -->
		<div class="info-grid">
			<!-- Restaurant Info -->
			<div class="info-card">
				<%
				Restaurant restaurant = restaurantDAO.getRestaurant(order.getRestaurantId());
				%>
				<div class="card-heading">From Restaurant</div>
				<h4><%=restaurant.getName()%></h4>
				<p>
					📍
					<%=restaurant.getAddress()%></p>
			</div>

			<!-- Delivery Address -->
			<div class="info-card">
				<div class="card-heading">Delivery Address</div>
				<h4><%=user.getUserName() %></h4>
				<p>📍<%=order.getDeliveryAddress() %></p>
			</div>
		</div>

		<!-- Items Table Card -->
		<div class="items-card">
			<table class="items-table">
				<thead>
					<tr>
						<th>Dish Items</th>
						<th>Price</th>
						<th>Qty</th>
						<th>Total</th>
					</tr>
				</thead>
				<tbody>
					<%
					if (orderitems != null) {
							double itemTotal = 0.0;

						for (OrderItem item : orderitems) {
							
					%>
					<!-- Static Food Item Row 1 -->
					<tr>
						<td>

							<div class="dish-column">
								<%
								Menu menu = menuDAO.getMenu(item.getMenuId());
								%>
								<img src="<%=menu.getMenuImg()%>" alt="Biryani"
									class="dish-thumb"> <span class="dish-name"><%=menu.getName()%></span>
							</div>
						</td>
						<td><span class="price-text">₹<%=menu.getPrice()%></span></td>
						<td><span class="qty-text">x <%=item.getQuantity()%></span></td>
						<td><span class="total-text">₹<%=item.getTotalItem()%></span></td>
						<%itemTotal += item.getTotalItem();%>
					</tr>
					<%
					}
					
					%>
					<!-- Static Food Item Row 2 -->

				</tbody>
			</table>

			<!-- Billing Breakdown Summary -->
			<div class="billing-summary">
				<div class="billing-row">
					<span>Items Subtotal</span> <span>₹<%=itemTotal%></span>
				</div>
				<div class="billing-row">
					<span>Delivery Partner Fee</span> <span>₹40</span>
				</div>
				<div class="billing-row">
					<span>Platform Fee</span> <span>₹5</span>
				</div>
				<div class="billing-divider"></div>
				<div class="billing-row grand-total">
					<span>Total Amount Paid</span> <span>₹<%=itemTotal + 40 + 5%></span>
				</div>
			</div>
		</div>
		<%
					} else {
						
		%>
		<div class="items-card"
			style="text-align: center; color: var(--text-muted);">
			<p>⚠️ No items found for this order.</p>
		</div>
		<% 
					}
    %>


		<!-- Back Button -->
		<div class="btn-action-container">
			<a href="orderhistory" class="btn-back-history">Back to Order
				History</a>
		</div>

	</main>

	<!-- Footer -->
	<footer class="footer">
		<p>&copy; 2026 Foodies Dark Mode Tech Architecture. All rights
			reserved.</p>
	</footer>

</body>
</html>