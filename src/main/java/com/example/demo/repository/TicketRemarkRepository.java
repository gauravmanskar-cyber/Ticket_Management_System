package com.example.demo.repository;

import java.util.List;
import org.springframework.data.jpa.repository.JpaRepository;
import com.example.demo.entity.TicketRemark;

public interface TicketRemarkRepository extends JpaRepository<TicketRemark, Long> {
    List<TicketRemark> findByTicketIdOrderByCreatedAtAsc(Long ticketId);
}
