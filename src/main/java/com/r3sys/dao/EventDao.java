package com.r3sys.dao;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.orm.hibernate5.HibernateTemplate;
import org.springframework.stereotype.Component;
import org.springframework.transaction.annotation.Transactional;
import com.r3sys.model.Feedback;
import com.r3sys.model.Event;

@Component
public class EventDao {

    @Autowired
    private HibernateTemplate hibernateTemplate;

    @Transactional
    public int insert(Event event) {
        Integer i = (Integer) this.hibernateTemplate.save(event);
        return i;
    }

    public Event getEvent(int id) {
        return this.hibernateTemplate.get(Event.class, id);
    }

    public List<Event> getAllEvents() {
        return this.hibernateTemplate.loadAll(Event.class);
    }

    @Transactional
    public void deleteEvent(int id) {
        Event event = this.hibernateTemplate.get(Event.class, id);
        this.hibernateTemplate.delete(event);
    }

    @Transactional
    public void updateEvent(Event event) {
        this.hibernateTemplate.update(event);
    }
    @Transactional
    public void saveFeedback(int eventId, int rating, String comment) {
        Feedback feedback = new Feedback(eventId, rating, comment);
        this.hibernateTemplate.save(feedback);
    }

    public List<Event> getEventsByCategory(String category) {
        return (List<Event>) this.hibernateTemplate.findByNamedParam(
            "from Event where category = :cat", "cat", category);
    }
}
