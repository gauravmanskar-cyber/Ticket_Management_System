package com.example.demo.service;

import java.util.List;
import com.example.demo.entity.TicketRemark;

public interface TicketRemarkService {
    List<TicketRemark> getRemarksForTicket(Long ticketId);
    TicketRemark addRemark(TicketRemark remark);
}
