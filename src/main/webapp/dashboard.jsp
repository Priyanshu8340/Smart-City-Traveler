<% String name = (String) session.getAttribute("userName"); if(name==null){ response.sendRedirect("login.jsp"); return; } %>
<html>
<head><link rel="stylesheet" href="style.css"><title>Dashboard</title></head>
<body>
<div class="navbar"><div class="logo">Smart<span> City </span> Traveler</div><div class="nav-links"><a href="dashboard.jsp">Dashboard</a><a href="LogoutServlet">Logout</a></div></div>
<div class="hero-small"><h2>Welcome, <%= name %></h2><p>Where do you want to go today?</p></div>
<div class="card card-big">
<a href="search.jsp"><button class="btn">Search Travel</button></a><br><br>
<a href="profile.jsp"><button class="btn">Update Profile and Password</button></a><br><br>
<a href="LogoutServlet"><button class="btn">Logout</button></a>
</div>
</body>
</html>