package com.r3sys.model;


import javax.persistence.Entity;
import javax.persistence.GeneratedValue;
import javax.persistence.GenerationType;
import javax.persistence.Id;
import javax.persistence.Table;

import org.springframework.stereotype.Component;

@Entity
@Component
@Table(name = "tickets")
public class Ticket {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private int id;

    private int bookingId;          // Foreign Key → Bookings table
    private String qrCodePath;      // Path to QR code image
    private boolean isDownloaded;   // true / false

    // ✅ Default Constructor
    public Ticket() {
        super();
    }

    // ✅ Parameterized Constructor
    public Ticket(int id, int bookingId, String qrCodePath, boolean isDownloaded) {
        super();
        this.id = id;
        this.bookingId = bookingId;
        this.qrCodePath = qrCodePath;
        this.isDownloaded = isDownloaded;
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

    public String getQrCodePath() {
        return qrCodePath;
    }

    public void setQrCodePath(String qrCodePath) {
        this.qrCodePath = qrCodePath;
    }

    public boolean isDownloaded() {
        return isDownloaded;
    }

    public void setDownloaded(boolean isDownloaded) {
        this.isDownloaded = isDownloaded;
    }

    // ✅ toString()
    @Override
    public String toString() {
        return "Ticket [id=" + id + ", bookingId=" + bookingId + ", qrCodePath=" + qrCodePath +
               ", isDownloaded=" + isDownloaded + "]";
    }
}
