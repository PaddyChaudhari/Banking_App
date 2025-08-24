package com.bankingapp.controller;

import java.io.IOException;

import javax.sql.DataSource;

import com.aurionpro.dao.AccountDao;
import com.bankingapp.model.Account;
import com.bankingapp.model.User;

import jakarta.annotation.Resource;
import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/customer/dashboard")
public class CustomerDashboardController extends HttpServlet {
    private static final long serialVersionUID = 1L;


    @Resource(name = "jdbc/bank-source")
    private DataSource dataSource;
  

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
  
        HttpSession session = request.getSession();
        User loggedInUser = (User) session.getAttribute("user");

        if (loggedInUser != null) {
      
            AccountDao accountDao = new AccountDao(dataSource);
            
  
            Account customerAccount = accountDao.findAccountByUserId(loggedInUser.getUserId());
            

            request.setAttribute("account", customerAccount);
        }


        RequestDispatcher dispatcher = request.getRequestDispatcher("/WEB-INF/views/customer_dashboard.jsp");
        dispatcher.forward(request, response);
    }
}