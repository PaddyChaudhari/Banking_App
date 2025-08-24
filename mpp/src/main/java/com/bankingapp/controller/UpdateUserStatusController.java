package com.bankingapp.controller;

import java.io.IOException;
import javax.sql.DataSource;

import com.aurionpro.dao.AccountDao;
import com.aurionpro.dao.UserDao;
import com.bankingapp.service.UserService;

import jakarta.annotation.Resource;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/admin/update-status")
public class UpdateUserStatusController extends HttpServlet {
    private static final long serialVersionUID = 1L;

    @Resource(name = "jdbc/bank-source")
    private DataSource dataSource;

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        int userId = Integer.parseInt(request.getParameter("userId"));
        String newUserStatus = request.getParameter("newStatus");

        try {
          
            UserDao userDao = new UserDao(dataSource);
            UserService userService = new UserService(userDao); 
            userService.updateUserStatus(userId, newUserStatus);

          
         
            String newAccountStatus = "INACTIVE".equals(newUserStatus) ? "CLOSED" : "ACTIVE";
            
        
            AccountDao accountDao = new AccountDao(dataSource);
            accountDao.updateAccountStatusByUserId(userId, newAccountStatus);

        } catch (Exception e) {
            e.printStackTrace();
            
        }
        
    
        response.sendRedirect(request.getContextPath() + "/admin/view-customers");
    }
    
    
    
}