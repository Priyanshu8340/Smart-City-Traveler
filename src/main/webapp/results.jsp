<%@ page import="java.util.*" %>
<% List<String[]> list = (List<String[]>) session.getAttribute("searchList"); %>
<html>
<head><link rel="stylesheet" href="style.css"><title>Results</title></head>
<body>
<div class="navbar"><div class="logo">Smart<span> City </span> Traveler</div><div class="nav-links"><a href="dashboard.jsp">Dashboard</a></div></div>
<div class="hero-small"><h2>Available Options</h2><p>Select your best option</p></div>
<table><tr><th>From</th><th>To</th><th>Type</th><th>Time</th><th>Price</th><th>Seats</th><th>Select</th></tr>
<% if(list!=null) for(String[] r : list){ %>
<tr><td><%= r[1] %></td><td><%= r[2] %></td><td><%= r[3] %></td><td><%= r[4] %></td><td>Rs. <%= r[5] %></td><td><%= r[6] %></td>
<td><form action="booking.jsp" method="post"><input type="hidden" name="id" value="<%= r[0] %>"><input type="hidden" name="from" value="<%= r[1] %>"><input type="hidden" name="to" value="<%= r[2] %>"><input type="hidden" name="type" value="<%= r[3] %>"><input type="hidden" name="time" value="<%= r[4] %>"><input type="hidden" name="price" value="<%= r[5] %>"><input type="submit" value="Select" class="btn"></form></td></tr>
<% } %>
</table>
<p class="center"><a class="link" href="search.jsp">Search Again</a></p>
</body>
</html>