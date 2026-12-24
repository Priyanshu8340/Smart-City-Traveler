package com.traveler.servlet;
import java.io.IOException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import com.traveler.dao.UserDAO;
@WebServlet("/LoginServlet")
public class LoginServlet extends HttpServlet {
    protected void doPost(HttpServletRequest req, HttpServletResponse res) throws IOException {
        String email = req.getParameter("Email");
        String password = req.getParameter("Password");
        String name = new UserDAO().login(email, password);
        if (name != null) {
            req.getSession().setAttribute("userName", name);
            req.getSession().setAttribute("userEmail", email);
            res.sendRedirect("dashboard.jsp");
        } else {
            res.sendRedirect("login.jsp?msg=Invalid Email or Password");
        }
    }
}