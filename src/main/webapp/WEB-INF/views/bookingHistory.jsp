<%@ page import="java.util.*, com.r3sys.model.Booking" %>
<!DOCTYPE html>
<html>
<head>
    <title>My Bookings</title>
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
        
        .container {
            max-width: 1200px;
            margin: 0 auto;
            background: white;
            border-radius: 12px;
            box-shadow: 0 10px 30px rgba(0, 0, 0, 0.1);
            padding: 30px;
            transition: transform 0.3s ease, box-shadow 0.3s ease;
        }
        
        .container:hover {
            transform: translateY(-5px);
            box-shadow: 0 15px 40px rgba(0, 0, 0, 0.15);
        }
        
        .page-header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 30px;
            padding-bottom: 15px;
            border-bottom: 2px solid #eaeaea;
        }
        
        .page-header h2 {
            color: #1a2a6c;
            font-size: 28px;
            font-weight: 700;
            display: flex;
            align-items: center;
            gap: 10px;
        }
        
        .page-header h2 i {
            color: #1a2a6c;
        }
        
        .back-btn {
            display: inline-flex;
            align-items: center;
            gap: 8px;
            padding: 10px 20px;
            background: #f8f9fa;
            color: #1a2a6c;
            text-decoration: none;
            border-radius: 8px;
            font-weight: 600;
            transition: all 0.3s ease;
            border: 1px solid #eaeaea;
        }
        
        .back-btn:hover {
            background: #1a2a6c;
            color: white;
            transform: translateY(-2px);
        }
        
        table {
            width: 100%;
            border-collapse: collapse;
            margin-top: 20px;
            box-shadow: 0 5px 15px rgba(0, 0, 0, 0.05);
            border-radius: 10px;
            overflow: hidden;
        }
        
        th {
            background: linear-gradient(135deg, #1a2a6c, #2a3a7c);
            color: white;
            padding: 16px 12px;
            text-align: left;
            font-weight: 600;
            font-size: 15px;
        }
        
        td {
            padding: 14px 12px;
            border-bottom: 1px solid #eaeaea;
            transition: background 0.3s ease;
        }
        
        tr:hover td {
            background: #f8f9ff;
        }
        
        tr:last-child td {
            border-bottom: none;
        }
        
        .status {
            padding: 6px 12px;
            border-radius: 20px;
            font-size: 13px;
            font-weight: 600;
            text-align: center;
            display: inline-block;
        }
        
        .status-booked {
            background: #e7f5e9;
            color: #2e7d32;
        }
        
        .status-cancelled {
            background: #ffeaea;
            color: #c62828;
        }
        
        .status-completed {
            background: #e3f2fd;
            color: #1565c0;
        }
        
        .action-buttons {
            display: flex;
            gap: 8px;
            flex-wrap: wrap;
        }
        
        .btn {
            padding: 8px 16px;
            border: none;
            border-radius: 6px;
            font-size: 13px;
            font-weight: 600;
            cursor: pointer;
            transition: all 0.3s ease;
            display: inline-flex;
            align-items: center;
            gap: 5px;
            text-decoration: none;
        }
        
        .btn-cancel {
            background: #ffebee;
            color: #c62828;
            border: 1px solid #ffcdd2;
        }
        
        .btn-cancel:hover {
            background: #c62828;
            color: white;
            transform: translateY(-2px);
        }
        
        .btn-view {
            background: #e8f5e9;
            color: #2e7d32;
            border: 1px solid #c8e6c9;
        }
        
        .btn-view:hover {
            background: #2e7d32;
            color: white;
            transform: translateY(-2px);
        }
        
        .empty-state {
            text-align: center;
            padding: 60px 20px;
            color: #666;
        }
        
        .empty-state i {
            font-size: 4rem;
            color: #ddd;
            margin-bottom: 20px;
        }
        
        .empty-state h3 {
            font-size: 1.5rem;
            margin-bottom: 10px;
            color: #888;
        }
        
        .empty-state p {
            font-size: 1rem;
            max-width: 400px;
            margin: 0 auto 25px;
        }
        
        .empty-state .btn {
            padding: 12px 25px;
            background: #1a2a6c;
            color: white;
        }
        
        .empty-state .btn:hover {
            background: #2a3a7c;
        }
        
        .stats-bar {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(200px, 1fr));
            gap: 15px;
            margin-bottom: 30px;
        }
        
        .stat-card {
            background: white;
            border-radius: 10px;
            padding: 20px;
            box-shadow: 0 4px 12px rgba(0, 0, 0, 0.05);
            text-align: center;
            border-left: 4px solid #1a2a6c;
            transition: transform 0.3s ease;
        }
        
        .stat-card:hover {
            transform: translateY(-5px);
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
        
        @media (max-width: 768px) {
            .container {
                padding: 20px 15px;
            }
            
            table {
                display: block;
                overflow-x: auto;
            }
            
            .page-header {
                flex-direction: column;
                align-items: flex-start;
                gap: 15px;
            }
            
            .action-buttons {
                flex-direction: column;
            }
            
            .btn {
                justify-content: center;
            }
        }
    </style>
</head>
<body>
<div class="container">
    <div class="page-header">
        <h2><i class="fas fa-history"></i> Booking History</h2>
        <a href="userDashboard" class="back-btn">
            <i class="fas fa-arrow-left"></i> Back to Dashboard
        </a>
    </div>
    
    <%
        List<Booking> allBookings = (List<Booking>) request.getAttribute("bookingList");
        if (allBookings != null && !allBookings.isEmpty()) {
            
            // Calculate statistics without lambda expressions
            int activeBookingsCount = 0;
            double totalAmount = 0.0;
            
            for (Booking b : allBookings) {
                if ("Booked".equalsIgnoreCase(b.getStatus())) {
                    activeBookingsCount++;
                }
                totalAmount += b.getTotalAmount();
            }
    %>
    
   <div class="stats-bar">
    <div class="stat-card">
        <h3><%= allBookings.size() %></h3>
        <p>Total Bookings</p>
    </div>
    <div class="stat-card">
        <h3><%= activeBookingsCount %></h3>
        <p>Active Bookings</p>
    </div>
    <div class="stat-card">
        <h3><i class="fas fa-rupee-sign"></i><%= String.format("%.2f", totalAmount) %></h3>
        <p>Total Spent</p>
    </div>
</div>
    
    <table>
        <tr>
            <th>Booking ID</th>
            <th>Event</th>
            <th>Date</th>
            <th>Seats</th>
            <th>Amount</th>
            <th>Status</th>
            <th>Actions</th>
        </tr>
        <%
            for (Booking b : allBookings) {
                String statusClass = "";
                if ("Booked".equalsIgnoreCase(b.getStatus())) {
                    statusClass = "status-booked";
                } else if ("Cancelled".equalsIgnoreCase(b.getStatus())) {
                    statusClass = "status-cancelled";
                } else {
                    statusClass = "status-completed";
                }
        %>
        <tr>
            <td><strong>#<%= b.getId() %></strong></td>
            <td><%= b.getEventId() %></td>
            <td><%= b.getBookingDate() %></td>
            <td><%= b.getSeatsBooked() %></td>
           <td><strong><i class="fas fa-rupee-sign"></i><%= b.getTotalAmount() %></strong></td>
            <td><span class="status <%= statusClass %>"><%= b.getStatus() %></span></td>
            <td>
                <div class="action-buttons">
				    <% if ("Booked".equalsIgnoreCase(b.getStatus())) { %>
				        <form action="cancelBooking" method="post" style="display:inline;">
				            <input type="hidden" name="id" value="<%= b.getId() %>">
				            <button type="submit" class="btn btn-cancel">
				                <i class="fas fa-times"></i> Cancel
				            </button>
				        </form>
				        <form action="viewTicket" method="get" style="display:inline;">
				            <input type="hidden" name="id" value="<%= b.getId() %>">
				            <button type="submit" class="btn btn-view">
				                <i class="fas fa-ticket-alt"></i> View Ticket
				            </button>
				        </form>
				    <% } else if ("Cancelled".equalsIgnoreCase(b.getStatus())) { %>
				        <span class="status status-cancelled">Cancelled</span>
				    <% } else if ("Pending".equalsIgnoreCase(b.getStatus())) { %>
				        <form action="showPaymentPage" method="get">
    <input type="hidden" name="bookingId" value="<%= b.getId() %>">
    <button type="submit" class="btn btn-pay">Complete Payment</button>
</form>

				    <% } else { %>
				        <span class="status status-completed"><%= b.getStatus() %></span>
				    <% } %>
				</div>
            </td>
        </tr>
        <%
            }
        %>
    </table>
    <%
        } else {
    %>
    <div class="empty-state">
        <i class="fas fa-calendar-times"></i>
        <h3>No Bookings Found</h3>
        <p>You haven't made any bookings yet. Explore our events and book your tickets!</p>
        <a href="events.jsp" class="btn">
            <i class="fas fa-search"></i> Browse Events
        </a>
    </div>
    <% } %>
</div>
</body>
</html>