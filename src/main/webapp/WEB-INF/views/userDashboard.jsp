<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=ISO-8859-1">
<title>User Dashboard</title>
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
<style>
    * {
        margin: 0;
        padding: 0;
        box-sizing: border-box;
        font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
    }
    
    body {
        background: linear-gradient(135deg, #f5f7fa 0%, #e4e8f0 100%);
        min-height: 100vh;
        color: #333;
        padding: 20px;
    }
    
    .dashboard-container {
        max-width: 1200px;
        margin: 0 auto;
        background: white;
        border-radius: 16px;
        box-shadow: 0 10px 30px rgba(0, 0, 0, 0.1);
        padding: 30px;
        transition: transform 0.3s ease, box-shadow 0.3s ease;
    }
    
    .dashboard-container:hover {
        transform: translateY(-5px);
        box-shadow: 0 15px 40px rgba(0, 0, 0, 0.15);
    }
    
    header {
        background: linear-gradient(135deg, #1a2a6c, #2a3a7c);
        color: white;
        padding: 1.5rem 0;
        border-radius: 12px 12px 0 0;
        box-shadow: 0 4px 12px rgba(0, 0, 0, 0.1);
        margin-bottom: 30px;
    }
    
    .header-content {
        max-width: 1200px;
        margin: 0 auto;
        padding: 0 20px;
        display: flex;
        justify-content: space-between;
        align-items: center;
    }
    
    .logo {
        display: flex;
        align-items: center;
        gap: 10px;
    }
    
    .logo i {
        font-size: 2rem;
        color: #4dabf7;
    }
    
    .logo h1 {
        font-size: 1.8rem;
        font-weight: 700;
    }
    
    .logo span {
        color: #4dabf7;
    }
    
    .user-info {
        display: flex;
        align-items: center;
        gap: 15px;
    }
    
    .user-avatar {
        width: 50px;
        height: 50px;
        background: linear-gradient(135deg, #4dabf7, #1a2a6c);
        border-radius: 50%;
        display: flex;
        align-items: center;
        justify-content: center;
        color: white;
        font-size: 1.2rem;
        font-weight: 600;
    }
    
    .user-details h3 {
        font-size: 1.1rem;
        margin-bottom: 5px;
    }
    
    .user-details p {
        font-size: 0.9rem;
        color: #ccc;
    }
    
    .welcome-section {
        text-align: center;
        margin-bottom: 40px;
        padding: 30px;
        background: linear-gradient(135deg, #f8f9ff, #e8f4ff);
        border-radius: 12px;
        border: 2px solid #eaeaea;
    }
    
    .welcome-section h2 {
        color: #1a2a6c;
        font-size: 2.2rem;
        margin-bottom: 10px;
        font-weight: 700;
    }
    
    .welcome-section p {
        color: #666;
        font-size: 1.1rem;
        max-width: 600px;
        margin: 0 auto;
    }
    
    .dashboard-cards {
        display: grid;
        grid-template-columns: repeat(auto-fit, minmax(300px, 1fr));
        gap: 25px;
        margin-top: 30px;
    }
    
    .card {
        background: white;
        border-radius: 12px;
        padding: 30px;
        text-align: center;
        box-shadow: 0 5px 15px rgba(0, 0, 0, 0.05);
        transition: all 0.3s ease;
        border: 1px solid #eaeaea;
        position: relative;
        overflow: hidden;
    }
    
    .card::before {
        content: '';
        position: absolute;
        top: 0;
        left: 0;
        width: 100%;
        height: 4px;
        background: linear-gradient(135deg, #1a2a6c, #4dabf7);
    }
    
    .card:hover {
        transform: translateY(-10px);
        box-shadow: 0 15px 30px rgba(0, 0, 0, 0.1);
    }
    
    .card i {
        font-size: 3.5rem;
        margin-bottom: 20px;
        color: #1a2a6c;
        transition: transform 0.3s ease;
    }
    
    .card:hover i {
        transform: scale(1.1);
    }
    
    .card h3 {
        font-size: 1.4rem;
        margin-bottom: 15px;
        color: #333;
        font-weight: 600;
    }
    
    .card p {
        color: #666;
        margin-bottom: 20px;
        font-size: 0.95rem;
        line-height: 1.5;
    }
    
    .btn {
        display: inline-flex;
        align-items: center;
        gap: 8px;
        padding: 12px 25px;
        background: linear-gradient(135deg, #1a2a6c, #2a3a7c);
        color: white;
        text-decoration: none;
        border-radius: 8px;
        font-weight: 600;
        transition: all 0.3s ease;
        box-shadow: 0 4px 15px rgba(26, 42, 108, 0.3);
    }
    
    .btn:hover {
        background: linear-gradient(135deg, #2a3a7c, #3a4a8c);
        transform: translateY(-3px);
        box-shadow: 0 6px 20px rgba(26, 42, 108, 0.4);
    }
    
    .stats-bar {
        display: grid;
        grid-template-columns: repeat(auto-fit, minmax(200px, 1fr));
        gap: 20px;
        margin-bottom: 40px;
    }
    
    .stat-card {
        background: white;
        border-radius: 10px;
        padding: 25px;
        box-shadow: 0 4px 12px rgba(0, 0, 0, 0.05);
        text-align: center;
        border-left: 4px solid #1a2a6c;
        transition: transform 0.3s ease;
    }
    
    .stat-card:hover {
        transform: translateY(-5px);
    }
    
    .stat-card i {
        font-size: 2.5rem;
        color: #1a2a6c;
        margin-bottom: 15px;
    }
    
    .stat-card h3 {
        font-size: 2rem;
        color: #1a2a6c;
        margin-bottom: 5px;
    }
    
    .stat-card p {
        color: #666;
        font-weight: 500;
    }
    
    .quick-actions {
        background: #f8f9ff;
        border-radius: 12px;
        padding: 25px;
        margin-top: 40px;
        border-left: 4px solid #1a2a6c;
    }
    
    .quick-actions h3 {
        color: #1a2a6c;
        margin-bottom: 20px;
        font-size: 1.3rem;
        display: flex;
        align-items: center;
        gap: 10px;
    }
    
    .action-links {
        display: flex;
        gap: 15px;
        flex-wrap: wrap;
    }
    
    .action-link {
        display: flex;
        align-items: center;
        gap: 8px;
        padding: 10px 20px;
        background: white;
        color: #1a2a6c;
        text-decoration: none;
        border-radius: 8px;
        font-weight: 600;
        transition: all 0.3s ease;
        border: 1px solid #eaeaea;
    }
    
    .action-link:hover {
        background: #1a2a6c;
        color: white;
        transform: translateY(-2px);
        box-shadow: 0 4px 12px rgba(26, 42, 108, 0.2);
    }
    
    footer {
        text-align: center;
        margin-top: 50px;
        padding: 20px;
        color: #666;
        border-top: 1px solid #eaeaea;
    }
    
    @media (max-width: 768px) {
        .dashboard-container {
            padding: 20px 15px;
        }
        
        .header-content {
            flex-direction: column;
            gap: 15px;
            text-align: center;
        }
        
        .dashboard-cards {
            grid-template-columns: 1fr;
        }
        
        .welcome-section h2 {
            font-size: 1.8rem;
        }
        
        .action-links {
            flex-direction: column;
        }
        
        .action-link {
            justify-content: center;
        }
        /* Logout Button Styles */
.logout-btn {
    padding: 10px 20px;
    background: linear-gradient(135deg, #c62828, #e53935);
    color: white;
    border: none;
    border-radius: 8px;
    font-size: 14px;
    text-decoration: none;
    font-weight: 600;
    display: flex;
    align-items: center;
    gap: 8px;
    transition: all 0.3s ease;
    box-shadow: 0 4px 12px rgba(198, 40, 40, 0.3);
    cursor: pointer;
    margin-left: 15px;
}

.logout-btn:hover {
    background: linear-gradient(135deg, #b71c1c, #d32f2f);
    transform: translateY(-2px);
    box-shadow: 0 6px 18px rgba(198, 40, 40, 0.4);
}

/* Rupee Icon Styles in Stats */
.stat-card h3 {
    font-size: 2rem;
    color: #1a2a6c;
    margin-bottom: 5px;
    display: flex;
    align-items: center;
    justify-content: center;
    gap: 5px;
}

.stat-card h3 .fa-rupee-sign {
    font-size: 1.5rem;
    opacity: 0.9;
}

/* Enhanced Total Spent Card */
.stat-card:nth-child(4) {
    background: linear-gradient(135deg, #fff, #f8f9ff);
    border-left: 4px solid #2e7d32;
}

.stat-card:nth-child(4) i.fa-wallet {
    color: #2e7d32;
}

.stat-card:nth-child(4) h3 {
    color: #2e7d32;
}
    }
</style>
</head>
<body>
    <div class="dashboard-container">
        <header>
    <div class="header-content">
        <div class="logo">
            <i class="fas fa-ticket-alt"></i>
            <h1>Ticket<span>Hub</span></h1>
        </div>
        <div class="user-info">
            <div class="user-avatar">
                <i class="fas fa-user"></i>
            </div>
            <div class="user-details">
                <h3>Welcome, User!</h3>
                <p>Last login: Today</p>
            </div>
            <a href="index" class="logout-btn">
                <i class="fas fa-sign-out-alt"></i> Logout
            </a>
        </div>
    </div>
</header>
        
        <div class="welcome-section">
            <h2>Welcome to Your Dashboard</h2>
            <p>Manage your events, bookings, and preferences all in one place</p>
        </div>
        
        <div class="stats-bar">
    <div class="stat-card">
        <i class="fas fa-calendar-check"></i>
        <h3>5</h3>
        <p>Upcoming Events</p>
    </div>
    <div class="stat-card">
        <i class="fas fa-ticket-alt"></i>
        <h3>12</h3>
        <p>Total Bookings</p>
    </div>
    <div class="stat-card">
        <i class="fas fa-star"></i>
        <h3>8</h3>
        <p>Reviews Given</p>
    </div>
    <div class="stat-card">
        <i class="fas fa-wallet"></i>
        <h3><i class="fas fa-rupee-sign"></i>4,560</h3>
        <p>Total Spent</p>
    </div>
</div>
        
        <div class="dashboard-cards">
            <div class="card">
                <i class="fas fa-calendar-alt"></i>
                <h3>Browse Events & Shows</h3>
                <p>Discover amazing events, concerts, and shows happening near you. Book your tickets in just a few clicks.</p>
                <a href="browseEvents" class="btn">
                    <i class="fas fa-search"></i> Explore Events
                </a>
            </div>
            
            <div class="card">
                <i class="fas fa-history"></i>
                <h3>Booking History</h3>
                <p>View your previous bookings, download tickets, and manage your upcoming events all in one place.</p>
                <a href="bookingHistory" class="btn">
                    <i class="fas fa-list"></i> View History
                </a>
            </div>
            
            <div class="card">
                <i class="fas fa-user-cog"></i>
                <h3>Account Settings</h3>
                <p>Update your profile information, change password, and manage your notification preferences.</p>
                <a href="userChangePassword" class="btn">
                    <i class="fas fa-cog"></i> Manage Account
                </a>
            </div>
        </div>
        
        <div class="quick-actions">
            <h3><i class="fas fa-bolt"></i> Quick Actions</h3>
            <div class="action-links">
                <a href="userChangePassword" class="action-link">
                    <i class="fas fa-key"></i> Change Password
                </a>
                <a href="support.jsp" class="action-link">
                    <i class="fas fa-headset"></i> Customer Support
                </a>
                <a href="faq.jsp" class="action-link">
                    <i class="fas fa-question-circle"></i> FAQ
                </a>
                <a href="index" class="action-link">
                    <i class="fas fa-sign-out-alt"></i> Logout
                </a>
            </div>
        </div>
        
        <footer>
            <p>&copy; 2023 TicketHub User Dashboard. All rights reserved.</p>
        </footer>
    </div>
</body>
</html>