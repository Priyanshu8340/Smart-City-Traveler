<%@ page contentType="text/html;charset=UTF-8" %>
<html>
<head><link rel="stylesheet" href="style.css"><title>Sign Up</title></head>
<body>
<div class="navbar"><div class="logo">Smart<span> City </span> Traveler</div><div class="nav-links"><a href="index.jsp">Home</a><a href="login.jsp">Login</a></div></div>
<div class="hero-small"><h2>Sign Up</h2><p>Create your account to book your trip</p></div>
<div class="card">
<p class="msg"><%= request.getParameter("msg")!=null?request.getParameter("msg"):"" %></p>
<form action="RegisterServlet" method="post">
Name <input type="text" name="Name" required>
Email <input type="email" name="Email" required>
Password <input type="password" name="Password" required>
Phone <input type="text" name="Phone" required>
<input type="submit" class="btn" value="Register">
</form>
<p style="text-align:center; margin-top:12px"><a class="link" href="login.jsp">Already have account? Login</a></p>
</div>
</body>
</html>