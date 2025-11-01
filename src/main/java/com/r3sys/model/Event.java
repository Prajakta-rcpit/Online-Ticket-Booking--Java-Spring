package com.r3sys.model;

import javax.persistence.Entity;
import javax.persistence.GeneratedValue;
import javax.persistence.GenerationType;
import javax.persistence.Id;
import javax.persistence.Table;

import org.springframework.stereotype.Component;

@Entity
@Component
@Table(name = "events")
public class Event {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private int id;

    private String eventName;
    private String category;      // e.g. Music, Sports, Drama, Comedy
    private String location;      
    private String date;          // Event date
    private String time;          // Event time
    private double price;         // Ticket price per seat
    private int totalSeats;       // Total available seats
    private int bookedSeats;      // Seats already booked
    private String status;        // active / closed / cancelled

    // ✅ Default Constructor
    public Event() {
        super();
    }

    // ✅ Parameterized Constructor
    public Event(int id, String eventName, String category, String location, String date,
                 String time, double price, int totalSeats, int bookedSeats, String status) {
        super();
        this.id = id;
        this.eventName = eventName;
        this.category = category;
        this.location = location;
        this.date = date;
        this.time = time;
        this.price = price;
        this.totalSeats = totalSeats;
        this.bookedSeats = bookedSeats;
        this.status = status;
    }

    public int getId() {
        return id;
    }

    public void setId(int id) {
        this.id = id;
    }

    public String getEventName() {
        return eventName;
    }

    public void setEventName(String eventName) {
        this.eventName = eventName;
    }

    public String getCategory() {
        return category;
    }

    public void setCategory(String category) {
        this.category = category;
    }

    public String getLocation() {
        return location;
    }

    public void setLocation(String location) {
        this.location = location;
    }

    public String getDate() {
        return date;
    }

    public void setDate(String date) {
        this.date = date;
    }

    public String getTime() {
        return time;
    }

    public void setTime(String time) {
        this.time = time;
    }

    public double getPrice() {
        return price;
    }

    public void setPrice(double price) {
        this.price = price;
    }

    public int getTotalSeats() {
        return totalSeats;
    }

    public void setTotalSeats(int totalSeats) {
        this.totalSeats = totalSeats;
    }

    public int getBookedSeats() {
        return bookedSeats;
    }

    public void setBookedSeats(int bookedSeats) {
        this.bookedSeats = bookedSeats;
    }

    public String getStatus() {
        return status;
    }

    public void setStatus(String status) {
        this.status = status;
    }
    
    @Override
    public String toString() {
        return "Event [id=" + id + ", eventName=" + eventName + ", category=" + category +
               ", location=" + location + ", date=" + date + ", time=" + time +
               ", price=" + price + ", totalSeats=" + totalSeats +
               ", bookedSeats=" + bookedSeats + ", status=" + status + "]";
    }
}
