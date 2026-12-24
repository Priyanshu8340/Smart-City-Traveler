package com.traveler.servlet;
import java.io.IOException; import java.util.List;
import javax.servlet.annotation.WebServlet; import javax.servlet.http.*;
import com.traveler.dao.TravelDAO;
@WebServlet("/SearchServlet")
public class SearchServlet extends HttpServlet {
    protected void doPost(HttpServletRequest req, HttpServletResponse res) throws IOException {
        String from = req.getParameter("From");
        String to = req.getParameter("To");
        String type = req.getParameter("Type");
        String date = req.getParameter("Date");
        List<String[]> list = new TravelDAO().search(from, to, type);
        req.getSession().setAttribute("searchList", list);
        req.getSession().setAttribute("travelDate", date);
        res.sendRedirect("results.jsp");
    }
}