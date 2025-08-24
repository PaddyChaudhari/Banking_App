package com.bankingapp.filter;

import jakarta.servlet.Filter;
import jakarta.servlet.FilterChain;
import jakarta.servlet.FilterConfig;
import jakarta.servlet.ServletException;
import jakarta.servlet.ServletRequest;
import jakarta.servlet.ServletResponse;
import jakarta.servlet.annotation.WebFilter;
import jakarta.servlet.http.HttpFilter;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;

import com.bankingapp.model.User;

@WebFilter(urlPatterns = {"/admin/*", "/customer/*"})
public class SecurityFilter implements Filter {

    @Override
    public void doFilter(ServletRequest request, ServletResponse response, FilterChain chain)
            throws IOException, ServletException {

        HttpServletRequest httpRequest = (HttpServletRequest) request;
        HttpServletResponse httpResponse = (HttpServletResponse) response;
        HttpSession session = httpRequest.getSession(false); // Do not create a new session

        // 1. Check if the user is logged in
        boolean isLoggedIn = (session != null && session.getAttribute("user") != null);

        if (isLoggedIn) {
            // 2. If logged in, check for the correct role (Authorization)
            User user = (User) session.getAttribute("user");
            String userRole = user.getRole();
            String requestURI = httpRequest.getRequestURI();

            if (requestURI.startsWith(httpRequest.getContextPath() + "/admin") && "ADMIN".equals(userRole)) {
                // Case 1: User is an ADMIN and is accessing a protected admin path. Allow it.
                chain.doFilter(request, response);
            } else if (requestURI.startsWith(httpRequest.getContextPath() + "/customer") && "CUSTOMER".equals(userRole)) {
                // Case 2: User is a CUSTOMER and is accessing a protected customer path. Allow it.
                chain.doFilter(request, response);
            } else {
                // Case 3: User is logged in but trying to access a page they don't have permission for.
                httpResponse.sendRedirect(httpRequest.getContextPath() + "/unauthorized.jsp");
            }
        } else {
            // Case 4: User is not logged in. Redirect to the login page.
            httpResponse.sendRedirect(httpRequest.getContextPath() + "/login.jsp");
        }
    }
}
