package com.traveler.servlet;
import java.io.IOException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import com.traveler.dao.UserDAO;
@WebServlet("/UpdateProfileServlet")
public class UpdateProfileServlet extends HttpServlet {
    protected void doPost(HttpServletRequest req, HttpServletResponse res) throws IOException {
        String name = req.getParameter("Name");
        String phone = req.getParameter("Phone");
        String password = req.getParameter("Password");
        String email = (String) req.getSession().getAttribute("userEmail");
        boolean ok = new UserDAO().updateProfile(name, phone, password, email);
        if (ok) {
            req.getSession().setAttribute("userName", name);
            res.sendRedirect("profile.jsp?msg=Profile Updated Successfully");
        } else res.sendRedirect("profile.jsp?msg=Update Failed");
    }
}s