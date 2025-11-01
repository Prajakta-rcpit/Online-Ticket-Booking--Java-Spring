package com.r3sys.model;

import javax.persistence.Entity;
import javax.persistence.GeneratedValue;
import javax.persistence.GenerationType;
import javax.persistence.Id;
import javax.persistence.Table;

import org.springframework.stereotype.Component;

@Entity
@Component
@Table(name = "payments")
public class Payment {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private int id;

    private int bookingId;     
    private double amount;     
    private String mode;       
    private String status;     
    private String date;       

    public Payment() {
        super();
    }

    public Payment(int id, int bookingId, double amount, String mode, String status, String date) {
        super();
        this.id = id;
        this.bookingId = bookingId;
        this.amount = amount;
        this.mode = mode;
        this.status = status;
        this.date = date;
    }

    // ✅ Getters and Setters
    public int getId() {
        return id;
    }

    public void setId(int id) {
        this.id = id;
    }

    public int getBookingId() {
        return bookingId;
    }

    public void setBookingId(int bookingId) {
        this.bookingId = bookingId;
    }

    public double getAmount() {
        return amount;
    }

    public void setAmount(double amount) {
        this.amount = amount;
    }

    public String getMode() {
        return mode;
    }

    public void setMode(String mode) {
        this.mode = mode;
    }

    public String getStatus() {
        return status;
    }

    public void setStatus(String status) {
        this.status = status;
    }

    public String getDate() {
        return date;
    }

    public void setDate(String date) {
        this.date = date;
    }

    @Override
    public String toString() {
        return "Payment [id=" + id + ", bookingId=" + bookingId + ", amount=" + amount +
               ", mode=" + mode + ", status=" + status + ", date=" + date + "]";
    }
}
