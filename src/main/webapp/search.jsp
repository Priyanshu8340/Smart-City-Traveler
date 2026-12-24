<%@ page contentType="text/html;charset=UTF-8" %>
<html>
<head><link rel="stylesheet" href="style.css"><title>Search</title></head>
<body>
<div class="navbar"><div class="logo">Smart<span> City </span> Traveler</div><div class="nav-links"><a href="dashboard.jsp">Dashboard</a></div></div>
<div class="hero-small"><h2>Search Travel</h2><p>Delhi to Bangalore, Noida, Gurugram, Shimla, Manali</p></div>
<div class="card card-big">
<form action="SearchServlet" method="post">
From <select name="From"><option value="Delhi">Delhi</option></select>
To <select name="To" required><option value="Bangalore">Bangalore</option><option value="Noida">Noida</option><option value="Gurugram">Gurugram</option><option value="Shimla">Shimla</option><option value="Manali">Manali</option></select>
Type <select name="Type"><option value="All">All</option><option value="Bus">Bus</option><option value="Train">Train</option><option value="Metro">Metro</option><option value="Cab">Cab</option></select>
Date <input type="date" name="Date" required>
<input type="submit" class="btn btn-yellow" value="Search">
</form>
</div>
</body>
</html>