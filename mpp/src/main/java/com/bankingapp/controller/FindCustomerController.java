package com.bankingapp.controller;

import jakarta.annotation.Resource;
import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;

import javax.sql.DataSource;

import com.aurionpro.dao.UserDao;
import com.bankingapp.model.User;


@WebServlet("/admin/find-customer")
public class FindCustomerController extends HttpServlet {
    private static final long serialVersionUID = 1L;

    @Resource(name = "jdbc/bank-source")
    private DataSource dataSource;

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {

        String email = request.getParameter("email");
        UserDao userDao = new UserDao(dataSource);

        User customer = userDao.findUserByEmail(email);


        request.setAttribute("searchedEmail", email);

        if (customer != null && "CUSTOMER".equals(customer.getRole())) {
            // cust found
            request.setAttribute("customer", customer);
        } else {
            // No customer found or user is admin
            request.setAttribute("errorMessage", "No customer found with the specified email.");
        }

        RequestDispatcher dispatcher = request.getRequestDispatcher("/WEB-INF/views/add-account.jsp");
        dispatcher.forward(request, response);
    }
}