package com.r3sys.dao;


import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.orm.hibernate5.HibernateTemplate;
import org.springframework.stereotype.Component;
import org.springframework.transaction.annotation.Transactional;

import com.r3sys.model.Ticket;

@Component
public class TicketDao {

    @Autowired
    private HibernateTemplate hibernateTemplate;

    @Transactional
    public int insert(Ticket ticket) {
        Integer i = (Integer) this.hibernateTemplate.save(ticket);
        return i;
    }

    public Ticket getTicket(int id) {
        return this.hibernateTemplate.get(Ticket.class, id);
    }

    public List<Ticket> getAllTickets() {
        return this.hibernateTemplate.loadAll(Ticket.class);
    }

    @Transactional
    public void deleteTicket(int id) {
        Ticket ticket = this.hibernateTemplate.get(Ticket.class, id);
        this.hibernateTemplate.delete(ticket);
    }

    @Transactional
    public void updateTicket(Ticket ticket) {
        this.hibernateTemplate.update(ticket);
    }

    public Ticket getTicketByBookingId(int bookingId) {
        List<Ticket> list = (List<Ticket>) this.hibernateTemplate.findByNamedParam(
            "from Ticket where bookingId = :bid", "bid", bookingId);
        return (list != null && !list.isEmpty()) ? list.get(0) : null;
    }
}
