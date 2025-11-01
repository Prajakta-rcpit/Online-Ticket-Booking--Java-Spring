package com.r3sys.controller;

import java.util.List;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpSession;

import java.text.SimpleDateFormat;
import org.springframework.context.ApplicationContext;
import org.springframework.context.support.ClassPathXmlApplicationContext;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestMethod;
import org.springframework.web.bind.annotation.RequestParam;

import com.r3sys.dao.UserDao;
import com.r3sys.dao.EventDao;
import com.r3sys.dao.BookingDao;
import com.r3sys.dao.PaymentDao;
import com.r3sys.model.User;
import com.r3sys.model.Event;
import com.r3sys.model.Booking;

@Controller
public class UserController {
	ApplicationContext context = new ClassPathXmlApplicationContext("config.xml");
	
	User user=context.getBean(User.class);
	 UserDao userDao = context.getBean("userDao", UserDao.class);
	 EventDao eventDao = context.getBean("eventDao", EventDao.class);
	    BookingDao bookingDao = context.getBean("bookingDao", BookingDao.class);
	    PaymentDao paymentDao = context.getBean("paymentDao", PaymentDao.class);
	 
	@RequestMapping("/userLogin")
	public String openUserLogin() {
	    return "userLogin";  
	}
 
 @RequestMapping("/userDashboard")
	public String openUserDashboard() {
	    return "userDashboard";  
	}
 
 @RequestMapping(path = "/SubmitUserLogin", method = RequestMethod.POST)
 public String submitLogin(HttpServletRequest request, Model m) {
     String email = request.getParameter("uEmail");
     String password = request.getParameter("uPassword");

     User existingUser = userDao.getUserByEmail(email);

     if (existingUser == null) {
         m.addAttribute("error", "No account found with this email. Please register first.");
         return "redirect:/userRegister";
     }

     if (existingUser.getuPassword().equals(password)) {
         // ✅ Save user in session (not model)
         HttpSession session = request.getSession();
         session.setAttribute("user", existingUser);

         System.out.println("User logged in: " + existingUser.getuName());
         System.out.println("Session ID: " + session.getId());

         return "redirect:/userDashboard";  
     } else {
         m.addAttribute("error", "Invalid password.");
         return "userLogin";
     }
 }


 
 @RequestMapping("/userRegister")
 public String openRegister(){
	 return "userRegister";
 }
 
 @RequestMapping(path = "/SubmitUserRegister", method = RequestMethod.POST)
 public String uRegister(HttpServletRequest request, Model m) {
	 String contact = request.getParameter("uContact");

     User existingUser = userDao.getUser(contact);

     if (existingUser != null) {
         m.addAttribute("error", "User with this contact already exists.");
         return "userRegister";
     }

     user.setuContact(contact);
     user.setuName(request.getParameter("uName"));
     user.setuEmail(request.getParameter("uEmail"));
     user.setuPassword(request.getParameter("uPassword"));

     int i = userDao.insert(user);

     if (i > 0) {
         return "userLogin";
     } else {
         m.addAttribute("error", "Registration failed.");
         return "userRegister";
     }
 }
 
 @RequestMapping("/userChangePassword")
 public String openChangePassword() {
     return "userChangePassword";  
 }
 
 @RequestMapping(path = "/SubmitChangePass", method = RequestMethod.POST)
	public String changePassword(HttpServletRequest request, Model m) {
	    String contact = request.getParameter("uContact");
	    String oldPassword = request.getParameter("oldPassword");
	    String newPassword = request.getParameter("newPassword");

	    User existingUser = userDao.getUser(contact);

	    if (existingUser != null) {
	        if (existingUser.getuPassword().equals(oldPassword)) {
	        	existingUser.setuPassword(newPassword);
	            userDao.updateUser(existingUser); 

	            m.addAttribute("message", "Password changed successfully.");
	        } else {
	            m.addAttribute("error", "Old password is incorrect.");
	        }
	    } else {
	        m.addAttribute("error", "user not found.");
	    }

	    return "redirect:/userLogin";
	}
 @RequestMapping("/browseEvents")
 public String browseEvents(Model m) {
     List<Event> allEvents = eventDao.getAllEvents();
     m.addAttribute("eventList", allEvents);
     return "browseEvents";
 }
 
 @RequestMapping("/eventDetails")
 public String eventDetails(HttpServletRequest request, Model m) {
     int eventId = Integer.parseInt(request.getParameter("id"));
     Event event = eventDao.getEvent(eventId); 
     m.addAttribute("event", event);
     return "eventDetails";
 }
 @RequestMapping("/bookTickets")
 public String openBookTickets(HttpServletRequest request, Model m) {
     int eventId = Integer.parseInt(request.getParameter("eventId"));
     Event event = eventDao.getEvent(eventId);
     m.addAttribute("event", event);
     return "bookTickets";
 }
 
