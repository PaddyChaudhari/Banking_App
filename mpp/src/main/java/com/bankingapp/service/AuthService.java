package com.bankingapp.service;

import com.aurionpro.dao.UserDao;
import com.bankingapp.model.User;
import com.bankingapp.util.PasswordUtil;

public class AuthService {

    private final UserDao userDao;

    public AuthService(UserDao userDao) {
        this.userDao = userDao;
    }

    // ✅ Existing password-based login
    public User loginUser(String email, String plainTextPassword, String role) {
        User user = userDao.findUserByEmail(email);

        if (user == null || !"ACTIVE".equals(user.getStatus())) {
            return null; // User not found or inactive
        }

        String hashedPassword = PasswordUtil.hashPassword(plainTextPassword);

        System.out.println("Email Attempt: " + email);
        System.out.println("Plain Password from Form: " + plainTextPassword);
        System.out.println("Hashed Password from Form: " + hashedPassword);
        System.out.println("Hashed Password from DB:   " + user.getPassword());

        boolean passwordsMatch = user.getPassword().equals(hashedPassword);
        System.out.println("Do Passwords Match?: " + passwordsMatch);
        System.out.println("--------------------------------------------");

        if (passwordsMatch && user.getRole().equals(role)) {
            return user; // Authentication successful
        }

        return null; // Password or role mismatch
    }

    // ✅ NEW: MPIN-based login
    public User loginWithMpin(String email, String mpin, String role) {
        User user = null;
        try {
            user = userDao.findByEmailAndMpin(email, mpin);
        } catch (Exception e) {
            e.printStackTrace();
        }

        if (user == null || !"ACTIVE".equals(user.getStatus())) {
            return null; // User not found or inactive
        }

        // Check if role matches
        if (user.getRole().equals(role)) {
            return user; // Authentication successful
        }

        return null; // Role mismatch
    }
}
