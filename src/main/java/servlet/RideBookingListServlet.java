package servlet;

import dao.BikeDAO;
import dao.RideBookingDAO;
import model.Bike;
import model.User;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.util.List;

@WebServlet("/rideBookings")
public class RideBookingListServlet extends HttpServlet {

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("currentUser") == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        User currentUser = (User) session.getAttribute("currentUser");
        if ("ADMIN".equalsIgnoreCase(currentUser.getRole())) {
            response.sendRedirect("users");
            return;
        }

        RideBookingDAO bookingDAO = new RideBookingDAO(getServletContext().getRealPath("/data"));
        BikeDAO bikeDAO = new BikeDAO(getServletContext().getRealPath("/data"));

        List<Bike> bikes = bikeDAO.getAllBikes();
        request.setAttribute("bikes", bikes);

        if ("OPERATOR".equalsIgnoreCase(currentUser.getRole())) {
            request.setAttribute("rideBookings", bookingDAO.getAllBookings());
        } else {
            request.setAttribute("rideBookings", bookingDAO.getBookingsByUsername(currentUser.getUsername()));
        }

        request.getRequestDispatcher("ride-bookings.jsp").forward(request, response);
    }
}
