<%@ page contentType="text/html;charset=UTF-8" %>
<html>
<head><link rel="stylesheet" href="style.css"><title>Smart City Traveler</title></head>
<body>
<div class="navbar"><div class="logo">Smart<span> City </span> Traveler</div><div class="nav-links"><a href="index.jsp">Home</a><a href="login.jsp">Login</a><a href="register.jsp">Sign Up</a></div></div>
<div class="hero">
<h1>Delhi to Bangalore, Shimla, Manali</h1>
<p>Book Bus, Train, Metro & Cab - Easy & Fast</p>
<form action="SearchServlet" method="post" class="search-box">
<div style="flex:1"><label>FROM</label><select name="From"><option value="Delhi">Delhi</option></select></div>
<div style="flex:1"><label>TO</label><select name="To" required><option value="Bangalore">Bangalore</option><option value="Noida">Noida</option><option value="Gurugram">Gurugram</option><option value="Shimla">Shimla</option><option value="Manali">Manali</option></select></div>
<div style="flex:1"><label>TYPE</label><select name="Type"><option value="All">All</option><option value="Bus">Bus</option><option value="Train">Train</option><option value="Metro">Metro</option><option value="Cab">Cab</option></select></div>
<div style="flex:1"><label>DATE</label><input type="date" name="Date" required></div>
<input type="submit" class="btn" value="Search">
</form>
</div>
<h2 class="section-title">Popular Destinations from Delhi</h2>
<p class="section-sub">Choose your next trip</p>
<div class="dest-grid">
<div class="dest-card"><img src="https://images.unsplash.com/photo-1480714378408-67cf0d13bc1b?q=80&w=800&auto=format&fit=crop"><div class="dest-info"><h4>Bangalore</h4><p>Bus • Train • Cab</p><p class="price">From Rs. 900</p></div></div>
<div class="dest-card"><img src="https://images.unsplash.com/photo-1626621341517-bbf3d9990a23?q=80&w=800&auto=format&fit=crop"><div class="dest-info"><h4>Shimla</h4><p>Bus • Cab</p><p class="price">From Rs. 700</p></div></div>
<div class="dest-card"><img src="https://images.unsplash.com/photo-1573398643956-2b9e6ade3456?q=80&w=800&auto=format&fit=crop"><div class="dest-info"><h4>Manali</h4><p>Bus • Cab</p><p class="price">From Rs. 1100</p></div></div>
<div class="dest-card"><img src="https://images.unsplash.com/photo-1587474260584-136574528ed5?q=80&w=800&auto=format&fit=crop"><div class="dest-info"><h4>Noida / Gurugram</h4><p>Metro • Bus • Cab</p><p class="price">From Rs. 50</p></div></div>
</div>
<p class="footer">Smart City Traveler - Delhi to Bangalore, Noida, Gurugram, Shimla, Manali</p>
</body>
</html>