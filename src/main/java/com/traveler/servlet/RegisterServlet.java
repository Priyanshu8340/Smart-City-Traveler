package com.traveler.servlet;
import java.io.IOException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import com.traveler.dao.UserDAO;
@WebServlet("/RegisterServlet")
public class RegisterServlet extends HttpServlet {
    protected void doPost(HttpServletRequest req, HttpServletResponse res) throws IOException {
        String name = req.getParameter("Name");
        String email = req.getParameter("Email");
        String password = req.getParameter("Password");
        String phone = req.getParameter("Phone");
        boolean ok = new UserDAO().register(name, email, password, phone);
        if (ok) res.sendRedirect("login.jsp?msg=Registered Successfully, Please Login");
        else res.sendRedirect("register.jsp?msg=Registration Failed");
    }
}