package com.r3sys.dao;


import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.orm.hibernate5.HibernateTemplate;
import org.springframework.stereotype.Component;
import org.springframework.transaction.annotation.Transactional;

import com.r3sys.model.User;

@Component
public class UserDao {

    @Autowired
    private HibernateTemplate hibernateTemplate;

    @Transactional
    public int insert(User user) {
        Integer i = (Integer) this.hibernateTemplate.save(user);
        return i;
    }

    public User getUser(String contact) {
        String hql = "FROM User WHERE uContact = :contact";
        List<User> users = (List<User>) this.hibernateTemplate.findByNamedParam(hql, "contact", contact);
        return (users != null && !users.isEmpty()) ? users.get(0) : null;
    }

    public List<User> getAllUsers() {
        return this.hibernateTemplate.loadAll(User.class);
    }

    @Transactional
    public void deleteUser(int id) {
        User user = this.hibernateTemplate.get(User.class, id);
        if (user != null) {
            this.hibernateTemplate.delete(user);
        }
    }

    @Transactional
    public void updateUser(User user) {
        this.hibernateTemplate.update(user);
    }

    public User getUserByEmail(String email) {
        List<User> users = (List<User>) this.hibernateTemplate.findByNamedParam(
                "FROM User WHERE uEmail = :email", "email", email);
        return (users != null && !users.isEmpty()) ? users.get(0) : null;
    }
}