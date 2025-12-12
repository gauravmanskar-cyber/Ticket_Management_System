package com.example.demo.serviceImpl;

import java.util.List;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import com.example.demo.entity.User;
import com.example.demo.entity.Ticket;
import com.example.demo.repository.UserRepository;
import com.example.demo.repository.TicketRepository;
import com.example.demo.service.AdminService;

@Service
public class AdminServiceImpl implements AdminService {

    @Autowired
    private UserRepository userRepo;

    @Autowired
    private TicketRepository ticketRepo;

    // Staff operations
    @Override
    public List<User> listAllStaff() {
        return userRepo.findByRole("STAFF");
    }

    @Override
    public User getStaffById(Long id) {
        return userRepo.findById(id).orElse(null);
    }

    @Override
    public User saveStaff(User staff) {
        return userRepo.save(staff);
    }

    @Override
    public void deleteStaff(Long id) {
        userRepo.deleteById(id);
    }

    @Override
    public void activateStaff(Long id, boolean active) {
        User u = userRepo.findById(id).orElse(null);
        if (u != null) {
            // assume User has boolean "active" field — if not, add it
            u.setActive(active);
            userRepo.save(u);
        }
    }

    // Tickets
    @Override
    public List<Ticket> listAllTickets() {
        return ticketRepo.findAll();
    }

    @Override
    public List<Ticket> filterTicketsByStatus(String status) {
        return ticketRepo.findByStatus(status);
    }

    @Override
    public Ticket assignTicketToStaff(Long ticketId, String staffEmail) {
        Ticket t = ticketRepo.findById(ticketId).orElse(null);
        if (t != null) {
            t.setAssignedStaffEmail(staffEmail);
            return ticketRepo.save(t);
        }
        return null;
    }
    
    @Override
    public long getTotalUsers() {
        return userRepo.count();
    }

    @Override
    public long getTotalStaff() {
        return userRepo.countByRole("STAFF");
    }

    @Override
    public long getActiveCount() {
        return userRepo.countByActive(true);
    }

    @Override
    public long getInactiveCount() {
        return userRepo.countByActive(false);
    }

    @Override
    public List<User> filterUsers(String role, String status) {

        boolean activeStatus;

        if (status == null || status.isEmpty()) { // no status filter
            if (role == null || role.isEmpty()) {
                return userRepo.findAll();
            }
            return userRepo.findByRole(role);
        }

        activeStatus = status.equalsIgnoreCase("active");

        if (role == null || role.isEmpty()) {
            return userRepo.findByActive(activeStatus);
        }

        return userRepo.findByRoleAndActive(role, activeStatus);
    }

}
