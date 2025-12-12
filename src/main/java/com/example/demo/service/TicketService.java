package com.example.demo.service;

import java.util.List;
import com.example.demo.entity.Ticket;

public interface TicketService {

    Ticket createTicket(Ticket ticket);

    List<Ticket> getTicketsByCustomer(String email);

    List<Ticket> getAllTickets();  // ADD THIS

    void updateStatus(long id, String status);  // long MUST match implementation
    
    Ticket findById(long id);
    Ticket getTicketById(Long id); 
    
    int countByStatus(String status);
    int countTodayTickets();
    
   

    

}
