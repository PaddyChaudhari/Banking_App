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
import jakarta.servlet.http.HttpSession;

@WebServlet("/admin/edit-customer")
public class AdminEditCustomerController extends HttpServlet {
	private static final long serialVersionUID = 1L;

	@Resource(name = "jdbc/bank-source")
	private DataSource dataSource;

//    @Override
//    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
//            throws ServletException, IOException {
//        
//     
//        int userId = Integer.parseInt(request.getParameter("userId"));
//        String firstName = request.getParameter("firstName");
//        String lastName = request.getParameter("lastName");
//
// 
//        UserDao userDao = new UserDao(dataSource);
//        AccountDao accountDao = new AccountDao(dataSource); 
//        UserService userService = new UserService(userDao);
//
//        try {
//         
//            //userService.updateCustomerProfile(userId, firstName, lastName, "");
//        	  userService.adminUpdateCustomerDetails(userId, firstName, lastName);
//            
//       
//            HttpSession session = request.getSession();
//            session.setAttribute("successMessage", "Customer details updated successfully.");
//
//        } catch (Exception e) {
//            e.printStackTrace();
//          
//        }
//        
//        // 5. Redirect back to the main customer list
//        response.sendRedirect(request.getContextPath() + "/admin/view-customers");
//    }

	@Override
	protected void doPost(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {

		int userId = Integer.parseInt(request.getParameter("userId"));
		String firstName = request.getParameter("firstName");
		String lastName = request.getParameter("lastName");
		String phoneNumber = request.getParameter("phoneNumber");
		String address = request.getParameter("address");
		String dateOfBirth = request.getParameter("dateOfBirth");

		UserDao userDao = new UserDao(dataSource);
		AccountDao accountDao = new AccountDao(dataSource);
		UserService userService = new UserService(userDao);

		try {

			userService.adminUpdateCustomerDetails(userId, firstName, lastName, phoneNumber, address, dateOfBirth);

			HttpSession session = request.getSession();
			session.setAttribute("successMessage", "Customer details updated successfully.");

		} catch (Exception e) {
			e.printStackTrace();
		}

		response.sendRedirect(request.getContextPath() + "/admin/view-customers");
	}

}