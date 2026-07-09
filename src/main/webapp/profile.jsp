<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import = "com.food.Model.User,java.text.SimpleDateFormat" %>    

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>User Profile | Foodies</title>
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
            display: flex;
            flex-direction: column;
            align-items: center;
        }

        .header {
            width: 100%;
            max-width: 600px;
            display: flex;
            justify-content: space-between;
            align-items: center;
            border-bottom: 1px solid var(--border-dark);
            padding-bottom: 1.5rem;
            margin-bottom: 3rem;
        }

        .brand-logo {
            font-size: 2rem;
            font-weight: 800;
            color: var(--zomato-red);
            font-style: italic;
            text-decoration: none;
        }

        .back-btn {
            background: transparent;
            border: 1px solid var(--border-dark);
            color: var(--text-muted);
            padding: 0.6rem 1.2rem;
            border-radius: 8px;
            text-decoration: none;
            transition: all 0.2s;
        }

        .back-btn:hover {
            border-color: var(--zomato-red);
            color: var(--text-main);
        }

        /* CARD LOAD ANIMATION */
        @keyframes fadeInUp {
            from {
                opacity: 0;
                transform: translateY(30px);
            }
            to {
                opacity: 1;
                transform: translateY(0);
            }
        }

        .profile-card {
            background: var(--bg-card);
            border: 1px solid var(--border-dark);
            border-radius: 24px;
            width: 100%;
            max-width: 500px;
            padding: 3rem 2.5rem;
            box-shadow: 0 15px 50px rgba(0, 0, 0, 0.5);
            display: flex;
            flex-direction: column;
            align-items: center;
            animation: fadeInUp 0.6s cubic-bezier(0.16, 1, 0.3, 1) forwards;
        }

        /* AVATAR STYLE & HOVER ANIMATION */
        .avatar-container {
            margin-bottom: 2rem;
            position: relative;
        }

        .profile-avatar {
            width: 110px;
            height: 110px;
            border-radius: 50%;
            border: 3px solid var(--border-dark);
            transition: transform 0.4s cubic-bezier(0.175, 0.885, 0.32, 1.275), 
                        box-shadow 0.3s ease, 
                        border-color 0.3s ease;
        }

        .profile-avatar:hover {
            transform: scale(1.08);
            border-color: var(--zomato-red);
            box-shadow: 0 0 25px rgba(226, 55, 68, 0.4);
        }

        .profile-title {
            font-size: 1.8rem;
            font-weight: 800;
            margin-bottom: 2.5rem;
            text-align: center;
        }

        .info-list {
            width: 100%;
            display: flex;
            flex-direction: column;
            gap: 1.5rem;
            margin-bottom: 2.5rem;
        }

        /* ROW FADE-IN ANIMATION */
        @keyframes fadeInRight {
            from {
                opacity: 0;
                transform: translateX(-15px);
            }
            to {
                opacity: 1;
                transform: translateX(0);
            }
        }

        .detail-row {
            display: flex;
            justify-content: space-between;
            border-bottom: 1px solid #1e293b;
            padding-bottom: 0.8rem;
            opacity: 0;
            animation: fadeInRight 0.5s ease-out forwards;
        }

        /* Staggered load effect */
        .detail-row:nth-child(1) { animation-delay: 0.15s; }
        .detail-row:nth-child(2) { animation-delay: 0.25s; }
        .detail-row:nth-child(3) { animation-delay: 0.35s; }
        .detail-row:nth-child(4) { animation-delay: 0.45s; }
        .detail-row:nth-child(5) { animation-delay: 0.55s; }

        .label {
            font-size: 0.9rem;
            font-weight: 600;
            color: var(--text-muted);
            text-transform: uppercase;
            letter-spacing: 0.5px;
        }

        .value {
            font-size: 1.05rem;
            font-weight: 700;
            color: var(--text-main);
            text-align: right;
        }

        .role-badge {
            background: rgba(226, 55, 68, 0.15);
            color: var(--zomato-red);
            padding: 4px 10px;
            border-radius: 20px;
            font-size: 0.8rem;
            font-weight: 700;
            text-transform: uppercase;
        }

        .btn-edit {
            background: var(--zomato-red);
            color: white;
            padding: 0.8rem 2rem;
            border: none;
            border-radius: 10px;
            font-weight: 700;
            font-size: 1rem;
            cursor: pointer;
            text-decoration: none;
            text-align: center;
            width: 100%;
            transition: background-color 0.2s, transform 0.2s;
        }

        .btn-edit:hover {
            background: #cb202d;
            transform: translateY(-2px);
        }
        
        .btn-edit:active {
            transform: translateY(0);
        }
    </style>
</head>
<body>
	   <%
        	User user = (User)session.getAttribute("user");
        	SimpleDateFormat sdf = new  SimpleDateFormat();
        	
        	String backLink = "RestaurantServlet";
        	if(user != null && user.getRole().equals("Restaurant Owner")){
        		backLink = "OwnerDashBoardServlet";
        	}
        	
        %>
    <header class="header">
        <a href="RestaurantServlet" class="brand-logo">foodies</a>
        <!-- Dynamic link back to owner or customer landing page goes here -->
        <a href="<%=backLink %>" class="back-btn">← Back</a>
    </header>

    <div class="profile-card">
        <div class="avatar-container">
            <!-- Initial initials avatar -->
            <img src="https://ui-avatars.com/api/?name=User+Name&background=e23744&color=fff&rounded=true&size=128" 
                 class="profile-avatar" 
                 alt="User Avatar">
        </div>
        
        <h2 class="profile-title">My Profile</h2>
        
        <div class="info-list">
            <div class="detail-row">
                <span class="label">Full Name</span>
                <span class="value"><%=user.getUserName() %></span>
            </div>
            
            <div class="detail-row">
                <span class="label">Email Address</span>
                <span class="value"><%=user.getEmail() %></span>
            </div>
            
            <div class="detail-row">
                <span class="label">Account Role</span>
                <span class="value"><span class="role-badge"><%=user.getRole() %></span></span>
            </div>
            
            <div class="detail-row">
                <span class="label">Location</span>
                <span class="value"><%=user.getAddress() %></span>
            </div>
            
            <div class="detail-row">
                <span class="label">Member Since</span>
                <span class="value"><%=sdf.format(user.getCreatedDate())%></span>
            </div>
        </div>
        
        <a href="editProfile.jsp" class="btn-edit">Edit Profile Details</a>
    </div>

</body>
</html>