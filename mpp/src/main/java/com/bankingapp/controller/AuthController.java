package com.bankingapp.controller;

import java.io.IOException;

import javax.sql.DataSource;

import com.aurionpro.dao.UserDao;
import com.bankingapp.model.User;
import com.bankingapp.service.AuthService;

import jakarta.annotation.Resource;
import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/login")
public class AuthController extends HttpServlet {
	private static final long serialVersionUID = 1L;

	@Resource(name = "jdbc/bank-source")
	private DataSource dataSource;

	@Override
	protected void doPost(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {

		String email = request.getParameter("email");
		String role = request.getParameter("role");
		String loginType = request.getParameter("loginType"); // "password" or "mpin"

		UserDao userDao = new UserDao(dataSource);
		AuthService authService = new AuthService(userDao);

		User loggedInUser = null;

		try {
			if ("mpin".equalsIgnoreCase(loginType)) {
				// MPIN login
				String mpin = request.getParameter("mpin");
				loggedInUser = authService.loginWithMpin(email, mpin, role);
			} else {
				// Default: password login
				String password = request.getParameter("password");
				loggedInUser = authService.loginUser(email, password, role);
			}
		} catch (Exception e) {
			throw new ServletException("Login failed", e);
		}

		if (loggedInUser != null) {
			// Create a new session for the user
			HttpSession session = request.getSession();
			session.setAttribute("user", loggedInUser);

			if ("ADMIN".equals(loggedInUser.getRole())) {
				response.sendRedirect(request.getContextPath() + "/admin/view/dashboard");
			} else if ("CUSTOMER".equals(loggedInUser.getRole())) {
				response.sendRedirect(request.getContextPath() + "/customer/dashboard");
			}
		} else {
			request.setAttribute("errorMessage", "Invalid credentials or role.");
			RequestDispatcher dispatcher = request.getRequestDispatcher("login.jsp");
			dispatcher.forward(request, response);
		}
	}
}
