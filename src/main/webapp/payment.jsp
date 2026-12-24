<html>
<head><link rel="stylesheet" href="style.css"><title>Payment</title></head>
<body>
<div class="navbar"><div class="logo">Smart<span> City </span> Traveler</div><div class="nav-links"><a href="dashboard.jsp">Dashboard</a></div></div>
<div class="hero-small"><h2>Payment Window</h2><p>Complete your payment securely</p></div>
<div class="card">
<p class="msg"><%= request.getParameter("msg")!=null?request.getParameter("msg"):"" %></p>
<h3 style="text-align:center">Total: Rs. <%= session.getAttribute("totalPrice") %></h3><br>
<form action="PaymentServlet" method="post">
Payment Method <select name="method"><option value="UPI">UPI</option><option value="Card">Card</option><option value="Cash">Cash</option></select>
<input type="submit" class="btn btn-yellow" value="Pay Now">
</form>
</div>
</body>
</html>