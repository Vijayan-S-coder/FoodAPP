<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Add Menu Item | Foodies</title>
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
            line-height: 2.2rem;
        }

        .btn-cancel:hover {
            border-color: var(--zomato-red);
            color: var(--text-main);
        }
    </style>
</head>
<body>

    <div class="form-card">
        <h2>Add New Dish</h2>
        
        <!-- Form submits to AdminMenuServlet -->
        <form action="AdminMenuServlet" method="POST">
            <!-- Action parameter set to 'add' -->
            <input type="hidden" name="action" value="add">
            
            <!-- Hidden field to pass the restaurantId -->
            <%
            	int restaurantId = 0;
            	String resid = request.getParameter("restaurantId");
            	if(resid != null){
            		restaurantId = Integer.parseInt(resid.trim());
            	}
            
            %>
            <input type="hidden" name="restaurantId" value="<%=restaurantId%>">
            
            <div class="form-group">
                <label for="name">Dish Name</label>
                <input type="text" id="name" name="name" required placeholder="e.g. Mutton Biryani">
            </div>
            
            <div class="form-group">
                <label for="price">Price (₹)</label>
                <input type="number" id="price" name="price" min="0" step="0.01" required placeholder="e.g. 340.00">
            </div>
            
            <div class="form-group">
                <label for="category">Category</label>
                <input type="text" id="category" name="category" required placeholder="e.g. Biryani, Starters, Dessert">
            </div>
            
            <div class="form-group">
                <label for="imageUrl">Image URL</label>
                <input type="text" id="imageUrl" name="imageUrl" required placeholder="e.g. http://site.com/food.jpg">
            </div>
            
            <div class="btn-container">
                <a href="AdminMenuServlet?restaurantId=<%= restaurantId %>" class="btn btn-cancel">Cancel</a>
                <button type="submit" class="btn">Save Dish</button>
            </div>
        </form>
    </div>

</body>
</html>