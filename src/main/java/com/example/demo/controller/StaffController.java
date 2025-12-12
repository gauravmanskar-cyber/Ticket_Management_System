package com.example.demo.controller;


import com.example.demo.entity.Ticket;
import com.example.demo.repository.TicketRepository;
import com.example.demo.service.TicketService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

@Controller
@RequestMapping("/staff")
public class StaffController {

    @Autowired
    private TicketService ticketService;
    
    @Autowired
    private TicketRepository ticketRepo;

    // All Tickets List
    @GetMapping("/tickets")
    public String allTickets(Model model) {
        model.addAttribute("tickets", ticketService.getAllTickets());
        return "staff/tickets";   // JSP file
    }

    // Update Ticket Status
    @PostMapping("/update-status")
    public String updateStatus(@RequestParam long id, @RequestParam String status) {
        ticketService.updateStatus(id, status);
        return "redirect:/staff/tickets";
    }
    
    @GetMapping("/ticket/{id}")
    public String ticketDetails(@PathVariable long id, Model model) {
        Ticket t = ticketService.findById(id);
        model.addAttribute("ticket", t);
        return "staff/ticket-view";
    }

    @GetMapping("/dashboard")
    public String dashboard(Model model) {

        model.addAttribute("total", ticketRepo.count());
        model.addAttribute("pending", ticketService.countByStatus("Pending"));
        model.addAttribute("progress", ticketService.countByStatus("In Progress"));
        model.addAttribute("resolved", ticketService.countByStatus("Resolved"));
        model.addAttribute("today", ticketService.countTodayTickets());

        return "staff/dashboard";
    }

    
    
}

