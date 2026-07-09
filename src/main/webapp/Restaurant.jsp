<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>

<%@ page
	import="java.util.List,com.food.Model.User, com.food.Model.Restaurant"%>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Foodies | Premium Dark Interface</title>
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

/* Search Amenities with Dark Contrast */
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

/* Authentication Controls */
.nav-right {
	display: flex;
	align-items: center;
	gap: 1.5rem;
}

.btn-auth {
	font-size: 1.05rem;
	color: var(--text-main);
	background: none;
	border: none;
	cursor: pointer;
	font-weight: 500;
	transition: color 0.2s;
	text-decoration: none;
}

.btn-auth:hover {
	color: var(--zomato-red);
}

.btn-register {
	background-color: var(--zomato-red);
	color: white !important;
	padding: 0.6rem 1.4rem;
	border-radius: 8px;
	font-weight: 500;
	transition: background-color 0.2s;
}

.btn-register:hover {
	background-color: #cb202d;
}

/* 2. Restaurant Section Layout */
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

/* 3. The Responsive Flex/Grid Dashboard Canvas Layout */
.restaurant-grid {
	display: grid;
	grid-template-columns: repeat(auto-fill, minmax(270px, 1fr));
	gap: 1.8rem;
	margin-bottom: 5rem;
}

.restaurant-card {
	background: var(--bg-card);
	border-radius: 15px;
	padding: 12px;
	cursor: pointer;
	transition: transform 0.2s, box-shadow 0.2s, border 0.2s;
	border: 1px solid #1e293b;
	text-decoration: none;
	color: inherit;
}

.restaurant-card:hover {
	transform: translateY(-4px);
	box-shadow: 0 8px 24px rgba(0, 0, 0, 0.5);
	border: 1px solid #334155;
}

.img-wrapper {
	width: 100%;
	height: 180px;
	border-radius: 10px;
	overflow: hidden;
	position: relative;
	background-color: #0f111a;
}

.restaurant-img {
	width: 100%;
	height: 100%;
	object-fit: cover;
	transition: transform 0.3s ease;
}

.restaurant-card:hover .restaurant-img {
	transform: scale(1.04);
}

.pro-offer {
	position: absolute;
	bottom: 12px;
	left: 0;
	background-color: #257cff;
	color: #ffffff;
	font-size: 0.75rem;
	font-weight: 600;
	padding: 3px 8px;
	border-radius: 0 4px 4px 0;
}

.card-info-row {
	display: flex;
	justify-content: space-between;
	align-items: center;
	margin-top: 0.8rem;
}

.res-name {
	font-size: 1.1rem;
	font-weight: 600;
	color: var(--text-main);
	white-space: nowrap;
	overflow: hidden;
	text-overflow: ellipsis;
	max-width: 75%;
}

.rating-badge {
	background-color: var(--rating-green);
	color: white;
	font-size: 0.8rem;
	font-weight: 700;
	padding: 2px 6px;
	border-radius: 6px;
	display: flex;
	align-items: center;
	gap: 2px;
	line-height: 1;
}

.res-cuisines {
	font-size: 0.88rem;
	color: var(--text-muted);
	white-space: nowrap;
	overflow: hidden;
	text-overflow: ellipsis;
	max-width: 65%;
}

.res-price {
	font-size: 0.88rem;
	color: var(--text-muted);
}

.delivery-timeline {
	display: flex;
	justify-content: flex-end;
	font-size: 0.75rem;
	font-weight: 600;
	color: var(--zomato-red);
	margin-top: 0.5rem;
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
.logout-btn {
    background: transparent;
    border: 1px solid var(--border-dark);
    color: var(--text-muted);
    padding: 0.6rem 1.2rem;
    border-radius: 8px;
    text-decoration: none;
    font-weight: 600;
    font-size: 0.9rem;
    display: inline-block;
    
    /* Smooth transitions for scaling, colors, and shadows */
    transition: background-color 0.3s ease, 
                border-color 0.3s ease, 
                color 0.3s ease, 
                transform 0.3s cubic-bezier(0.16, 1, 0.3, 1),
                box-shadow 0.3s ease;
}

.logout-btn:hover {
    background: var(--zomato-red);
    border-color: var(--zomato-red);
    color: #ffffff;
    
    /* Gently lifts the button on hover */
    transform: translateY(-2px);
    
    /* Soft red shadow glow */
    box-shadow: 0 4px 12px rgba(226, 55, 68, 0.3);
}

.logout-btn:active {
    /* Pushes it back down when clicked */
    transform: translateY(0);
}

</style>
</head>
<body>

	<nav class="navbar">
		<div class="nav-left">
			<a href="#" class="nav-logo">foodies</a>

		</div>

		<div class="nav-right">
			<% 
				User user = (User)session.getAttribute("user");
				if(user != null){
			
			%>

			<a href="orderhistory"><button class="btn-auth">Order
					History</button></a> <a href="profile.jsp"> <img
				src="https://ui-avatars.com/api/?name=<%=user.getUserName()%>&background=e23744&color=fff&rounded=true"
				alt="Profile" class="profile-icon">
			</a> <a href="login.html" class="nav-item logout-btn">Log Out</a>
			<%
				}
				else{
					
			%>
			<a href="login.html"><button class="btn-auth">Log in</button></a> <a
				href="register.html"><button class="btn-auth btn-register">Sign
					up</button></a>

			<%
				}
			%>

		</div>
	</nav>

	<main class="section-container">
		<h2 class="section-title">Popular Delivery Restaurants</h2>

		<div class="restaurant-grid">

			<%
			
				List<Restaurant> allRestaurants = (List<Restaurant>)request.getAttribute("allRestaurants");	
				for(Restaurant restaurant : allRestaurants){
			
			%>

			<a href="menu?restaurantId=<%=restaurant.getRestaurantId()%>"
				class="restaurant-card">
				<div class="img-wrapper">
					<img src="<%=restaurant.getImageURL()%>" alt="Restaurant Name"
						class="restaurant-img" loading="lazy">

				</div>

				<div class="card-info-row">
					<div class="res-name"><%= restaurant.getName() %></div>
					<div class="rating-badge"><%= restaurant.getRating() %>★
					</div>
				</div>

				<div class="card-info-row">
					<div class="res-cuisines"><%= restaurant.getCuisine_type() %></div>
				</div>

				<div class="card-info-row">
					<div class="res-name"><%= restaurant.getAddress() %></div>
				</div>
			</a>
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