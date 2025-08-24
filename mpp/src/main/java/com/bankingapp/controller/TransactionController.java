package com.bankingapp.controller;

import java.io.IOException;
import javax.sql.DataSource;

import com.aurionpro.dao.AccountDao;
import com.aurionpro.dao.TransactionDao;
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

@WebServlet("/customer/transaction")
public class TransactionController extends HttpServlet {
    private static final long serialVersionUID = 1L;

    @Resource(name = "jdbc/bank-source")
    private DataSource dataSource;

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {

        HttpSession session = request.getSession();
        
        try {
            User loggedInUser = (User) session.getAttribute("user");
            if (loggedInUser == null) {
                throw new Exception("You must be logged in to perform a transaction.");
            }

            String type = request.getParameter("type");
            String amountStr = request.getParameter("amount");
            
            if (amountStr == null || amountStr.trim().isEmpty()) {
                throw new Exception("Amount cannot be empty.");
            }
            
            double amount = Double.parseDouble(amountStr);

            AccountDao accountDao = new AccountDao(dataSource);
            TransactionDao transactionDao = new TransactionDao(dataSource);
            TransactionService transactionService = new TransactionService(accountDao, transactionDao, dataSource);

            Account customerAccount = accountDao.findAccountByUserId(loggedInUser.getUserId());
            if (customerAccount == null) {
                throw new Exception("Could not find a bank account for the logged-in user.");
            }

            if ("CREDIT".equals(type)) {
                transactionService.performCredit(customerAccount, amount);
                request.setAttribute("successMessage", "Successfully credited your account.");
            } else if ("TRANSFER".equals(type)) {
                String receiverAccountNumber = request.getParameter("receiverAccountNumber");
                transactionService.performTransfer(customerAccount, receiverAccountNumber, amount);
                request.setAttribute("successMessage", "Transfer completed successfully.");
            } else {
                throw new Exception("Invalid transaction type selected.");
            }
            
       

        } catch (NumberFormatException e) {
            request.setAttribute("errorMessage", "Invalid amount. Please enter a valid number.");
            
        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("errorMessage", e.getMessage());
        }


        RequestDispatcher dispatcher = request.getRequestDispatcher("/WEB-INF/views/new_transaction.jsp");
        dispatcher.forward(request, response);
    }
    
    
    
    
    
    
    
    
    
    
    
    
}