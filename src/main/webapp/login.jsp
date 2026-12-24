<%@ page contentType="text/html;charset=UTF-8" %>
<html>
<head><link rel="stylesheet" href="style.css"><title>Login</title></head>
<body>
<div class="navbar"><div class="logo">Smart<span> City </span> Traveler</div><div class="nav-links"><a href="index.jsp">Home</a><a href="register.jsp">Sign Up</a></div></div>
<div class="hero-small"><h2>Login</h2><p>Welcome back to Smart City Traveler</p></div>
<div class="card">
<p class="msg"><%= request.getParameter("msg")!=null?request.getParameter("msg"):"" %></p>
<form action="LoginServlet" method="post">
Email <input type="email" name="Email" required>
Password <input type="password" name="Password" required>
<input type="submit" class="btn" value="Login">
</form>
<p style="text-align:center; margin-top:12px"><a class="link" href="register.jsp">New User? Register</a></p>
</div>
</body>
</html>