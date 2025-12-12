package com.example.demo.controller;

import com.example.demo.entity.User;
import com.example.demo.service.UserService;

import jakarta.servlet.http.HttpSession;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;


@Controller
public class AuthController {

    @Autowired
    private UserService userService;

    // show login (already was in LoginController; you can replace or merge)
    @GetMapping("/")
    public String showLoginPage() {
        return "customer/login";
    }

    @PostMapping("/login")
    public String doLogin(@RequestParam String email,
                          @RequestParam String password,
                          HttpSession session,
                          Model model) {

        User user = userService.login(email, password);

        if (user == null) {
            model.addAttribute("error", "Invalid Email or Password");
            return "customer/login";
        }
        
        session.setAttribute("email", user.getEmail());


        if ("ADMIN".equalsIgnoreCase(user.getRole()))
            return "redirect:/admin/dashboard";

        if ("STAFF".equalsIgnoreCase(user.getRole()))
            return "redirect:/staff/dashboard";

        return "redirect:/customer/home";
    }

    // ===== Registration endpoints =====
    @GetMapping("/register")
    public String showRegisterForm(Model model) {
        model.addAttribute("user", new User());
        return "customer/register";
    }

    @PostMapping("/register")
    public String doRegister(@ModelAttribute("user") User user, Model model) {
        // default role = CUSTOMER
        user.setRole("CUSTOMER");

        // check email exists
        if (userService.existsByEmail(user.getEmail())) {
            model.addAttribute("error", "Email already registered");
            return "customer/register";
        }

        userService.register(user);
        model.addAttribute("success", "Registration successful. Please login.");
        return "customer/login";
    }
}
