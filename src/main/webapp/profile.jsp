<% String name = (String) session.getAttribute("userName"); String email = (String) session.getAttribute("userEmail"); if(name==null){ response.sendRedirect("login.jsp"); return; } %>
<html>
<head><link rel="stylesheet" href="style.css"><title>Profile</title></head>
<body>
<div class="navbar"><div class="logo">Smart<span> City </span> Traveler</div><div class="nav-links"><a href="dashboard.jsp">Dashboard</a></div></div>
<div class="hero-small"><h2>Update Profile and Password</h2><p>Change your name, phone and password</p></div>
<div class="card">
<p class="msg"><%= request.getParameter("msg")!=null?request.getParameter("msg"):"" %></p>
<form action="UpdateProfileServlet" method="post">
Name <input type="text" name="Name" value="<%= name %>">
Email <input type="email" value="<%= email %>" disabled>
Phone <input type="text" name="Phone" required>
New Password <input type="password" name="Password" required>
<input type="submit" class="btn" value="Update Profile">
</form>
<p style="text-align:center; margin-top:12px"><a class="link" href="dashboard.jsp">Back to Dashboard</a></p>
</div>
</body>
</html>