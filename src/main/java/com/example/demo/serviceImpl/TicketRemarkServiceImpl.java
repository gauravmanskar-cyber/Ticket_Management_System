package com.example.demo.serviceImpl;

import java.util.List;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import com.example.demo.entity.TicketRemark;
import com.example.demo.repository.TicketRemarkRepository;
import com.example.demo.service.TicketRemarkService;

@Service
public class TicketRemarkServiceImpl implements TicketRemarkService {

    @Autowired
    private TicketRemarkRepository remarkRepo;

    @Override
    public List<TicketRemark> getRemarksForTicket(Long ticketId) {
        return remarkRepo.findByTicketIdOrderByCreatedAtAsc(ticketId);
    }

    @Override
    public TicketRemark addRemark(TicketRemark remark) {
        return remarkRepo.save(remark);
    }
}

