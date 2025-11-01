<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=ISO-8859-1">
<title>Admin Dashboard</title>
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
    }
    
    .dashboard-container {
        max-width: 1200px;
        margin: 0 auto;
        padding: 20px;
    }
    
    header {
        background: linear-gradient(135deg, #1a2a6c, #2a3a7c);
        color: white;
        padding: 1.5rem 0;
        border-radius: 0 0 12px 12px;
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
    
    .admin-info {
        display: flex;
        align-items: center;
        gap: 10px;
    }
    
    .admin-info i {
        font-size: 1.5rem;
        color: #4dabf7;
    }
    
    /* Slider Styles */
    .slider-container {
        position: relative;
        height: 300px;
        border-radius: 12px;
        overflow: hidden;
        margin-bottom: 40px;
        box-shadow: 0 8px 20px rgba(0, 0, 0, 0.1);
    }
    
    .slider {
        height: 100%;
        position: relative;
    }
    
    .slide {
        position: absolute;
        top: 0;
        left: 0;
        width: 100%;
        height: 100%;
        opacity: 0;
        transition: opacity 1s ease;
        display: flex;
        align-items: center;
        justify-content: center;
        flex-direction: column;
        text-align: center;
        padding: 30px;
        color: white;
    }
    
    .slide.active {
        opacity: 1;
    }
    
    .slide-1 {
        background: linear-gradient(rgba(0,0,0,0.6), rgba(0,0,0,0.6)), url('https://images.unsplash.com/photo-1533174072545-7a4b6ad7a6c3?ixlib=rb-4.0.3&auto=format&fit=crop&w=1350&q=80');
        background-size: cover;
        background-position: center;
    }
    
    .slide-2 {
        background: linear-gradient(rgba(0,0,0,0.6), rgba(0,0,0,0.6)), url('https://images.unsplash.com/photo-1540575467063-178a50c2df87?ixlib=rb-4.0.3&auto=format&fit=crop&w=1350&q=80');
        background-size: cover;
        background-position: center;
    }
    
    .slide-3 {
        background: linear-gradient(rgba(0,0,0,0.6), rgba(0,0,0,0.6)), url('https://images.unsplash.com/photo-1531058020387-3be344556be6?ixlib=rb-4.0.3&auto=format&fit=crop&w=1350&q=80');
        background-size: cover;
        background-position: center;
    }
    
    .slide h2 {
        font-size: 2.5rem;
        margin-bottom: 15px;
        text-shadow: 2px 2px 4px rgba(0,0,0,0.5);
    }
    
    .slide p {
        font-size: 1.2rem;
        max-width: 700px;
        text-shadow: 1px 1px 3px rgba(0,0,0,0.5);
    }
    
    .slider-nav {
        position: absolute;
        bottom: 20px;
        left: 50%;
        transform: translateX(-50%);
        display: flex;
        gap: 10px;
    }
    
    .slider-dot {
        width: 12px;
        height: 12px;
        border-radius: 50%;
        background: rgba(255,255,255,0.5);
        cursor: pointer;
        transition: background 0.3s ease;
    }
    
    .slider-dot.active {
        background: white;
    }
    
    .slider-arrow {
        position: absolute;
        top: 50%;
        transform: translateY(-50%);
        background: rgba(255,255,255,0.2);
        color: white;
        width: 50px;
        height: 50px;
        border-radius: 50%;
        display: flex;
        align-items: center;
        justify-content: center;
        font-size: 1.5rem;
        cursor: pointer;
        transition: all 0.3s ease;
        border: none;
    }
    
    .slider-arrow:hover {
        background: rgba(255,255,255,0.3);
    }
    
    .slider-arrow.prev {
        left: 20px;
    }
    
    .slider-arrow.next {
        right: 20px;
    }
    
    /* Dashboard Cards */
    .dashboard-cards {
        display: grid;
        grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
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
    }
    
    .card:hover {
        transform: translateY(-10px);
        box-shadow: 0 15px 30px rgba(0, 0, 0, 0.1);
    }
    
    .card i {
        font-size: 3rem;
        margin-bottom: 20px;
        color: #1a2a6c;
    }
    
    .card h3 {
        font-size: 1.4rem;
        margin-bottom: 15px;
        color: #333;
    }
    
    .card p {
        color: #666;
        margin-bottom: 20px;
        font-size: 0.95rem;
    }
    
    .btn {
        display: inline-block;
        padding: 12px 25px;
        background: linear-gradient(135deg, #1a2a6c, #2a3a7c);
        color: white;
        border-radius: 8px;
        text-decoration: none;
        font-weight: 600;
        transition: all 0.3s ease;
        border: none;
        cursor: pointer;
        box-shadow: 0 4px 10px rgba(26, 42, 108, 0.3);
    }
    
    .btn:hover {
        background: linear-gradient(135deg, #2a3a7c, #3a4a8c);
        transform: translateY(-3px);
        box-shadow: 0 6px 15px rgba(26, 42, 108, 0.4);
    }
    
    .stats {
        display: grid;
        grid-template-columns: repeat(auto-fit, minmax(200px, 1fr));
        gap: 20px;
        margin-top: 40px;
    }
    
    .stat-card {
        background: white;
        border-radius: 12px;
        padding: 25px;
        text-align: center;
        box-shadow: 0 5px 15px rgba(0, 0, 0, 0.05);
        transition: transform 0.3s ease;
    }
    
    .stat-card:hover {
        transform: translateY(-5px);
    }
    
    .stat-card i {
        font-size: 2.5rem;
        margin-bottom: 15px;
        color: #1a2a6c;
    }
    
    .stat-card h3 {
        font-size: 2rem;
        margin-bottom: 10px;
        color: #1a2a6c;
    }
    
    .stat-card p {
        color: #666;
        font-weight: 500;
    }
    
    footer {
        text-align: center;
        margin-top: 50px;
        padding: 20px;
        color: #666;
        border-top: 1px solid #eaeaea;
    }
    
    @media (max-width: 768px) {
        .header-content {
            flex-direction: column;
            gap: 15px;
            text-align: center;
        }
        
        .slider-container {
            height: 250px;
        }
        
        .slide h2 {
            font-size: 1.8rem;
        }
        
        .slide p {
            font-size: 1rem;
        }
        
        .dashboard-cards {
            grid-template-columns: 1fr;
        }
        .admin-info {
    display: flex;
    align-items: center;
    gap: 15px;
    background: rgba(255, 255, 255, 0.1);
    padding: 10px 20px;
    border-radius: 10px;
    backdrop-filter: blur(10px);
    border: 1px solid rgba(255, 255, 255, 0.2);
}

.admin-info i {
    font-size: 1.3rem;
    color: #4dabf7;
}

.admin-info span {
    font-weight: 600;
    color: white;
}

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
}

.logout-btn:hover {
    background: linear-gradient(135deg, #b71c1c, #d32f2f);
    transform: translateY(-2px);
    box-shadow: 0 6px 18px rgba(198, 40, 40, 0.4);
}

.logout-btn:active {
    transform: translateY(0);
}
.stat-card {
    background: white;
    border-radius: 12px;
    padding: 25px;
    text-align: center;
    box-shadow: 0 5px 15px rgba(0, 0, 0, 0.05);
    transition: transform 0.3s ease;
    position: relative;
    overflow: hidden;
}

.stat-card:hover {
    transform: translateY(-5px);
}

.stat-card i {
    font-size: 2.5rem;
    margin-bottom: 15px;
    color: #1a2a6c;
    transition: all 0.3s ease;
}

.stat-card:hover i {
    transform: scale(1.1);
    color: #2a3a7c;
}

.stat-card h3 {
    font-size: 2rem;
    margin-bottom: 10px;
    color: #1a2a6c;
    display: flex;
    align-items: center;
    justify-content: center;
    gap: 5px;
}

.stat-card p {
    color: #666;
    font-weight: 500;
}

/* Specific styling for revenue card */
.stat-card:nth-child(4) {
    background: linear-gradient(135deg, #fff, #f8f9ff);
    border-left: 4px solid #2e7d32;
}

.stat-card:nth-child(4) i {
    color: #2e7d32;
}

.stat-card:nth-child(4) h3 {
    color: #2e7d32;
}
    }
</style>
</head>
<body>
    <header>
        <div class="header-content">
            <div class="logo">
                <i class="fas fa-ticket-alt"></i>
                <h1>Admin <span>Dashboard</span></h1>
            </div>
          <div class="admin-info">
    <i class="fas fa-user-shield"></i>
    <span>Administrator</span>
    <a href="index" class="logout-btn">
        <i class="fas fa-sign-out-alt"></i> Logout
    </a>
</div>

        </div>
    </header>
    
    <div class="dashboard-container">
        <!-- Slider Section -->
        <div class="slider-container">
            <div class="slider">
                <div class="slide slide-1 active">
                    <h2>Event Management Made Easy</h2>
                    <p>Create, edit, and manage all your events from one centralized dashboard</p>
                </div>
                <div class="slide slide-2">
                    <h2>Track 
                    Bookings & Revenue</h2>
                    <p>Monitor ticket sales, customer bookings, and revenue in real-time</p>
                </div>
                <div class="slide slide-3">
                    <h2>Customer Insights</h2>
                    <p>Gain valuable insights into customer preferences and booking patterns</p>
                </div>
            </div>
            
            <button class="slider-arrow prev"><i class="fas fa-chevron-left"></i></button>
            <button class="slider-arrow next"><i class="fas fa-chevron-right"></i></button>
            
            <div class="slider-nav">
                <div class="slider-dot active"></div>
                <div class="slider-dot"></div>
                <div class="slider-dot"></div>
            </div>
        </div>
        
        <!-- Quick Stats -->
        <div class="stats">
            <div class="stat-card">
                <i class="fas fa-calendar-check"></i>
                <h3>24</h3>
                <p>Active Events</p>
            </div>
            <div class="stat-card">
                <i class="fas fa-ticket-alt"></i>
                <h3>1,248</h3>
                <p>Total Bookings</p>
            </div>
            <div class="stat-card">
                <i class="fas fa-users"></i>
                <h3>892</h3>
                <p>Registered Customers</p>
            </div>
           <div class="stat-card">
    <i class="fas fa-chart-line"></i>
    <h3><i class="fas fa-rupee-sign"></i>2,45,680</h3>
    <p>Total Revenue</p>
</div>
        </div>
        
        <!-- Dashboard Cards -->
        <div class="dashboard-cards">
            <div class="card">
                <i class="fas fa-calendar-alt"></i>
                <h3>Manage Events</h3>
                <p>Create new events, edit existing ones, and manage event details</p>
                <a href="viewEvents" class="btn">Manage Events</a>
            </div>
            
            <div class="card">
                <i class="fas fa-clipboard-list"></i>
                <h3>View Bookings</h3>
                <p>Monitor all customer bookings, check-ins, and booking history</p>
                <a href="viewBookings" class="btn">View Bookings</a>
            </div>
            
            <div class="card">
                <i class="fas fa-map-marker-alt"></i>
                <h3>Manage Venues</h3>
                <p>Add new venues, set timings, and manage location details</p>
                <a href="manageVenues" class="btn">Manage Venues</a>
            </div>
            
            <div class="card">
                <i class="fas fa-users"></i>
                <h3>View Customers</h3>
                <p>Access customer profiles, booking history, and preferences</p>
                <a href="viewCustomers" class="btn">View Customers</a>
            </div>
        </div>
        
        <footer>
            <p>&copy; 2023 TicketHub Admin Dashboard. All rights reserved.</p>
        </footer>
    </div>

    <script>
        // Slider functionality
        document.addEventListener('DOMContentLoaded', function() {
            const slides = document.querySelectorAll('.slide');
            const dots = document.querySelectorAll('.slider-dot');
            const prevBtn = document.querySelector('.slider-arrow.prev');
            const nextBtn = document.querySelector('.slider-arrow.next');
            let currentSlide = 0;
            
            // Function to show a specific slide
            function showSlide(n) {
                slides.forEach(slide => slide.classList.remove('active'));
                dots.forEach(dot => dot.classList.remove('active'));
                
                currentSlide = (n + slides.length) % slides.length;
                
                slides[currentSlide].classList.add('active');
                dots[currentSlide].classList.add('active');
            }
            
            // Next slide
            function nextSlide() {
                showSlide(currentSlide + 1);
            }
            
            // Previous slide
            function prevSlide() {
                showSlide(currentSlide - 1);
            }
            
            // Event listeners
            nextBtn.addEventListener('click', nextSlide);
            prevBtn.addEventListener('click', prevSlide);
            
            // Dot navigation
            dots.forEach((dot, index) => {
                dot.addEventListener('click', () => {
                    showSlide(index);
                });
            });
            
            // Auto slide every 5 seconds
            setInterval(nextSlide, 5000);
        });
    </script>
</body>
</html>