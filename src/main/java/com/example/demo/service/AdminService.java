package com.example.demo.service;

import java.util.List;
import com.example.demo.entity.User;

import com.example.demo.entity.Ticket;

public interface AdminService {
    List<User> listAllStaff();
    User getStaffById(Long id);
    User saveStaff(User staff);
    void deleteStaff(Long id);
    void activateStaff(Long id, boolean active);
    List<User> getAllStaff();
    

    List<Ticket> listAllTickets();
    List<Ticket> filterTicketsByStatus(String status);
    Ticket assignTicketToStaff(Long ticketId, String staffEmail);
    
    long getTotalUsers();

    long getTotalStaff();

    long getActiveCount();

    long getInactiveCount();

    List<User> filterUsers(String role, String status);
}

