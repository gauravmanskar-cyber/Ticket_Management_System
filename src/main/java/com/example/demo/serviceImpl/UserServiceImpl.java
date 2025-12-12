package com.example.demo.serviceImpl;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.example.demo.entity.User;
import com.example.demo.repository.UserRepository;
import com.example.demo.service.UserService;

@Service
public class UserServiceImpl implements UserService {

    @Autowired
    private UserRepository userRepo;

    @Override
    public User login(String email, String password) {
        User user = userRepo.findByEmail(email);
        if (user != null && user.getPassword().equals(password)) {
            return user;
        }
        return null;
    }

    @Override
    public User register(User user) {
        // NOTE: For now passwords are plain text (simple). Later add hashing.
        return userRepo.save(user);
    }

    @Override
    public boolean existsByEmail(String email) {
        return userRepo.findByEmail(email) != null;
    }
    
//    @Override
//    public int countByRole(String role) {
//        return userRepo.countByRole(role);
//    }

}
