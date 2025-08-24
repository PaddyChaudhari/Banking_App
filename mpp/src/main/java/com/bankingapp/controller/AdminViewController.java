package com.bankingapp.controller;

import java.io.IOException;

import jakarta.annotation.Resource;
import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.util.List;

import javax.sql.DataSource;

import com.aurionpro.dao.AccountDao;
import com.aurionpro.dao.TransactionDao;
import com.aurionpro.dao.UserDao;
import com.bankingapp.dto.PassbookEntry;
import com.bankingapp.model.Account;
import com.bankingapp.model.User;
import com.bankingapp.service.TransactionService;

@WebServlet("/admin/view/*")
public class AdminViewController extends HttpServlet {
    private static final long serialVersionUID = 1L;

    @Resource(name = "jdbc/bank-source")
    private DataSource dataSource;

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        

        // if the URL is "/admin/view/add-customer", pathInfo becomes "/add-customer".
        String pathInfo = request.getPathInfo();
        
        if ("/edit-customer".equals(pathInfo)) {
            int userId = Integer.parseInt(request.getParameter("userId"));
            UserDao userDao = new UserDao(dataSource);
            User customerToEdit = userDao.findUserById(userId);
            request.setAttribute("customerToEdit", customerToEdit);
        }
        
        
        if ("/customer-transactions".equals(pathInfo)) {
            int accountId = Integer.parseInt(request.getParameter("accountId"));

          
            AccountDao accountDao = new AccountDao(dataSource);
            TransactionDao transactionDao = new TransactionDao(dataSource);
            UserDao userDao = new UserDao(dataSource); 
            TransactionService transactionService = new TransactionService(accountDao, transactionDao, dataSource);
            
         
            Account account = accountDao.findAccountById(accountId);
            User customer = userDao.findUserById(account.getUserId());
            List<PassbookEntry> entries = transactionService.getPassbookEntries(accountId);
            
        
            request.setAttribute("passbookEntries", entries);
            request.setAttribute("customer", customer); 
            request.setAttribute("customerAccount", account);
        }
        
        
        
       
        if (pathInfo == null || pathInfo.equals("/")) {
            pathInfo = "/dashboard";
        }
        

        //      example "/WEB-INF/views" + "/add-customer" + ".jsp"
        String jspPage = "/WEB-INF/views" + pathInfo + ".jsp";
        
        try {
            RequestDispatcher dispatcher = request.getRequestDispatcher(jspPage);
            dispatcher.forward(request, response);
        } catch (Exception e) {
          
            e.printStackTrace();
            response.sendError(HttpServletResponse.SC_NOT_FOUND, "The requested page could not be found.");
        }
    }
}