package com.r3sys.dao;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.orm.hibernate5.HibernateTemplate;
import org.springframework.stereotype.Component;
import org.springframework.transaction.annotation.Transactional;

import com.r3sys.model.Booking;

@Component
public class BookingDao {

    @Autowired
    private HibernateTemplate hibernateTemplate;

    @Transactional
    public int insert(Booking booking) {
        Integer i = (Integer) this.hibernateTemplate.save(booking);
        return i;
    }

    public Booking getBooking(int id) {
        return this.hibernateTemplate.get(Booking.class, id);
    }

    public List<Booking> getAllBookings() {
        return this.hibernateTemplate.loadAll(Booking.class);
    }

    @Transactional
    public void deleteBooking(int id) {
        Booking booking = this.hibernateTemplate.get(Booking.class, id);
        if (booking != null) {
            this.hibernateTemplate.delete(booking);
        }
    }

    @Transactional
    public void updateBooking(Booking booking) {
        this.hibernateTemplate.update(booking);
    }

    public List<Booking> getBookingsByCustomerId(int customerId) {
        return (List<Booking>) this.hibernateTemplate.findByNamedParam(
            "from Booking where customerId = :cid", "cid", customerId);
    }
}
