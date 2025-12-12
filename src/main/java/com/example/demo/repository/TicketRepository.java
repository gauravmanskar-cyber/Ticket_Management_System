package com.example.demo.repository;

import java.time.LocalDateTime;
import java.util.List;
import org.springframework.data.jpa.repository.JpaRepository;
import com.example.demo.entity.Ticket;

public interface TicketRepository extends JpaRepository<Ticket, Long> {
    List<Ticket> findByCustomerEmail(String email);
    int countByStatus(String status);
    int countByCreatedAtBetween(LocalDateTime start, LocalDateTime end);
    
    List<Ticket> findByAssignedStaffEmail(String staffEmail);

    // filter by status
    List<Ticket> findByStatus(String status);



}

