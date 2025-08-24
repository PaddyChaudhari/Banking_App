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
import com.bankingapp.service.UserService;


@WebServlet("/admin/add-customer")
public class CreateCustomerController extends HttpServlet {
    private static final long serialVersionUID = 1L;

    @Resource(name = "jdbc/bank-source")
    private DataSource dataSource;

//    @Override
//    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
//            throws ServletException, IOException {
//
//
//        String firstName = request.getParameter("firstName");
//        String lastName = request.getParameter("lastName");
//        String email = request.getParameter("email");
//        String password = request.getParameter("password");
//
//
//        UserDao userDao = new UserDao(dataSource);
//        UserService userService = new UserService(userDao);
//
//        try {
//
//            userService.createCustomer(firstName, lastName, email, password);
//            
//
//            HttpSession session = request.getSession();
//            session.setAttribute("successMessage", "Customer '" + firstName + " " + lastName + "' was created successfully!");
//            response.sendRedirect(request.getContextPath() + "/admin/view/dashboard");
//
//        } catch (Exception e) {
//    
//            request.setAttribute("errorMessage", e.getMessage());
//            RequestDispatcher dispatcher = request.getRequestDispatcher("/WEB-INF/views/add-customer.jsp");
//            dispatcher.forward(request, response);
//        }
//    }
//    
    
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {


        String firstName = request.getParameter("firstName");
        String lastName = request.getParameter("lastName");
        String email = request.getParameter("email");
        String password = request.getParameter("password");
        String phoneNumber = request.getParameter("phoneNumber");
        String address = request.getParameter("address");
        String dateOfBirth = request.getParameter("dateOfBirth");


        UserDao userDao = new UserDao(dataSource);
        AccountDao accountDao = new AccountDao(dataSource);
        UserService userService = new UserService(userDao);

        try {
            // 3. Call the updated service method with all parameters
            userService.createCustomer(firstName, lastName, email, password, phoneNumber, address, dateOfBirth);
            
            HttpSession session = request.getSession();
            session.setAttribute("successMessage", "Customer '" + firstName + " " + lastName + "' was created successfully!");
            response.sendRedirect(request.getContextPath() + "/admin/view/dashboard");

        } 
        catch (Exception e) {
            request.setAttribute("errorMessage", e.getMessage());
            RequestDispatcher dispatcher = request.getRequestDispatcher("/WEB-INF/views/add-customer.jsp");
            dispatcher.forward(request, response);
        }
    }
    
    
    
    
    
    
    
    
    
    
    
    
}