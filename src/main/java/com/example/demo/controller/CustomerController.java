package com.example.demo.controller;

import com.example.demo.entity.Ticket;
import com.example.demo.service.TicketService;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

import jakarta.servlet.http.HttpSession;

@Controller
@RequestMapping("/customer")
public class CustomerController {

    @Autowired
    private TicketService ticketService;

    // Home Page
    @GetMapping("/home")
    public String customerHome() {
        return "customer/home";
    }
    
    

    // Raise Ticket Page
    @GetMapping("/raise-ticket")
    public String raiseTicketForm() {
        return "customer/raise-ticket";
    }

    // Submit Ticket
    @PostMapping("/raise-ticket")
    public String submitTicket(@RequestParam String subject,
                               @RequestParam String description,
                               HttpSession session,
                               Model model) {

        String email = (String) session.getAttribute("email"); // store login email
        if (email == null) {
            return "redirect:/";
        }

        Ticket ticket = new Ticket();
        ticket.setSubject(subject);
        ticket.setDescription(description);
        ticket.setCustomerEmail(email);

        ticketService.createTicket(ticket);

        model.addAttribute("success", "Ticket raised successfully!");
        return "customer/raise-ticket";
    }
    @GetMapping("/my-tickets")
    public String myTickets(HttpSession session, Model model) {

        String email = (String) session.getAttribute("email");

        if (email == null) {
            return "redirect:/";
        }

        model.addAttribute("tickets", ticketService.getTicketsByCustomer(email));

        return "customer/my-tickets";
    }
    
    @GetMapping("/customer/profile")
    public String customerProfile() {
        return "customer/profile";
    }


    
}
