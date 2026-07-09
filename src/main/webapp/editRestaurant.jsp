<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>

<%@ page
	import="com.food.DAOImpl.RestaurantDAOImpl,com.food.Model.Restaurant,com.food.Model.User"%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Add Restaurant | Foodies</title>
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
	--bg-input: #0c0d14;
	--text-main: #f1f5f9;
	--text-muted: #94a3b8;
	--border-dark: #1e293b;
}

body {
	background-color: var(--bg-dark);
	color: var(--text-main);
	min-height: 100vh;
	display: flex;
	justify-content: center;
	align-items: center;
	padding: 2rem;
}

.form-card {
	background: var(--bg-card);
	border: 1px solid var(--border-dark);
	border-radius: 20px;
	width: 100%;
	max-width: 500px;
	padding: 2.5rem;
	box-shadow: 0 10px 45px rgba(0, 0, 0, 0.4);
}

.form-card h2 {
	font-size: 1.6rem;
	font-weight: 700;
	margin-bottom: 1.5rem;
}

.form-group {
	display: flex;
	flex-direction: column;
	gap: 0.5rem;
	margin-bottom: 1.2rem;
}

.form-group label {
	font-size: 0.85rem;
	font-weight: 600;
	color: var(--text-muted);
}

.form-group input {
	background: var(--bg-input);
	border: 1px solid var(--border-dark);
	border-radius: 8px;
	padding: 0.8rem;
	color: var(--text-main);
	font-size: 0.95rem;
	transition: border-color 0.2s;
}

.form-group input:focus {
	border-color: var(--zomato-red);
	outline: none;
}

.btn-container {
	display: flex;
	justify-content: flex-end;
	gap: 1rem;
	margin-top: 2rem;
}

.btn {
	background: var(--zomato-red);
	color: white;
	padding: 0.8rem 1.6rem;
	border: none;
	border-radius: 8px;
	font-weight: 600;
	font-size: 0.95rem;
	cursor: pointer;
	text-decoration: none;
	text-align: center;
	transition: background-color 0.2s;
}

.btn:hover {
	background: #cb202d;
}

.btn-cancel {
	background: transparent;
	border: 1px solid var(--border-dark);
	color: var(--text-muted);
}

.btn-cancel:hover {
	border-color: var(--zomato-red);
	color: var(--text-main);
}
</style>
</head>
<body>

	<div class="form-card">
		<h2>Update Restaurant</h2>
		<br>
		<!-- Form submits to AdminRestaurantServlet -->
		<form action="AdminRestaurantServlet" method="POST">
			<!-- Hidden action parameter set to 'add' -->
			
			<%
            int restaurantId = 0;
            String resid = request.getParameter("restaurantId");
            if(resid != null){
            	restaurantId = Integer.parseInt(resid.trim());
            }
            RestaurantDAOImpl restaurantDAOImpl = new RestaurantDAOImpl();
            Restaurant restaurant = restaurantDAOImpl.getRestaurant(restaurantId);
            
            User user = (User)session.getAttribute("user");
            
            String backLink = "OwnerDashBoardServlet";
            if(user.getRole().equalsIgnoreCase("Admin")){
            	backLink = "AdminServlet";
            }
            
            if(restaurant != null){
            	
            %>
			
			<input type="hidden" name="action" value="update">
			<input type="hidden" name = "ownerId" value="<%=restaurant.getOwnerId()%>">
			
			<input type="hidden" name="restaurantId" value="<%=restaurantId%>">

			<div class="form-group">
				<label for="name">Restaurant Name</label> <input type="text"
					id="name" name="name" required value="<%=restaurant.getName()%>">
			</div>

			<div class="form-group">
				<label for="cuisine">Cuisine Type</label> <input type="text"
					id="cuisine" name="cuisine" required
					value="<%=restaurant.getCuisine_type()%>">
			</div>

			<div class="form-group">
				<label for="rating">Rating (0.0 to 5.0)</label> <input type="number"
					id="rating" name="rating" min="0" max="5" step="0.1" required
					value="<%=restaurant.getRating()%>">
			</div>

			<div class="form-group">
				<label for="address">Address</label> <input type="text" id="address"
					name="address" required value="<%=restaurant.getAddress()%>">
			</div>

			<div class="form-group">
				<label for="imageUrl">Image URL</label> <input type="text"
					id="imageUrl" name="imageUrl" required
					value="<%=restaurant.getImageURL()%>">
			</div>

			<%
            }
            
            %>

			<div class="btn-container">
				<a href="<%=backLink%>" class="btn btn-cancel">Cancel</a>
				<button type="submit" class="btn">Save Restaurant</button>
			</div>
		</form>
	</div>

</body>
</html>