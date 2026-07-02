<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>

<%@ page import="java.util.List,com.food.Model.Menu"%>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Foodies | Premium Menu View</title>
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
	--rating-green: #24963f; /* Restaurant Rating Accent */
	--veg-green: #25c143;
	--nonveg-red: #ff4d4d;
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

.nav-left {
	display: flex;
	align-items: center;
	gap: 2rem;
	flex-grow: 1;
	max-width: 65%;
}

.nav-logo {
	color: var(--zomato-red);
	font-size: 2rem;
	font-weight: 800;
	text-decoration: none;
	font-style: italic;
	letter-spacing: -1.5px;
}

.search-container {
	display: flex;
	align-items: center;
	background: #131622;
	border: 1px solid var(--border-dark);
	border-radius: 8px;
	padding: 0.6rem 1rem;
	width: 100%;
}

.search-icon {
	color: var(--text-muted);
	margin-right: 10px;
	font-size: 0.9rem;
}

.search-bar {
	background: transparent;
	border: none;
	outline: none;
	width: 100%;
	font-size: 0.95rem;
	color: var(--text-main);
}

.search-bar::placeholder {
	color: #576574;
}

/* 2. Menu Section Layout Container */
.section-container {
	max-width: 1200px;
	width: 100%;
	margin: 2.5rem auto 0 auto;
	padding: 0 2rem;
}

.section-title {
	font-size: 1.8rem;
	font-weight: 600;
	letter-spacing: -0.3px;
	margin-bottom: 1.8rem;
	color: var(--text-main);
}

/* 3. Menu Cards Grid (Identical layout to your Restaurant Cards) */
.menu-grid {
	display: grid;
	grid-template-columns: repeat(auto-fill, minmax(270px, 1fr));
	gap: 1.8rem;
	margin-bottom: 5rem;
}

.menu-card {
	background: var(--bg-card);
	border-radius: 15px;
	padding: 12px;
	transition: transform 0.2s, box-shadow 0.2s, border 0.2s;
	border: 1px solid #1e293b;
	display: flex;
	flex-direction: column;
	justify-content: space-between;
}

.menu-card:hover {
	transform: translateY(-4px);
	box-shadow: 0 8px 24px rgba(0, 0, 0, 0.5);
	border: 1px solid #334155;
}

/* 4. Menu Image Aspect Rules */
.img-wrapper {
	width: 100%;
	height: 180px;
	border-radius: 10px;
	overflow: hidden;
	position: relative;
	background-color: #0f111a;
}

.menu-img {
	width: 100%;
	height: 100%;
	object-fit: cover;
	transition: transform 0.3s ease;
}

.menu-card:hover .menu-img {
	transform: scale(1.04);
}

.card-info-row {
	display: flex;
	justify-content: space-between;
	align-items: center;
	margin-top: 0.8rem;
}

.dish-name {
	font-size: 1.1rem;
	font-weight: 600;
	color: var(--text-main);
	white-space: nowrap;
	overflow: hidden;
	text-overflow: ellipsis;
	max-width: 75%;
}

.diet-tag {
	font-size: 0.65rem;
	font-weight: 700;
	padding: 2px 6px;
	border-radius: 4px;
	text-transform: uppercase;
}

.diet-veg {
	border: 1px solid var(--veg-green);
	color: var(--veg-green);
}

.diet-nonveg {
	border: 1px solid var(--nonveg-red);
	color: var(--nonveg-red);
}

.dish-category {
	font-size: 0.88rem;
	color: var(--text-muted);
}

.dish-price {
	font-size: 1.1rem;
	font-weight: 600;
	color: var(--text-main);
}

/* Order Interaction Row */
.action-row {
	display: flex;
	justify-content: space-between;
	align-items: center;
	margin-top: 0.8rem;
	border-top: 1px solid var(--border-dark);
	padding-top: 0.8rem;
}

.btn-add {
	background-color: #131622;
	color: var(--zomato-red);
	border: 1px solid var(--border-dark);
	padding: 0.4rem 1.4rem;
	font-weight: 700;
	border-radius: 6px;
	cursor: pointer;
	transition: all 0.2s;
	text-transform: uppercase;
	font-size: 0.8rem;
}

.btn-add:hover {
	background-color: var(--zomato-red);
	color: white;
	border-color: var(--zomato-red);
}

/* Dark Footer Rules */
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
		<div class="nav-left">
			<a href="#" class="nav-logo">foodies</a>
			<div class="search-container">
				<span class="search-icon">🔍</span> <input type="text"
					class="search-bar" placeholder="Search for a dish...">
			</div>
		</div>
	</nav>

	<main class="section-container">
		<h2 class="section-title">Explore Menu Items</h2>

		<!-- Grid Layout mirroring your homepage perfectly with images -->
		<div class="menu-grid">

			<!-- Card 1 -->

			<%
			List<Menu> allmenu = (List<Menu>) request.getAttribute("menus");

			for (Menu menu : allmenu) {
			%>

			<div class="menu-card">
				<div class="img-wrapper">
					<img src="<%=menu.getMenuImg()%>" alt="Mutton Biryani"
						class="menu-img" loading="lazy">
				</div>
				<div class="card-info-row">
					<div class="dish-name"><%=menu.getName()%></div>
					<span class="diet-tag diet-nonveg"><%=menu.getCategory()%></span>
				</div>
				<div class="action-row">
					<div class="dish-price">
						₹<%=menu.getPrice()%></div>

					<form action="cartServlet">

						<input type="hidden" name="menuId"
							value=" <%=menu.getMenuId()%>"> <input type="hidden"
							name="restaurantId" value="<%=menu.getRestaurantId()%>">
						<input type="hidden" name="quantity" value="1"> <input
							type="hidden" name="action" value="add">
						<button class="btn-add">Add to Cart</button>

					</form>

				</div>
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