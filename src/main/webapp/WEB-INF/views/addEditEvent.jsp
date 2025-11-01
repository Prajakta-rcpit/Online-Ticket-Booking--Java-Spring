<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ page import="com.r3sys.model.Event"%>
<%
	Event event = (Event) request.getAttribute("event");
	boolean isEdit = (event != null);
%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title><%=isEdit ? "Edit Event" : "Add Event"%></title>
<link rel="stylesheet"
	href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
<style>
/* same styling as yours */
* {
	margin: 0;
	padding: 0;
	box-sizing: border-box;
	font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
}

body {
	background: linear-gradient(135deg, #f5f7fa 0%, #e4e8f0 100%);
	min-height: 100vh;
	display: flex;
	justify-content: center;
	align-items: center;
	padding: 20px;
}

.form-container {
	width: 100%;
	max-width: 700px;
	background: white;
	border-radius: 20px;
	box-shadow: 0 15px 35px rgba(0, 0, 0, 0.1);
	padding: 40px;
}

.form-header {
	text-align: center;
	margin-bottom: 40px;
	padding-bottom: 25px;
	border-bottom: 2px solid #eaeaea;
	position: relative;
}

.form-header::after {
	content: '';
	position: absolute;
	bottom: -2px;
	left: 50%;
	transform: translateX(-50%);
	width: 100px;
	height: 4px;
	background: linear-gradient(90deg, #1a2a6c, #2a3a7c);
	border-radius: 2px;
}

.form-header h2 {
	color: #1a2a6c;
	font-size: 2.2rem;
	font-weight: 800;
	display: flex;
	align-items: center;
	justify-content: center;
	gap: 10px;
}

label {
	display: block;
	margin-bottom: 10px;
	font-weight: 600;
	color: #333;
}

input, select {
	width: 100%;
	padding: 14px;
	border: 2px solid #e1e5ee;
	border-radius: 10px;
	background-color: #f8f9fa;
}

input:focus, select:focus {
	outline: none;
	border-color: #1a2a6c;
	background-color: white;
	box-shadow: 0 0 0 3px rgba(26, 42, 108, 0.1);
}

button {
	padding: 16px 40px;
	background: linear-gradient(135deg, #1a2a6c, #2a3a7c);
	color: white;
	border: none;
	border-radius: 10px;
	font-weight: 600;
	cursor: pointer;
}

button:hover {
	background: linear-gradient(135deg, #2a3a7c, #3a4a8c);
}

.back-btn {
	display: inline-block;
	margin-top: 15px;
	padding: 12px 25px;
	border: 1px solid #ccc;
	border-radius: 8px;
	text-decoration: none;
	color: #1a2a6c;
	background: #f8f9fa;
}

.back-btn:hover {
	background: #1a2a6c;
	color: white;
}

.form-grid {
	display: grid;
	grid-template-columns: 1fr 1fr;
	gap: 20px;
}

.form-group.full-width {
	grid-column: 1/-1;
}
</style>
</head>
<body>
	<div class="form-container">
		<div class="form-header">
			<h2>
				<i class="fas <%=isEdit ? "fa-edit" : "fa-plus-circle"%>"></i>
				<%=isEdit ? "Edit Event" : "Add New Event"%>
			</h2>
			<p>
				<%=isEdit ? "Update your event details below. Make sure all information is accurate and up to date."
					: "Fill in the details to create a new event. All fields marked with * are required."%>
			</p>
			<div class="header-badge">
				<i class="fas fa-star"></i> Event Management System
			</div>
		</div>

		<form action="<%=isEdit ? "updateEvent" : "insertEvent"%>"
			method="post">
			<%
				if (isEdit) {
			%>
			<input type="hidden" name="id" value="<%=event.getId()%>">
			<%
				}
			%>

			<div class="form-grid">
				<div class="form-group full-width">
					<label><i class="fas fa-heading"></i> Event Name *</label> <input
						type="text" name="eventName"
						value="<%=isEdit ? event.getEventName() : ""%>"
						placeholder="Enter event name" required>
				</div>

				<div class="form-group">
					<label><i class="fas fa-layer-group"></i> Category *</label> <select
						name="category" required>
						<option value="">Select Category</option>
						<option value="Movie"
							<%=isEdit && "Movie".equals(event.getCategory()) ? "selected" : ""%>>Movie</option>
						<option value="Concert"
							<%=isEdit && "Concert".equals(event.getCategory()) ? "selected" : ""%>>Concert</option>
						<option value="Workshop"
							<%=isEdit && "Workshop".equals(event.getCategory()) ? "selected" : ""%>>Workshop</option>
							<option value="Travel"
							<%=isEdit && "Travel".equals(event.getCategory()) ? "selected" : ""%>>Travel</option>
					</select>
				</div>

				<div class="form-group">
					<label><i class="fas fa-toggle-on"></i> Status *</label> <select
						name="status" required>
						<option value="Active"
							<%=isEdit && "Active".equals(event.getStatus()) ? "selected" : ""%>>Active</option>
						<option value="Closed"
							<%=isEdit && "Closed".equals(event.getStatus()) ? "selected" : ""%>>Closed</option>
						<option value="Cancelled"
							<%=isEdit && "Cancelled".equals(event.getStatus()) ? "selected" : ""%>>Cancelled</option>
					</select>
				</div>

				<div class="form-group full-width">
					<label><i class="fas fa-map-marker-alt"></i> Location *</label> <input
						type="text" name="location"
						value="<%=isEdit ? event.getLocation() : ""%>"
						placeholder="Enter venue or location" required>
				</div>

				<div class="form-group">
					<label><i class="fas fa-calendar-day"></i> Date *</label> <input
						type="date" name="date"
						value="<%=isEdit ? event.getDate() : ""%>" required>
				</div>

				<div class="form-group">
					<label><i class="fas fa-clock"></i> Time *</label> <input
						type="time" name="time"
						value="<%=isEdit ? event.getTime() : ""%>" required>
				</div>

				<div class="form-group">
					<label><i class="fas fa-dollar-sign"></i> Price *</label> <input
						type="number" step="0.01" name="price"
						value="<%=isEdit ? event.getPrice() : ""%>"
						placeholder="Enter ticket price" required>
				</div>

				<div class="form-group">
					<label><i class="fas fa-chair"></i> Total Seats *</label> <input
						type="number" name="totalSeats"
						value="<%=isEdit ? event.getTotalSeats() : ""%>"
						placeholder="Enter total seats" required>
				</div>
			</div>

			<div class="btn-container" style="text-align: center;">
				<button type="submit">
					<i class="fas <%=isEdit ? "fa-save" : "fa-plus"%>"></i>
					<%=isEdit ? "Update Event" : "Add Event"%>
				</button>
				<br> <a href="viewEvents" class="back-btn"><i
					class="fas fa-arrow-left"></i> Back to Events</a>
			</div>
		</form>
	</div>
</body>
</html>
