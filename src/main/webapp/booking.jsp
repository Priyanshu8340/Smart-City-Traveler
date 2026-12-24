<%
  String id = request.getParameter("id");
  String from = request.getParameter("from");
  String to = request.getParameter("to");
  String type = request.getParameter("type");
  String time = request.getParameter("time");
  String price = request.getParameter("price");
%>
<html>
<head><link rel="stylesheet" href="style.css"><title>Booking</title></head>
<body>
<div class="navbar"><div class="logo">Smart<span> City </span> Traveler</div><div class="nav-links"><a href="dashboard.jsp">Dashboard</a></div></div>
<div class="hero-small"><h2>Booking</h2><p>Confirm your trip</p></div>
<div class="card" style="text-align:center">
<p><b>Route:</b> <%= from %> to <%= to %></p>
<p><b>Type:</b> <%= type %> | <b>Time:</b> <%= time %></p>
<p><b>Price per seat:</b> Rs. <%= price %></p>
<p><b>Date:</b> <%= session.getAttribute("travelDate") %></p><br>
<form action="BookServlet" method="post">
<input type="hidden" name="travelId" value="<%= id %>">
<input type="hidden" name="price" value="<%= price %>">
Seats <input type="number" name="seats" value="1" min="1" required>
<input type="submit" class="btn" value="Confirm Booking">
</form>
</div>
</body>
</html>