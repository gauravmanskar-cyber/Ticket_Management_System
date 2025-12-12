package com.example.demo.serviceImpl;

import java.time.LocalDateTime;
import java.util.List;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.example.demo.entity.Ticket;
import com.example.demo.repository.TicketRepository;
import com.example.demo.service.TicketService;

@Service
public class TicketServiceImpl implements TicketService {

    @Autowired
    private TicketRepository ticketRepo;

    @Override
    public Ticket createTicket(Ticket ticket) {
        return ticketRepo.save(ticket);
    }

    @Override
    public List<Ticket> getTicketsByCustomer(String email) {
        return ticketRepo.findByCustomerEmail(email);
    }

    @Override
    public void updateStatus(long id, String status) {
        Ticket t = ticketRepo.findById(id).orElse(null);
        if (t != null) {
            t.setStatus(status);
            ticketRepo.save(t);
        }
    }
    
    @Override
    public List<Ticket> getAllTickets() {
        return ticketRepo.findAll();
    }

    @Override
    public Ticket findById(long id) {
        return ticketRepo.findById(id).orElse(null);
    }
    
    @Override
    public Ticket getTicketById(Long id) {
        return ticketRepo.findById(id).orElse(null);
    }
    
    @Override
    public int countByStatus(String status) {
        return ticketRepo.countByStatus(status);
    }


    @Override
    public int countTodayTickets() {
        LocalDateTime start = LocalDateTime.now().toLocalDate().atStartOfDay();
        LocalDateTime end = start.plusDays(1);

        return ticketRepo.countByCreatedAtBetween(start, end);
    }
    
   


}
