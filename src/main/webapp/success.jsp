<html>
<head><link rel="stylesheet" href="style.css"><title>Success</title></head>
<body>
<div class="navbar"><div class="logo">Smart<span> City </span> Traveler</div><div class="nav-links"><a href="dashboard.jsp">Dashboard</a></div></div>
<div class="hero-small"><h2>Booking Confirmed</h2><p>Have a happy journey!</p></div>
<div class="card" style="text-align:center">
<p class="success">Payment Successful!</p>
<p>Booking ID: <%= session.getAttribute("bookingId") %></p>
<p>Total Paid: Rs. <%= session.getAttribute("totalPrice") %></p><br>
<a href="dashboard.jsp"><button class="btn">Back to Dashboard</button></a>
</div>
</body>
</html>