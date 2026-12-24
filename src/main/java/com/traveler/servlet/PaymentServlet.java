package com.traveler.servlet;
import java.io.IOException;
import javax.servlet.annotation.WebServlet; import javax.servlet.http.*;
import com.traveler.dao.BookingDAO;
@WebServlet("/PaymentServlet")
public class PaymentServlet extends HttpServlet {
    protected void doPost(HttpServletRequest req, HttpServletResponse res) throws IOException {
        int bookingId = (int) req.getSession().getAttribute("bookingId");
        double total = (double) req.getSession().getAttribute("totalPrice");
        String method = req.getParameter("method");
        if (new BookingDAO().savePayment(bookingId, total, method)) res.sendRedirect("success.jsp");
        else res.sendRedirect("payment.jsp?msg=Payment Failed");
    }
}