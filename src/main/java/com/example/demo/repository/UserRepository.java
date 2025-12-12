

package com.example.demo.repository;

import java.util.List;

import org.springframework.data.jpa.repository.JpaRepository;
import com.example.demo.entity.User;

public interface UserRepository extends JpaRepository<User, Long> {
    User findByEmail(String email);
    List<User> findByRole(String role); // use to list staff
    
       long countByRole(String role);

    long countByActive(boolean active);

    List<User> findByActive(boolean active);

    List<User> findByRoleAndActive(String role, boolean active);
}

