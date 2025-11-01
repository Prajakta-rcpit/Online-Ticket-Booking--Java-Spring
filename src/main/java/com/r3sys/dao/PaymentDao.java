package com.r3sys.dao;
import java.text.SimpleDateFormat;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.orm.hibernate5.HibernateTemplate;
import org.springframework.stereotype.Component;
import org.springframework.transaction.annotation.Transactional;

import com.r3sys.model.Payment;

@Component
public class PaymentDao {

    @Autowired
    private HibernateTemplate hibernateTemplate;

    @Transactional
    public int insert(Payment payment) {
        Integer i = (Integer) this.hibernateTemplate.save(payment);
        return i;
    }

    public Payment getPayment(int id) {
        return this.hibernateTemplate.get(Payment.class, id);
    }

    public List<Payment> getAllPayments() {
        return this.hibernateTemplate.loadAll(Payment.class);
    }

    @Transactional
    public void deletePayment(int id) {
        Payment payment = this.hibernateTemplate.get(Payment.class, id);
        this.hibernateTemplate.delete(payment);
    }

    @Transactional
    public void updatePayment(Payment payment) {
        this.hibernateTemplate.update(payment);
    }

    @Transactional
    public void processPayment(int bookingId, String mode, double amount) {
        Payment payment = new Payment();
        payment.setBookingId(bookingId);
        payment.setMode(mode);
        payment.setStatus("paid");
        payment.setAmount(amount);
        SimpleDateFormat sdf = new SimpleDateFormat("yyyy-MM-dd HH:mm:ss");
        String now = sdf.format(new java.util.Date());
        payment.setDate(now); 
        
        this.hibernateTemplate.save(payment);
    }

    public List<Payment> getPaymentsByBookingId(int bookingId) {
        return (List<Payment>) this.hibernateTemplate.findByNamedParam(
            "from Payment where bookingId = :bid", "bid", bookingId);
    }
}

