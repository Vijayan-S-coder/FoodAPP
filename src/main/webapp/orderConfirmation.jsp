<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Order Placed Successfully!</title>
    <style>
        body {
            background-color: #090a0f;
            color: #f1f5f9;
            font-family: 'Segoe UI', sans-serif;
            display: flex;
            align-items: center;
            justify-content: center;
            min-height: 100vh;
            margin: 0;
        }
        .success-card {
            background: #131520;
            border: 1px solid #1e293b;
            padding: 3rem;
            border-radius: 15px;
            text-align: center;
            box-shadow: 0 8px 24px rgba(0, 0, 0, 0.5);
            max-width: 500px;
        }
        .icon {
            font-size: 4rem;
            color: #22c55e;
            margin-bottom: 1rem;
        }
        h1 {
            color: #f1f5f9;
            margin-bottom: 1rem;
        }
        p {
            color: #94a3b8;
            margin-bottom: 2rem;
            line-height: 1.6;
        }
        .btn-home {
            background-color: #e23744;
            color: white;
            text-decoration: none;
            padding: 0.8rem 2rem;
            border-radius: 8px;
            font-weight: 600;
            transition: background 0.2s;
        }
        .btn-home:hover {
            background-color: #cb202d;
        }
    </style>
</head>
<body>
    <div class="success-card">
        <div class="icon">🎉</div>
        <h1>Order Placed Successfully!</h1>
        <p>Thank you for ordering with Foodies! Your food delivery pipeline is initialized, and our partner driver will arrive shortly at your address.</p>
        <a href="RestaurantServlet" class="btn-home">Back to Homepage</a>
    </div>
</body>
</html>