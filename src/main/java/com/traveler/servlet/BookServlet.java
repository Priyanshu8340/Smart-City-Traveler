package com.traveler.servlet;
import java.io.IOException;
import javax.servlet.annotation.WebServlet; import javax.servlet.http.*;
import com.traveler.dao.BookingDAO;
@WebServlet("/BookServlet")
public class BookServlet extends HttpServlet {
    protected void doPost(HttpServletRequest req, HttpServletResponse res) throws IOException {
        String email = (String) req.getSession().getAttribute("userEmail");
        int travelId = Integer.parseInt(req.getParameter("travelId"));
        int seats = Integer.parseInt(req.getParameter("seats"));
        double price = Double.parseDouble(req.getParameter("price"));
        String date = (String) req.getSession().getAttribute("travelDate");
        double total = price * seats;
        int bookingId = new BookingDAO().createBooking(email, travelId, date, seats, total);
        if (bookingId != -1) {
            req.getSession().setAttribute("bookingId", bookingId);
            req.getSession().setAttribute("totalPrice", total);
            res.sendRedirect("payment.jsp");
        } else res.sendRedirect("results.jsp");
    }
}