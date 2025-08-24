package com.bankingapp.controller;

import java.io.IOException;
import java.util.List;

import javax.sql.DataSource;

import com.aurionpro.dao.AccountDao;
import com.aurionpro.dao.TransactionDao;
import com.bankingapp.dto.PassbookEntry;
import com.bankingapp.model.Account;
import com.bankingapp.model.User;
import com.bankingapp.service.TransactionService;

import jakarta.annotation.Resource;
import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

//  url starting with "/customer/view/"
@WebServlet("/customer/view/*")
public class CustomerViewController extends HttpServlet {
    private static final long serialVersionUID = 1L;
    @Resource(name = "jdbc/bank-source")
    private DataSource dataSource;

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        // gets the part of the URL after "/customer/view"
        // for "/customer/view/new-transaction", it gets "/new-transaction"
        String pathInfo = request.getPathInfo();
        
        
     // Logic to handle the passbook request
        if ("/passbook".equals(pathInfo)) {
            HttpSession session = request.getSession();
            User loggedInUser = (User) session.getAttribute("user");

            // Initialize DAOs and Service
            AccountDao accountDao = new AccountDao(dataSource);
            TransactionDao transactionDao = new TransactionDao(dataSource);
            TransactionService transactionService = new TransactionService(accountDao, transactionDao, dataSource);

            // Find the customer's account
            Account customerAccount = accountDao.findAccountByUserId(loggedInUser.getUserId());
            
            if (customerAccount != null) {
                // If account exists, fetch the transaction history
                List<PassbookEntry> passbookEntries = transactionService.getPassbookEntries(customerAccount.getAccountId());
                
                // Set the data as attributes to pass to the JSP
                request.setAttribute("passbookEntries", passbookEntries);
                request.setAttribute("customerAccount", customerAccount);
            }
        }
        
    
        
        if (pathInfo == null || pathInfo.equals("/")) {
            // Default to the dashboard if no specific page is requested
            pathInfo = "/customer_dashboard";
        }
        
        // Construct the full path to the JSP file
        String jspPage = "/WEB-INF/views" + pathInfo + ".jsp";
        
        try {
            RequestDispatcher dispatcher = request.getRequestDispatcher(jspPage);
            dispatcher.forward(request, response);
        } catch (Exception e) {
            e.printStackTrace();
            response.sendError(HttpServletResponse.SC_NOT_FOUND);
        }
    }
}