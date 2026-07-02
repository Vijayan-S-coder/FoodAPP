<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ page import="com.food.Model.Cart , com.food.Model.CartItem"%>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Foodies | Your Cart</title>
<style>
/* Global Brand Rules - Premium Dark Palette */
* {
	margin: 0;
	padding: 0;
	box-sizing: border-box;
	font-family: 'Segoe UI', Helvetica, Arial, sans-serif;
}

:root {
	--zomato-red: #e23744; /* Accent Crimson Brand Color */
	--bg-dark: #090a0f; /* Deep Pitch Black Canvas */
	--bg-card: #131520; /* Elevated Dark Grey Card Surface */
	--text-main: #f1f5f9; /* Pure Crisp White Typography */
	--text-muted: #94a3b8; /* High-Contrast Secondary Slate */
	--border-dark: #1e293b; /* Subtle Border Outlines */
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

/* 2. Container Layout */
.cart-container {
	max-width: 900px;
	width: 100%;
	margin: 3rem auto;
	padding: 0 2rem;
	flex: 1;
}

.cart-title {
	font-size: 2rem;
	font-weight: 700;
	margin-bottom: 2rem;
	display: flex;
	align-items: center;
	gap: 10px;
}

/* 3. Card/Table Style */
.cart-card {
	background: var(--bg-card);
	border: 1px solid var(--border-dark);
	border-radius: 15px;
	padding: 24px;
	box-shadow: 0 8px 24px rgba(0, 0, 0, 0.4);
}

.cart-table {
	width: 100%;
	border-collapse: collapse;
	text-align: left;
}

.cart-table th {
	border-bottom: 2px solid var(--border-dark);
	padding: 12px 16px;
	color: var(--text-muted);
	font-weight: 600;
	text-transform: uppercase;
	font-size: 0.8rem;
	letter-spacing: 0.5px;
}

.cart-table td {
	padding: 18px 16px;
	border-bottom: 1px solid var(--border-dark);
	vertical-align: middle;
}

.item-name {
	font-weight: 600;
	color: var(--text-main);
	font-size: 1.05rem;
}

.item-price {
	color: var(--text-muted);
}

/* 4. Quantity Controls */
.quantity-control {
	display: inline-flex;
	align-items: center;
	background: #1e2230;
	border: 1px solid var(--border-dark);
	border-radius: 8px;
	overflow: hidden;
}

.btn-qty {
	display: inline-block;
	width: 32px;
	height: 32px;
	line-height: 30px;
	text-align: center;
	background-color: transparent;
	color: var(--text-main);
	text-decoration: none;
	font-weight: 700;
	font-size: 1.1rem;
	transition: all 0.2s;
}

.btn-qty:hover {
	background-color: var(--zomato-red);
	color: white;
}

.qty-val {
	padding: 0 14px;
	font-weight: 600;
	min-width: 36px;
	text-align: center;
	color: var(--text-main);
}

/* 5. Buttons and Links */
.btn-action {
	text-decoration: none;
	font-weight: 600;
	font-size: 0.85rem;
	transition: all 0.2s;
	display: inline-block;
	cursor: pointer;
}

.btn-remove {
	color: var(--zomato-red);
	background: transparent;
	border: 1px solid var(--border-dark);
	padding: 6px 14px;
	border-radius: 6px;
}

.btn-remove:hover {
	background-color: var(--zomato-red);
	color: white;
	border-color: var(--zomato-red);
}

/* Total Section */
.cart-summary {
	margin-top: 2rem;
	display: flex;
	justify-content: space-between;
	align-items: center;
	padding-top: 1.5rem;
	border-top: 1px solid var(--border-dark);
}

.grand-total {
	font-size: 1.4rem;
	font-weight: 700;
	color: var(--text-main);
}

.grand-total span {
	color: var(--zomato-red);
}

.checkout-actions {
	display: flex;
	gap: 1rem;
}

.btn-checkout {
	background-color: var(--zomato-red);
	color: white;
	padding: 0.8rem 1.8rem;
	border-radius: 8px;
	font-weight: 700;
	text-decoration: none;
	transition: background-color 0.2s;
	font-size: 0.95rem;
}

.btn-checkout:hover {
	background-color: #cb202d;
}

.btn-continue {
	background-color: #131622;
	color: var(--text-muted);
	border: 1px solid var(--border-dark);
	padding: 0.8rem 1.8rem;
	border-radius: 8px;
	font-weight: 600;
	text-decoration: none;
	transition: all 0.2s;
	font-size: 0.95rem;
}

.btn-continue:hover {
	background-color: var(--border-dark);
	color: var(--text-main);
}

/* Empty Cart State */
.empty-cart {
	text-align: center;
	padding: 4rem 2rem;
}

.empty-icon {
	font-size: 4rem;
	margin-bottom: 1.5rem;
}

.empty-text {
	font-size: 1.25rem;
	color: var(--text-muted);
	margin-bottom: 2rem;
}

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

	<nav class="navbar">
		<a href="RestaurantServlet" class="nav-logo">foodies</a>
	</nav>

	<main class="cart-container">
		<h2 class="cart-title"><span>🛒</span> Your Ordered Feast</h2>

		<div class="cart-card">
			<%
			Cart cart = (Cart) session.getAttribute("cart");
			Integer restaurantId = (Integer) session.getAttribute("restaurantId");
			
			if (cart != null && !cart.getItems().isEmpty()) {
				double grandTotal = 0;
			%>

			<table class="cart-table">
				<thead>
					<tr>
						<th>Item Name</th>
						<th>Price</th>
						<th>Quantity</th>
						<th>Total</th>
						<th>Actions</th>
					</tr>
				</thead>

				<tbody>
					<%
					for (CartItem item : cart.getItems().values()) {
						grandTotal += item.getTotalPrice();
					%>
					<tr>
						<td>
							<div class="item-name"><%= item.getName() %></div>
						</td>
						<td>
							<div class="item-price">₹<%= (int) item.getPrice() %></div>
						</td>
						<td>
							<div class="quantity-control">
								<a href="cartServlet?action=update&menuId=<%= item.getMenuId() %>&restaurantId=<%= restaurantId %>&quantity=<%= item.getQuantity() - 1 %>" class="btn-qty">-</a>
								<span class="qty-val"><%= item.getQuantity() %></span>
								<a href="cartServlet?action=update&menuId=<%= item.getMenuId() %>&restaurantId=<%= restaurantId %>&quantity=<%= item.getQuantity() + 1 %>" class="btn-qty">+</a>
							</div>
						</td>
						<td>
							<div class="item-name">₹<%= item.getTotalPrice() %></div>
						</td>
						<td>
							<a href="cartServlet?action=delete&menuId=<%= item.getMenuId() %>&restaurantId=<%= restaurantId %>" class="btn-action btn-remove">Remove</a>
						</td>
					</tr>
					<%
					}
					%>
				</tbody>
			</table>

			<div class="cart-summary">
				<div class="grand-total">
					Grand Total: <span>₹<%= (int) grandTotal %></span>
				</div>
				<div class="checkout-actions">
					<a href="menu?restaurantId=<%= restaurantId %>" class="btn-continue">Add More Items</a>
					<a href="checkout.jsp" class="btn-checkout">Proceed to Checkout</a>
				</div>
			</div>

			<%
			} else {
			%>
			<div class="empty-cart">
				<div class="empty-icon">🛍️</div>
				<p class="empty-text">Your cart is feeling light! Add some delicious meals to fill it up.</p>
				<a href="RestaurantServlet" class="btn-checkout">Browse Restaurants</a>
			</div>
			<%
			}
			%>
		</div>
	</main>

	<footer class="footer">
		<p>&copy; 2026 Foodies Dark Mode Tech Architecture. All rights
			reserved.</p>
	</footer>

</body>
</html>