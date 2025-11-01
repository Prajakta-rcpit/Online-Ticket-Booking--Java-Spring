<%@page import="java.util.Map"%>
<%@ page import="java.util.*, com.r3sys.model.User" %>
<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=ISO-8859-1">
<title>All Customers Management</title>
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
        border-radius: 16px;
        box-shadow: 0 10px 30px rgba(0, 0, 0, 0.1);
        padding: 30px;
        transition: transform 0.3s ease, box-shadow 0.3s ease;
    }
    
    .container:hover {
        transform: translateY(-5px);
        box-shadow: 0 15px 40px rgba(0, 0, 0, 0.15);
    }
    
    .page-header {
        text-align: center;
        margin-bottom: 40px;
        padding-bottom: 20px;
        border-bottom: 2px solid #eaeaea;
    }
    
    .page-header h1 {
        color: #1a2a6c;
        font-size: 2.5rem;
        font-weight: 700;
        margin-bottom: 10px;
        display: flex;
        align-items: center;
        justify-content: center;
        gap: 15px;
    }
    
    .page-header p {
        color: #666;
        font-size: 1.1rem;
        max-width: 600px;
        margin: 0 auto;
    }
    
    .header-actions {
        display: flex;
        justify-content: space-between;
        align-items: center;
        margin-bottom: 30px;
        background: #f8f9ff;
        padding: 20px;
        border-radius: 12px;
        border-left: 4px solid #1a2a6c;
    }
    
    .search-form {
        display: flex;
        gap: 15px;
        align-items: center;
    }
    
    .search-form input {
        padding: 12px 18px;
        border: 2px solid #e1e5ee;
        border-radius: 10px;
        font-size: 15px;
        transition: all 0.3s ease;
        background-color: white;
        width: 300px;
    }
    
    .search-form input:focus {
        outline: none;
        border-color: #1a2a6c;
        box-shadow: 0 0 0 3px rgba(26, 42, 108, 0.1);
    }
    
    .search-form button {
        padding: 12px 25px;
        background: linear-gradient(135deg, #1a2a6c, #2a3a7c);
        color: white;
        border: none;
        border-radius: 10px;
        font-size: 15px;
        font-weight: 600;
        cursor: pointer;
        transition: all 0.3s ease;
        box-shadow: 0 4px 15px rgba(26, 42, 108, 0.3);
        display: flex;
        align-items: center;
        gap: 8px;
    }
    
    .search-form button:hover {
        background: linear-gradient(135deg, #2a3a7c, #3a4a8c);
        transform: translateY(-2px);
        box-shadow: 0 6px 20px rgba(26, 42, 108, 0.4);
    }
    
    .export-btn {
        padding: 12px 25px;
        background: linear-gradient(135deg, #2e7d32, #4caf50);
        color: white;
        border: none;
        border-radius: 10px;
        font-size: 15px;
        font-weight: 600;
        cursor: pointer;
        transition: all 0.3s ease;
        box-shadow: 0 4px 15px rgba(46, 125, 50, 0.3);
        display: flex;
        align-items: center;
        gap: 8px;
        text-decoration: none;
    }
    
    .export-btn:hover {
        background: linear-gradient(135deg, #4caf50, #66bb6a);
        transform: translateY(-2px);
        box-shadow: 0 6px 20px rgba(46, 125, 50, 0.4);
    }
    
    .customer-table {
        width: 100%;
        border-collapse: collapse;
        margin-top: 20px;
        box-shadow: 0 5px 15px rgba(0, 0, 0, 0.05);
        border-radius: 12px;
        overflow: hidden;
    }
    
    .customer-table th {
        background: linear-gradient(135deg, #1a2a6c, #2a3a7c);
        color: white;
        padding: 18px 15px;
        text-align: left;
        font-weight: 600;
        font-size: 16px;
    }
    
    .customer-table td {
        padding: 16px 15px;
        border-bottom: 1px solid #eaeaea;
        transition: background 0.3s ease;
    }
    
    .customer-table tr:hover td {
        background: #f8f9ff;
    }
    
    .customer-table tr:last-child td {
        border-bottom: none;
    }
    
    .customer-id {
        font-weight: 600;
        color: #1a2a6c;
        font-size: 16px;
        display: flex;
        align-items: center;
        gap: 8px;
    }
    
    .customer-info {
        display: flex;
        align-items: center;
        gap: 12px;
    }
    
    .customer-avatar {
        width: 45px;
        height: 45px;
        background: linear-gradient(135deg, #4dabf7, #1a2a6c);
        border-radius: 50%;
        display: flex;
        align-items: center;
        justify-content: center;
        color: white;
        font-size: 1.1rem;
        font-weight: 600;
        flex-shrink: 0;
    }
    
    .customer-details {
        display: flex;
        flex-direction: column;
        gap: 4px;
    }
    
    .customer-name {
        font-weight: 600;
        color: #333;
        font-size: 15px;
    }
    
    .customer-email {
        color: #666;
        font-size: 14px;
        display: flex;
        align-items: center;
        gap: 6px;
    }
    
    .customer-phone {
        color: #666;
        font-size: 14px;
        display: flex;
        align-items: center;
        gap: 6px;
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
    
    .filters {
        display: flex;
        gap: 15px;
        margin-bottom: 20px;
        flex-wrap: wrap;
    }
    
    .filter-select {
        padding: 10px 15px;
        border: 2px solid #e1e5ee;
        border-radius: 8px;
        font-size: 14px;
        background: white;
        cursor: pointer;
        transition: all 0.3s ease;
    }
    
    .filter-select:focus {
        outline: none;
        border-color: #1a2a6c;
    }
    
    .action-buttons {
        display: flex;
        gap: 8px;
    }
    
    .btn {
        padding: 6px 12px;
        border: none;
        border-radius: 6px;
        font-size: 12px;
        font-weight: 600;
        cursor: pointer;
        transition: all 0.3s ease;
        display: inline-flex;
        align-items: center;
        gap: 4px;
        text-decoration: none;
    }
    
    .btn-view {
        background: #e3f2fd;
        color: #1565c0;
        border: 1px solid #bbdefb;
    }
    
    .btn-view:hover {
        background: #1565c0;
        color: white;
        transform: translateY(-2px);
    }
    
    .btn-email {
        background: #e8f5e9;
        color: #2e7d32;
        border: 1px solid #c8e6c9;
    }
    
    .btn-email:hover {
        background: #2e7d32;
        color: white;
        transform: translateY(-2px);
    }
    
    @media (max-width: 768px) {
        .container {
            padding: 20px 15px;
        }
        
        .page-header h1 {
            font-size: 2rem;
        }
        
        .header-actions {
            flex-direction: column;
            gap: 15px;
            align-items: stretch;
        }
        
        .search-form {
            width: 100%;
        }
        
        .search-form input {
            width: 100%;
        }
        
        .customer-table {
            display: block;
            overflow-x: auto;
        }
        
        .customer-table th,
        .customer-table td {
            padding: 12px 8px;
        }
        
        .filters {
            flex-direction: column;
        }
        
        .customer-info {
            flex-direction: column;
            align-items: flex-start;
            gap: 8px;
        }
    }
</style>
</head>
<body>
<div class="container">
    <div class="page-header">
        <h1><i class="fas fa-users"></i> All Customers</h1>
        <p>Manage and view all registered customer accounts</p>
    </div>

    <%
        List<User> allCustomers = (List<User>) request.getAttribute("customerList");
        if (allCustomers != null && !allCustomers.isEmpty()) {
    %>
    
    <div class="stats-bar">
        <div class="stat-card">
            <h3><%= allCustomers.size() %></h3>
            <p>Total Customers</p>
        </div>
        <div class="stat-card">
            <%
                int activeCustomers = allCustomers.size(); // Assuming all are active
            %>
            <h3><%= activeCustomers %></h3>
            <p>Active Customers</p>
        </div>
        <div class="stat-card">
            <h3><%= java.time.LocalDate.now().getMonth().toString() %></h3>
            <p>New This Month</p>
        </div>
        <div class="stat-card">
            <h3>98%</h3>
            <p>Satisfaction Rate</p>
        </div>
    </div>

    <% } %>

    <div class="header-actions">
        <form action="searchCustomers" method="get" class="search-form">
            <input type="text" name="keyword" placeholder="Search by name, email, or phone...">
            <button type="submit">
                <i class="fas fa-search"></i> Search
            </button>
        </form>
        
        <a href="#" class="export-btn" onclick="exportCustomers()">
            <i class="fas fa-download"></i> Export List
        </a>
    </div>

    <div class="filters">
        <select class="filter-select" onchange="filterCustomers(this.value)">
            <option value="">All Customers</option>
            <option value="recent">Recently Joined</option>
            <option value="active">Most Active</option>
            <option value="premium">Premium Members</option>
        </select>
        
        <select class="filter-select" onchange="sortCustomers(this.value)">
            <option value="">Sort By</option>
            <option value="name">Name (A-Z)</option>
            <option value="recent">Recently Added</option>
            <option value="bookings">Most Bookings</option>
        </select>
    </div>

    <table class="customer-table">
        <thead>
            <tr>
                <th>Customer ID</th>
                <th>Name</th>
                <th>Email</th>
                <th>Phone</th>
                <th>Actions</th>
            </tr>
        </thead>
        <tbody>
            <%
                if(allCustomers != null && !allCustomers.isEmpty()){
                    for(User c : allCustomers){
                        // Get initials for avatar
                        String[] nameParts = c.getuName().split(" ");
                        String initials = "";
                        if (nameParts.length > 0) {
                            initials += nameParts[0].charAt(0);
                            if (nameParts.length > 1) {
                                initials += nameParts[1].charAt(0);
                            }
                        }
            %>
            <tr>
                <td>
                    <div class="customer-id">
                        <i class="fas fa-user-circle"></i> #<%= c.getId() %>
                    </div>
                </td>
                <td>
                    <div class="customer-info">
                        <div class="customer-avatar">
                            <%= initials.toUpperCase() %>
                        </div>
                        <div class="customer-details">
                            <div class="customer-name"><%= c.getuName() %></div>
                            <div class="customer-email">
                                <i class="fas fa-envelope"></i> <%= c.getuEmail() %>
                            </div>
                        </div>
                    </div>
                </td>
                <td>
                    <div class="customer-email">
                        <i class="fas fa-envelope"></i> <%= c.getuEmail() %>
                    </div>
                </td>
                <td>
                    <div class="customer-phone">
                        <i class="fas fa-phone"></i> <%= c.getuContact() %>
                    </div>
                </td>
                <td>
                    <div class="action-buttons">
                        <button class="btn btn-view" onclick="viewCustomer(<%= c.getId() %>)">
                            <i class="fas fa-eye"></i> View
                        </button>
                        <button class="btn btn-email" onclick="emailCustomer('<%= c.getuEmail() %>')">
                            <i class="fas fa-envelope"></i> Email
                        </button>
                    </div>
                </td>
            </tr>
            <%  } 
                } else { %>
            <tr>
                <td colspan="5">
                    <div class="empty-state">
                        <i class="fas fa-users"></i>
                        <h3>No Customers Found</h3>
                        <p>No customers are currently registered. Customers will appear here once they create accounts.</p>
                    </div>
                </td>
            </tr>
            <% } %>
        </tbody>
    </table>
</div>

<script>
    function filterCustomers(filter) {
        // This would typically make an AJAX call to filter customers
        console.log('Filtering customers by:', filter);
        // For now, we'll just show an alert
        if (filter) {
            alert('Filtering customers by: ' + filter);
        } else {
            alert('Showing all customers');
        }
    }
    
    function sortCustomers(sortBy) {
        // This would typically make an AJAX call to sort customers
        console.log('Sorting customers by:', sortBy);
        // For now, we'll just show an alert
        if (sortBy) {
            alert('Sorting customers by: ' + sortBy);
        }
    }
    
    function exportCustomers() {
        // This would typically generate and download a customer list
        alert('Exporting customer list...');
        // In a real implementation, this would redirect to an export endpoint
        // window.location.href = 'exportCustomers?format=csv';
    }
    
    function viewCustomer(customerId) {
        // This would typically redirect to customer details
        alert('Viewing details for customer: ' + customerId);
        // window.location.href = 'customerDetails?id=' + customerId;
    }
    
    function emailCustomer(email) {
        // This would typically open email composer
        alert('Composing email to: ' + email);
        // window.location.href = 'mailto:' + email;
    }
    
    // Add hover effects to table rows
    document.querySelectorAll('.customer-table tr').forEach(row => {
        if (!row.querySelector('td').colSpan) { // Skip empty state row
            row.addEventListener('mouseenter', function() {
                this.style.cursor = 'pointer';
            });
            
            row.addEventListener('click', function() {
                const customerId = this.querySelector('.customer-id').textContent.replace('#', '').trim();
                viewCustomer(customerId);
            });
        }
    });
</script>
</body>
</html>