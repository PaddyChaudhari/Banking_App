package com.bankingapp.controller;

import java.io.IOException;
import javax.sql.DataSource;

import com.aurionpro.dao.UserDao;
import com.bankingapp.model.User;
import com.bankingapp.service.UserService;

import jakarta.annotation.Resource;
import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/customer/edit-profile")
public class EditProfileController extends HttpServlet {
    private static final long serialVersionUID = 1L;

    @Resource(name = "jdbc/bank-source")
    private DataSource dataSource;

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {

        HttpSession session = request.getSession();
        User currentUser = (User) session.getAttribute("user");

        // 1. Get all updated information from the form
        String firstName = request.getParameter("firstName");
        String lastName = request.getParameter("lastName");
        String newPassword = request.getParameter("newPassword");
        String phoneNumber = request.getParameter("phoneNumber");
        String address = request.getParameter("address");
        String dateOfBirth = request.getParameter("dateOfBirth");

        UserDao userDao = new UserDao(dataSource);
        UserService userService = new UserService(userDao); 

        try {
           
            User updatedUser = userService.updateCustomerProfile(currentUser.getUserId(), 
                firstName, lastName, newPassword, phoneNumber, address, dateOfBirth);
            
   
            session.setAttribute("user", updatedUser);
            
            request.setAttribute("successMessage", "Your profile has been updated successfully.");

        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("errorMessage", "Error updating profile: " + e.getMessage());
        }

        // 4. Forward back to the edit profile page
        RequestDispatcher dispatcher = request.getRequestDispatcher("/WEB-INF/views/edit_profile.jsp");
        dispatcher.forward(request, response);
    }
    
    
    
    
    
}