package com.example.demo.controller;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;
import com.example.demo.entity.User;
import com.example.demo.entity.Ticket;
import com.example.demo.entity.TicketRemark;
import com.example.demo.service.AdminService;
import com.example.demo.service.TicketRemarkService;
import com.example.demo.service.TicketService;
import com.example.demo.service.UserService;

import jakarta.servlet.http.HttpSession;

@Controller
@RequestMapping("/admin")
public class AdminController {

    @Autowired
    private AdminService adminService;
    
    @Autowired
    private UserService userService;


    @Autowired
    private TicketService ticketService;

    @Autowired
    private TicketRemarkService remarkService;

    // Dashboard
    @GetMapping("/dashboard")
    public String dashboard(Model model) {
        model.addAttribute("total", ticketService.getAllTickets().size());
        model.addAttribute("open", ticketService.countByStatus("OPEN"));
        model.addAttribute("progress", ticketService.countByStatus("IN_PROGRESS"));
        model.addAttribute("closed", ticketService.countByStatus("CLOSED"));
        return "admin/admin-dashboard";
    }

    // List staff
    @GetMapping("/staff")
    public String staffList(Model model) {
        List<User> staff = adminService.listAllStaff();
        model.addAttribute("staff", staff);
        return "admin/staff-list";
    }

    // Add staff form
    @GetMapping("/staff/add")
    public String addStaffForm(Model model) {
        model.addAttribute("staff", new User());
        return "admin/staff-form";
    }

    @PostMapping("/staff/add")
    public String saveStaff(@ModelAttribute("staff") User staff) {
        staff.setRole("STAFF");
        staff.setActive(true);
        adminService.saveStaff(staff);
        return "redirect:/admin/staff";
    }

    // Edit staff
    @GetMapping("/staff/edit/{id}")
    public String editStaff(@PathVariable Long id, Model model) {
        User u = adminService.getStaffById(id);
        model.addAttribute("staff", u);
        return "admin/staff-form";
    }

    // Activate/Deactivate
    @GetMapping("/staff/toggle/{id}")
    public String toggleStaff(@PathVariable Long id) {
        User u = adminService.getStaffById(id);
        if (u != null) {
            adminService.activateStaff(id, !u.isActive());
        }
        return "redirect:/admin/staff";
    }

    // Delete staff
    @GetMapping("/staff/delete/{id}")
    public String deleteStaff(@PathVariable Long id) {
        adminService.deleteStaff(id);
        return "redirect:/admin/staff";
    }

    // View all tickets
    @GetMapping("/tickets")
    public String allTickets(@RequestParam(required=false) String status, Model model) {
        List<Ticket> tickets;
        if (status == null || status.isBlank()) {
            tickets = adminService.listAllTickets();
        } else {
            tickets = adminService.filterTicketsByStatus(status);
        }
        model.addAttribute("tickets", tickets);
        return "admin/ticket-list";
    }

    // Ticket details & assign
    @GetMapping("/ticket/{id}")
    public String ticketDetails(@PathVariable Long id, Model model) {
        Ticket t = ticketService.findById(id);
        model.addAttribute("ticket", t);
        // send staff list for assignment dropdown
        model.addAttribute("staffList", adminService.listAllStaff());
        // remarks
        model.addAttribute("remarks", remarkService.getRemarksForTicket(id));
        return "admin/ticket-details";
    }

    @PostMapping("/ticket/assign")
    public String assignTicket(@RequestParam Long id, @RequestParam String staffEmail) {
        adminService.assignTicketToStaff(id, staffEmail);
        return "redirect:/admin/ticket/" + id;
    }

    // Add remark
    @PostMapping("/ticket/remark")
    public String addRemark(@RequestParam Long ticketId,
                            @RequestParam String authorEmail,
                            @RequestParam String remark) {
        TicketRemark r = new TicketRemark();
        r.setTicketId(ticketId);
        r.setAuthorEmail(authorEmail);
        r.setRemark(remark);
        remarkService.addRemark(r);
        return "redirect:/admin/ticket/" + ticketId;
    }

    
    
    @GetMapping("/reports")
    public String viewReports(
            @RequestParam(required = false) String role,
            @RequestParam(required = false) String status,
            Model model) {

        // Summary data
        model.addAttribute("totalUsers", adminService.getTotalUsers());
        model.addAttribute("totalStaff", adminService.getTotalStaff());
        model.addAttribute("activeCount", adminService.getActiveCount());
        model.addAttribute("inactiveCount", adminService.getInactiveCount());

        // User list (with filters)
        List<User> list = adminService.filterUsers(role, status);
        model.addAttribute("usersList", list);

        return "admin/reports";
    }
    
    @GetMapping("/logout")
    public String logout(HttpSession session) {
        session.invalidate();   // session destroy
        return "redirect:/admin/login";  // login page pe bhej do
    }


//    @GetMapping("/dashboard")
//    public String adminDashboard(HttpSession session) {
//
//        if (session.getAttribute("email") == null) {
//            return "redirect:/";
//        }
//
//        return "admin/dashboard";
//    }


}
