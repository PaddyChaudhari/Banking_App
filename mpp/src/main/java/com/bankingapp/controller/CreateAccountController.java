package com.bankingapp.controller;

import jakarta.annotation.Resource;
import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;

import javax.sql.DataSource;

import com.aurionpro.dao.AccountDao;
import com.aurionpro.dao.UserDao;
import com.bankingapp.model.User;
import com.bankingapp.service.AccountService;


@WebServlet("/admin/create-account")
public class CreateAccountController extends HttpServlet {
    private static final long serialVersionUID = 1L;

    @Resource(name = "jdbc/bank-source")
    private DataSource dataSource;

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {

        String customerIdStr = request.getParameter("customerId");
        int customerId = Integer.parseInt(customerIdStr);


        AccountDao accountDao = new AccountDao(dataSource);
        AccountService accountService = new AccountService(accountDao);

        try {
     
            accountService.createAccountForUser(customerId);

 
            HttpSession session = request.getSession();
            session.setAttribute("successMessage", "Bank account created successfully for customer ID: " + customerId);
            response.sendRedirect(request.getContextPath() + "/admin/view/dashboard");

        } 
        catch (Exception e) {
           
            e.printStackTrace();

        
            request.setAttribute("errorMessage", "Error creating account: " + e.getMessage());

    
            UserDao userDao = new UserDao(dataSource);
            User customer = userDao.findUserById(customerId);
            request.setAttribute("customer", customer);

     
            RequestDispatcher dispatcher = request.getRequestDispatcher("/WEB-INF/views/add-account.jsp");
            dispatcher.forward(request, response);
            
        }
    }
}