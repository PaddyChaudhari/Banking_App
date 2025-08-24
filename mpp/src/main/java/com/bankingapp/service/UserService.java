package com.bankingapp.service;
import java.text.SimpleDateFormat;
import java.util.Date;

import java.sql.SQLException;

import com.aurionpro.dao.AccountDao;
import com.aurionpro.dao.UserDao;
import com.bankingapp.model.User;
import com.bankingapp.util.PasswordUtil;
import java.util.List;
import com.bankingapp.dto.CustomerAccountDetails;

public class UserService {

    private final UserDao userDao;


    public UserService(UserDao userDao) {
        this.userDao = userDao;
	
    }

  
    public void createCustomer(String firstName, String lastName, String email, String plainTextPassword,
            String phoneNumber, String address, String dobString) throws Exception {

		if (userDao.findUserByEmail(email) != null) {
			throw new Exception("A user with the email " + email + " already exists.");
		}

		String hashedPassword = PasswordUtil.hashPassword(plainTextPassword);


		Date dateOfBirth = null;
		if (dobString != null && !dobString.isEmpty()) {
			dateOfBirth = new SimpleDateFormat("yyyy-MM-dd").parse(dobString);
		}

			User newUser = new User();
			newUser.setFirstName(firstName);
			newUser.setLastName(lastName);
			newUser.setEmail(email);
			newUser.setPassword(hashedPassword);
			newUser.setRole("CUSTOMER");
			newUser.setStatus("ACTIVE");
			newUser.setPhoneNumber(phoneNumber);
			newUser.setAddress(address);
			newUser.setDateOfBirth(dateOfBirth);

		try {
			userDao.createUser(newUser);
		} 
		catch (SQLException e) {
			throw new Exception("Error creating the user in the database.", e);
		}
	}
    
    
    
    public List<CustomerAccountDetails> getAllCustomerDetails() {

        return userDao.getAllCustomersWithAccountDetails();
    }
    
    
    
    // serive t update customer
    
	public User updateCustomerProfile(int userId, String firstName, String lastName, String newPassword,
			String phoneNumber, String address, String dobString) throws Exception {
		User user = userDao.findUserById(userId);
		if (user == null) {
			throw new Exception("User not found.");
		}

         // Set basic details
		user.setFirstName(firstName);
		user.setLastName(lastName);
		user.setPhoneNumber(phoneNumber);
		user.setAddress(address);

        // Parse and set date of birth
		if (dobString != null && !dobString.isEmpty()) {
			user.setDateOfBirth(new SimpleDateFormat("yyyy-MM-dd").parse(dobString));
		} else {
			user.setDateOfBirth(null);
		}

			// Hash and set the password only if a new one was provided
		if (newPassword != null && !newPassword.trim().isEmpty()) {
			user.setPassword(PasswordUtil.hashPassword(newPassword));
		} else {
			user.setPassword(null);
		}

		userDao.updateUser(user);


		return userDao.findUserById(userId);
	}
    
    
    
    //
    public void updateUserStatus(int userId, String newStatus) throws SQLException {
        
        userDao.updateUserStatus(userId, newStatus);
    }
    
    
//    public void adminUpdateCustomerDetails(int userId, String firstName, String lastName) throws Exception {
//        User user = userDao.findUserById(userId);
//        if (user == null) {
//            throw new Exception("User not found.");
//        }
//        
//        // Set only the details the admin is changing
//        user.setFirstName(firstName);
//        user.setLastName(lastName);
//        user.setPassword(null); // Explicitly set password to null so the DAO doesn't update it
//
//        // Get the other details to pass to the updateUser DAO method
//        user.setPhoneNumber(user.getPhoneNumber());
//        user.setAddress(user.getAddress());
//        user.setDateOfBirth(user.getDateOfBirth());
//        
//        userDao.updateUser(user);
//    }
    
    
    
	public void adminUpdateCustomerDetails(int userId, String firstName, String lastName, String phoneNumber,
			String address, String dobString) throws Exception {
		User user = userDao.findUserById(userId);
		if (user == null) {
			throw new Exception("User not found.");
		}

// Set the details the admin is changing
		user.setFirstName(firstName);
		user.setLastName(lastName);
		user.setPhoneNumber(phoneNumber);
		user.setAddress(address);

// Parse and set date of birth
		if (dobString != null && !dobString.isEmpty()) {
			user.setDateOfBirth(new SimpleDateFormat("yyyy-MM-dd").parse(dobString));
		} else {
			user.setDateOfBirth(null);
		}

// Ensure password is not changed by this admin action
		user.setPassword(null);

		userDao.updateUser(user);
	}
    
    
    
    
}