 @RequestMapping("/bookingHistory")
 public String bookingHistory(HttpServletRequest request, Model m) {
     HttpSession session = request.getSession();
     User user = (User) session.getAttribute("user");

     if (user == null) {
         m.addAttribute("error", "Please log in to view your bookings.");
         return "userLogin";
     }

     List<Booking> userBookings = bookingDao.getBookingsByCustomerId(user.getId());
     m.addAttribute("bookingList", userBookings);

     return "bookingHistory";
 }

 
	 @RequestMapping(path = "/confirmBooking", method = RequestMethod.POST)
	 public String confirmBooking(HttpServletRequest request, Model m) {
	     int eventId = Integer.parseInt(request.getParameter("eventId"));
	     int seats = Integer.parseInt(request.getParameter("seatsBooked"));
	
	     Event event = eventDao.getEvent(eventId);
	     int availableSeats = event.getTotalSeats() - event.getBookedSeats();
	
	     if (availableSeats < seats) {
	         m.addAttribute("error", "Not enough seats available.");
	         m.addAttribute("event", event);
	         return "bookTickets";
	     }
	
	     double totalAmount = event.getPrice() * seats;
	
	     Booking booking = new Booking();
	     booking.setEventId(eventId);
	     booking.setSeatsBooked(seats);
	     booking.setTotalAmount(totalAmount);
	
	     HttpSession session = request.getSession();
	     User user = (User) session.getAttribute("user");
	
	     if (user == null) {
	         m.addAttribute("error", "Please log in before booking tickets.");
	         m.addAttribute("event", event);
	         System.out.println("Fuck");
	         return "bookTickets";
	     }
	
	     booking.setCustomerId(user.getId());
	
	     SimpleDateFormat sdf = new SimpleDateFormat("yyyy-MM-dd HH:mm:ss");
	     String now = sdf.format(new java.util.Date());
	     booking.setBookingDate(now);
	
	     int bookingId = bookingDao.insert(booking);
	
	     event.setBookedSeats(event.getBookedSeats() + seats);
	     eventDao.updateEvent(event);
	
	     Booking savedBooking = bookingDao.getBooking(bookingId);
	     booking.setStatus("pending");
	     bookingDao.updateBooking(booking);
	
	     m.addAttribute("booking", savedBooking);
	     m.addAttribute("event", event);
	     m.addAttribute("totalAmount", totalAmount);
	
	     return "makePayment";
	 }
	 
	 @RequestMapping(value = "/showPaymentPage", method = RequestMethod.GET)
	 public String showPaymentPage(@RequestParam("bookingId") int bookingId, Model model) {
	     Booking booking = bookingDao.getBooking(bookingId);
	     if (booking == null) {
	         model.addAttribute("error", "Booking not found!");
	         return "errorPage";
	     }
	     model.addAttribute("booking", booking);
	     return "paymentPage";
	 }

	 @RequestMapping(value = "/submitpayment", method = RequestMethod.POST)
	 public String submitPaymentSecond(HttpServletRequest request, Model model) {
	     try {
	         int bookingId = Integer.parseInt(request.getParameter("bookingId"));
	         String mode = request.getParameter("mode");

	         Booking booking = bookingDao.getBooking(bookingId);
	         if (booking != null) {
	             booking.setStatus("booked");
	             bookingDao.updateBooking(booking);
	             model.addAttribute("message", "Payment successful via " + mode + "!");
	         } else {
	             model.addAttribute("error", "Booking not found!");
	         }

	         return "redirect:/bookingHistory";

	     } catch (Exception e) {
	         e.printStackTrace();
	         model.addAttribute("error", "Invalid request parameters!");
	         return "errorPage"; // Optional error JSP
	     }
	 }



	 
 @RequestMapping(path = "/submitPayment", method = RequestMethod.POST)
 public String submitPayment(HttpServletRequest request, Model m) {
     int bookingId = Integer.parseInt(request.getParameter("bookingId"));
     String mode = request.getParameter("mode");
     double amount = Double.parseDouble(request.getParameter("amount"));

     paymentDao.processPayment(bookingId, mode, amount);

     Booking booking = bookingDao.getBooking(bookingId);
     booking.setStatus("booked");
     bookingDao.updateBooking(booking);

     m.addAttribute("message", "Payment successful!");
     return "redirect:/bookingHistory";
 }


 @RequestMapping(path = "/cancelBooking", method = RequestMethod.POST)
 public String cancelBooking(HttpServletRequest request, Model m) {
     int bookingId = Integer.parseInt(request.getParameter("id"));
     bookingDao.deleteBooking(bookingId);
     m.addAttribute("message", "Booking cancelled and removed successfully.");
     return "redirect:/bookingHistory";
 }

 @RequestMapping("/viewTicket")
 public String viewTicket(HttpServletRequest request, Model model) {
     try {
         int bookingId = Integer.parseInt(request.getParameter("id"));
         Booking booking = bookingDao.getBooking(bookingId);

         if (booking == null) {
             model.addAttribute("error", "Booking not found!");
             return "viewTicket";
         }

         Event event = eventDao.getEvent(booking.getEventId());
         if (event == null) {
             model.addAttribute("error", "Event details not found!");
             return "viewTicket";
         }

         model.addAttribute("booking", booking);
         model.addAttribute("event", event);
         return "viewTicket"; 

     } catch (Exception e) {
         e.printStackTrace();
         model.addAttribute("error", "Something went wrong while loading the ticket.");
         return "viewTicket";
     }
 }


 @RequestMapping("/feedbackForm")
 public String feedbackForm() {
     return "feedbackForm";
 }

 @RequestMapping("/feedback")
 public String openFeedback(HttpServletRequest request, Model m) {
     int eventId = Integer.parseInt(request.getParameter("eventId"));
     Event event = eventDao.getEvent(eventId);
     m.addAttribute("event", event);
     return "feedback";
 }

 @RequestMapping(path = "/submitFeedback", method = RequestMethod.POST)
 public String submitFeedback(HttpServletRequest request, Model m) {
     int eventId = Integer.parseInt(request.getParameter("eventId"));
     int rating = Integer.parseInt(request.getParameter("rating"));
     String comment = request.getParameter("comment");

     eventDao.saveFeedback(eventId, rating, comment);
     m.addAttribute("message", "Thank you for your feedback!");
     return "redirect:/browseEvents";
 }

}
