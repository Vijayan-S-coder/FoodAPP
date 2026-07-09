<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ page import="com.food.Model.Cart , com.food.Model.CartItem,com.food.Model.User"%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Foodies | Checkout</title>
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
	--bg-input: #1a1d2e;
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
.checkout-container {
	max-width: 1100px;
	width: 100%;
	margin: 3rem auto;
	padding: 0 2rem;
	flex: 1;
}

.checkout-title {
	font-size: 2rem;
	font-weight: 700;
	margin-bottom: 2rem;
	display: flex;
	align-items: center;
	gap: 10px;
}

.checkout-grid {
	display: grid;
	grid-template-columns: 1.4fr 1fr;
	gap: 2.5rem;
}

@media ( max-width : 900px) {
	.checkout-grid {
		grid-template-columns: 1fr;
	}
}

/* 3. Card Base Style */
.checkout-card {
	background: var(--bg-card);
	border: 1px solid var(--border-dark);
	border-radius: 15px;
	padding: 28px;
	box-shadow: 0 8px 24px rgba(0, 0, 0, 0.4);
	margin-bottom: 2rem;
}

.card-subtitle {
	font-size: 1.25rem;
	font-weight: 600;
	margin-bottom: 1.5rem;
	color: var(--text-main);
	display: flex;
	align-items: center;
	gap: 8px;
}

/* 4. Form Controls */
.form-row {
	display: grid;
	grid-template-columns: 1fr 1fr;
	gap: 1rem;
}

@media ( max-width : 600px) {
	.form-row {
		grid-template-columns: 1fr;
	}
}

.form-group {
	margin-bottom: 1.25rem;
}

.form-group label {
	display: block;
	font-size: 0.8rem;
	font-weight: 600;
	color: var(--text-muted);
	margin-bottom: 0.5rem;
	text-transform: uppercase;
	letter-spacing: 0.5px;
}

.form-control {
	width: 100%;
	background-color: var(--bg-input);
	border: 1px solid var(--border-dark);
	border-radius: 8px;
	padding: 0.8rem 1rem;
	color: var(--text-main);
	font-size: 0.95rem;
	transition: all 0.2s ease;
}

.form-control:focus {
	outline: none;
	border-color: var(--zomato-red);
	box-shadow: 0 0 0 3px rgba(226, 55, 68, 0.15);
}

textarea.form-control {
	resize: vertical;
	min-height: 80px;
}

select.form-control {
	appearance: none;
	background-image:
		url("data:image/svg+xml;charset=UTF-8,%3Csvg xmlns='http://www.w3.org/2000/svg' width='24' height='24' viewBox='0 0 24 24' fill='none' stroke='%2394a3b8' stroke-width='2' stroke-linecap='round' stroke-linejoin='round'%3E%3Cpolyline points='6 9 12 15 18 9'%3E%3C/polyline%3E%3C/svg%3E");
	background-repeat: no-repeat;
	background-position: right 1rem center;
	background-size: 1em;
	padding-right: 2.5rem;
	cursor: pointer;
}

/* 5. Summary Sidebar Panel */
.summary-card {
	background: var(--bg-card);
	border: 1px solid var(--border-dark);
	border-radius: 15px;
	padding: 24px;
	box-shadow: 0 8px 24px rgba(0, 0, 0, 0.4);
	position: sticky;
	top: 100px;
}

.summary-title {
	font-size: 1.3rem;
	font-weight: 700;
	margin-bottom: 1.5rem;
	border-bottom: 1px solid var(--border-dark);
	padding-bottom: 0.8rem;
	display: flex;
	justify-content: space-between;
	align-items: center;
}

.summary-items-list {
	max-height: 220px;
	overflow-y: auto;
	margin-bottom: 1.5rem;
	padding-right: 5px;
}

.summary-items-list::-webkit-scrollbar {
	width: 6px;
}

.summary-items-list::-webkit-scrollbar-track {
	background: transparent;
}

.summary-items-list::-webkit-scrollbar-thumb {
	background: var(--border-dark);
	border-radius: 3px;
}

.summary-items-list::-webkit-scrollbar-thumb:hover {
	background: #334155;
}

.summary-item {
	display: flex;
	justify-content: space-between;
	align-items: center;
	margin-bottom: 1rem;
	font-size: 0.95rem;
}

.summary-item-name {
	color: var(--text-main);
	font-weight: 500;
}

.summary-item-qty {
	color: var(--text-muted);
	font-size: 0.85rem;
	margin-left: 0.5rem;
}

.summary-item-price {
	font-weight: 600;
	color: var(--text-main);
}

.summary-divider {
	border-top: 1px solid var(--border-dark);
	margin: 1.25rem 0;
}

.summary-row {
	display: flex;
	justify-content: space-between;
	margin-bottom: 0.75rem;
	font-size: 0.9rem;
	color: var(--text-muted);
}

.summary-row.total {
	font-size: 1.35rem;
	font-weight: 700;
	color: var(--text-main);
	margin-top: 1rem;
}

.summary-row.total span {
	color: var(--zomato-red);
}

.btn-place-order {
	width: 100%;
	background-color: var(--zomato-red);
	color: white;
	border: none;
	padding: 1rem;
	border-radius: 8px;
	font-weight: 700;
	font-size: 1.05rem;
	cursor: pointer;
	transition: all 0.2s ease;
	margin-top: 1.5rem;
	display: flex;
	justify-content: center;
	align-items: center;
	gap: 8px;
}

