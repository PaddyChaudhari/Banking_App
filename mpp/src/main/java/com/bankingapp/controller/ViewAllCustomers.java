package com.bankingapp.controller;

import java.io.IOException;
import java.util.List;

import javax.sql.DataSource;

import com.aurionpro.dao.UserDao;
import com.bankingapp.dto.CustomerAccountDetails;
import com.bankingapp.service.UserService;

import jakarta.annotation.Resource;
import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/admin/view-customers")
public class ViewAllCustomers extends HttpServlet {
    private static final long serialVersionUID = 1L;

    @Resource(name = "jdbc/bank-source")
    private DataSource dataSource;

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        

        UserDao userDao = new UserDao(dataSource);
        UserService userService = new UserService(userDao);
        

        List<CustomerAccountDetails> customerList = userService.getAllCustomerDetails();
        
  
        request.setAttribute("customerList", customerList);
        
     
        RequestDispatcher dispatcher = request.getRequestDispatcher("/WEB-INF/views/viewallcustomers.jsp");
        dispatcher.forward(request, response);
    }
}