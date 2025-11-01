package com.r3sys.model;

import javax.persistence.Entity;
import javax.persistence.GeneratedValue;
import javax.persistence.GenerationType;
import javax.persistence.Id;
import javax.persistence.Table;

import org.springframework.stereotype.Component;

@Entity
@Component
@Table(name = "users")
public class User {

	 @Id
	    @GeneratedValue(strategy = GenerationType.IDENTITY)
	    private int id;  // Auto-incremented primary key

	    private String uName;
	    private String uEmail;
	    private String uPassword;
	    private String uContact;   // Stored as String (e.g. +91, 0987654321)
	    private String status;

	    // Default constructor (required by Hibernate)
	    public User() {
	        super();
	    }

	    // Parameterized constructor
	    public User(String uName, String uEmail, String uPassword, String uContact, String status) {
	        super();
	        this.uName = uName;
	        this.uEmail = uEmail;
	        this.uPassword = uPassword;
	        this.uContact = uContact;
	        this.status = status;
	    }

	    // Getters and Setters
	    public int getId() {
	        return id;
	    }

	    public void setId(int id) {
	        this.id = id;
	    }

	    public String getuName() {
	        return uName;
	    }

	    public void setuName(String uName) {
	        this.uName = uName;
	    }

	    public String getuEmail() {
	        return uEmail;
	    }

	    public void setuEmail(String uEmail) {
	        this.uEmail = uEmail;
	    }

	    public String getuPassword() {
	        return uPassword;
	    }

	    public void setuPassword(String uPassword) {
	        this.uPassword = uPassword;
	    }

	    public String getuContact() {
	        return uContact;
	    }

	    public void setuContact(String uContact) {
	        this.uContact = uContact;
	    }

	    public String getStatus() {
	        return status;
	    }

	    public void setStatus(String status) {
	        this.status = status;
	    }

	    @Override
	    public String toString() {
	        return "User [id=" + id + ", uName=" + uName + ", uEmail=" + uEmail +
	               ", uPassword=" + uPassword + ", uContact=" + uContact +
	               ", status=" + status + "]";
	    }
	}