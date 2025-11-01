package com.r3sys.controller;

import java.util.List;

import javax.servlet.http.HttpServletRequest;

import org.springframework.context.ApplicationContext;
import org.springframework.context.support.ClassPathXmlApplicationContext;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestMethod;

import com.r3sys.dao.EventDao;
import com.r3sys.dao.BookingDao;
import com.r3sys.dao.UserDao;
import com.r3sys.model.Event;
import com.r3sys.model.Booking;
import com.r3sys.model.User;

@Controller
public class MainController {
	
	ApplicationContext context = new ClassPathXmlApplicationContext("config.xml");
	EventDao eventDao = context.getBean("eventDao", EventDao.class);
	BookingDao bookingDao = context.getBean("bookingDao", BookingDao.class);
	UserDao userDao = context.getBean("userDao", UserDao.class);
	
	@RequestMapping(value = {"", "/"})
	public String login() {
	    return "index";
	}
	
	@RequestMapping("/index")
	public String openDashboard() {
	    return "index"; 
	}
	 
	@RequestMapping("/adminLogin")
	public String openAdminLogin() {
	    return "adminLogin";  
	}
	 
	@RequestMapping("/adminDashboard")
	public String openAdminDash() {
	    return "adminDashboard";  
	}
	
	@RequestMapping(path = "/SubmitLogin", method= RequestMethod.POST)
	public String submitLogin(HttpServletRequest request) {
		String email = request.getParameter("email");
		String password = request.getParameter("pass");

	    if (email.equals("admin@gmail.com") && password.equals("admin")) {
	        return "redirect:/adminDashboard";  
	    } else {
	        return "index";
	    }
	}

	@RequestMapping("/viewEvents")
	public String viewEvents(Model m) {
	    List<Event> events = eventDao.getAllEvents();
	    m.addAttribute("eventList", events);
	    return "viewEvents";
	}

	@RequestMapping(value = "/addEvent", method = RequestMethod.GET)
	public String addEvent() {
	    return "addEditEvent";
	}

	@RequestMapping(path = "/insertEvent", method = RequestMethod.POST)
	public String insertEvent(HttpServletRequest request) {
	    Event event = new Event();
	    event.setEventName(request.getParameter("eventName"));
	    event.setCategory(request.getParameter("category"));
	    event.setLocation(request.getParameter("location"));
	    event.setDate(request.getParameter("date"));
	    event.setTime(request.getParameter("time"));
	    event.setPrice(Double.parseDouble(request.getParameter("price")));
	    event.setTotalSeats(Integer.parseInt(request.getParameter("totalSeats")));
	    event.setBookedSeats(0);
	    event.setStatus(request.getParameter("status"));

	    eventDao.insert(event);
	    return "redirect:/viewEvents";
	}

	@RequestMapping("/editEvent")
	public String editEvent(HttpServletRequest request, Model m) {
	    int id = Integer.parseInt(request.getParameter("id"));
	    Event event = eventDao.getEvent(id);
	    m.addAttribute("event", event);
	    return "addEditEvent";
	}

	@RequestMapping(path = "/updateEvent", method = RequestMethod.POST)
	public String updateEvent(HttpServletRequest request) {
	    int id = Integer.parseInt(request.getParameter("id"));
	    Event event = eventDao.getEvent(id);
	    event.setEventName(request.getParameter("eventName"));
	    event.setCategory(request.getParameter("category"));
	    event.setLocation(request.getParameter("location"));
	    event.setDate(request.getParameter("date"));
	    event.setTime(request.getParameter("time"));
	    event.setPrice(Double.parseDouble(request.getParameter("price")));
	    event.setTotalSeats(Integer.parseInt(request.getParameter("totalSeats")));
	    event.setStatus(request.getParameter("status"));

	    eventDao.updateEvent(event);
	    return "redirect:/viewEvents";
	}

	@RequestMapping(path = "/deleteEvent", method = RequestMethod.POST)
	public String deleteEvent(HttpServletRequest request) {
	    int id = Integer.parseInt(request.getParameter("id"));
	    eventDao.deleteEvent(id);
	    return "redirect:/viewEvents";
	}

	@RequestMapping("/viewBookings")
	public String viewBookings(Model m) {
	    List<Booking> bookings = bookingDao.getAllBookings();
	    m.addAttribute("bookingList", bookings);
	    return "viewBookings";
	}

	@RequestMapping("/viewCustomers")
	public String viewCustomers(Model m) {
	    List<User> customers = userDao.getAllUsers(); 
	    m.addAttribute("customerList", customers);
	    return "viewCustomers";
	}

	@RequestMapping("/manageVenues")
	public String manageVenues(Model m) {
	    List<Event> events = eventDao.getAllEvents();
	    m.addAttribute("eventList", events);
	    return "manageVenues";
	}
}