.btn-place-order:hover {
	background-color: #cb202d;
	transform: translateY(-2px);
	box-shadow: 0 4px 15px rgba(226, 55, 68, 0.3);
}

.btn-place-order:active {
	transform: translateY(0);
}

.btn-back-to-cart {
	display: block;
	text-align: center;
	color: var(--text-muted);
	font-size: 0.85rem;
	margin-top: 1rem;
	text-decoration: none;
	transition: color 0.2s;
}

.btn-back-to-cart:hover {
	color: var(--text-main);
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

	<%
	Cart cart = (Cart) session.getAttribute("cart");
	Integer restaurantId = (Integer) session.getAttribute("restaurantId");
	User user = (User)session.getAttribute("user");
	%>

	<nav class="navbar">
		<a href="RestaurantServlet" class="nav-logo">foodies</a>
	</nav>

	<main class="checkout-container">
		<h2 class="checkout-title">
			<span>💳</span> Secure Checkout
		</h2>

		<form action="callcheckoutServlet" method="POST" id="checkoutForm">
			<input type="hidden" name="restaurantId"
				value="<%=restaurantId != null ? restaurantId : ""%>">

			<div class="checkout-grid">

				<div class="checkout-form-section">

					<div class="checkout-card">
						<h3 class="card-subtitle">
							<span>📍</span> Delivery Details
						</h3>

						<div class="form-group">
							<label for="fullName">Full Name</label> <input type="text"
								id="fullName" name="fullName" class="form-control" value="<%=user.getUserName()%>" required>
						</div>

						<div class="form-row">
							<div class="form-group">
								<label for="email">Email Address</label> <input type="email"
									id="email" name="email" class="form-control" value="<%=user.getEmail()%>" required>
							</div>
							<div class="form-group">
								<label for="phone">Phone Number</label> <input type="tel"
									id="phone" name="phone" class="form-control" required>
							</div>
						</div>

						<div class="form-group">
							<label for="address">Delivery Address</label>
							<textarea id="address" name="deliveryAddress" class="form-control" value="<%=user.getAddress()%>"
								required></textarea>
						</div>

						<div class="form-row">
							<div class="form-group">
								<label for="city">City</label> <input type="text" id="city"
									name="city" class="form-control" required>
							</div>
							<div class="form-group">
								<label for="pincode">Postal Code / Pincode</label> <input
									type="text" id="pincode" name="pincode" class="form-control"
									required>
							</div>
						</div>
					</div>

					<div class="checkout-card">
						<h3 class="card-subtitle">
							<span>💵</span> Payment Method
						</h3>

						<div class="form-group">
							<label for="paymentMethod">Select Mode of Payment</label> <select
								id="paymentMethod" name="paymentMethod" class="form-control"
								required>
								<option value="COD" selected>Cash on Delivery (COD)</option>
								<option value="UPI">UPI / Netbanking</option>
								<option value="Card">Credit / Debit Card</option>
							</select>
						</div>

						<p
							style="color: var(--text-muted); font-size: 0.85rem; line-height: 1.4; margin-top: 1rem;">
							💡 Orders are handled as placeholder sandbox simulations. You can
							securely simulate mock processing without entering financial
							gateway credentials.</p>
					</div>

				</div>

				<div class="checkout-summary-section">
					<div class="summary-card">
						<h3 class="summary-title">Order Summary</h3>

						<div class="summary-items-list">
							<%
							double grandTotal = 0;
							if (cart != null && !cart.getItems().isEmpty()) {
								for (CartItem item : cart.getItems().values()) {
									grandTotal += item.getTotalPrice();
							%>
							<div class="summary-item">
								<div>
									<span class="summary-item-name"><%=item.getName()%></span> <span
										class="summary-item-qty">x <%=item.getQuantity()%></span>
								</div>
								<span class="summary-item-price">₹<%=(int) item.getTotalPrice()%></span>
							</div>
							<%
							}
							} else {
							%>
							<div class="summary-item">
								<span class="summary-item-name"
									style="color: var(--text-muted);">No items in cart</span>
							</div>
							<%
							}
							double deliveryFee = 40;
							double platformFee = 5;
							double finalAmount = grandTotal + deliveryFee + platformFee;
							%>
						</div>

						<div class="summary-divider"></div>

						<div class="summary-row">
							<span>Grand Total</span> <span>₹<%=(int) grandTotal%></span>
						</div>

						<div class="summary-row">
							<span>Delivery Partner Fee</span> <span>₹<%=(int) deliveryFee%></span>
						</div>

						<div class="summary-row">
							<span>Platform Fee</span> <span>₹<%=(int) platformFee%></span>
						</div>

						<div class="summary-divider"></div>

						<div class="summary-row total">
							<span>Total Amount</span> <span>₹<%=(int) finalAmount%></span>
						</div>
						
						<%session.setAttribute("finalAmount",finalAmount); %>
						<button type="submit" class="btn-place-order">
							Place Order <span>➔</span>
						</button>

						<a href="cart.jsp" class="btn-back-to-cart">Edit Items in Cart</a>
					</div>
				</div>

			</div>
		</form>
	</main>

	<footer class="footer">
		<p>&copy; 2026 Foodies Dark Mode Tech Architecture. All rights
			reserved.</p>
	</footer>
</body>
</html>