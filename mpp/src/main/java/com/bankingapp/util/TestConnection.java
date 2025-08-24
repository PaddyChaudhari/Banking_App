package com.bankingapp.util;

import java.io.IOException;
import java.sql.Connection;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;

import javax.sql.DataSource;

import jakarta.annotation.Resource;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;


@WebServlet("/TestConnection")
public class TestConnection extends HttpServlet {
	private static final long serialVersionUID = 1L;
	
	@Resource(name="jdbc/bank-source")
	private DataSource datasource;
       
  
    public TestConnection() {
        super();
        
    }


	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
	
		 Connection conn = null;
		    Statement stmt = null;
		    ResultSet resultSet = null;
		 
		    try {
		      conn = datasource.getConnection();
		      String sql = "select * from users";
		      stmt = conn.createStatement();
		      resultSet = stmt.executeQuery(sql);
		      
		while(resultSet.next()) {
		        String firstName = resultSet.getString("first_name");
		        String lastName = resultSet.getString("last_name");
		        String role = resultSet.getString("role");
		        
		        
		        
		        System.out.println(firstName);

		        System.out.println(lastName);

		        System.out.println(role);
		      }
		      
		    } catch (SQLException e) {
		      e.printStackTrace();
		    }
		
		
	}

	
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {

		
	}

}
