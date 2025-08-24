package com.aurionpro.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

import javax.sql.DataSource;

import com.bankingapp.dto.CustomerAccountDetails;
import com.bankingapp.model.User;

public class UserDao {

	private final DataSource dataSource;

	public UserDao(DataSource theDataSource) {
		this.dataSource = theDataSource;
	}

	// method 1
	public User findUserByEmail(String email) {
		User user = null;
		String sql = "SELECT * FROM users WHERE email = ?";

		try (Connection conn = dataSource.getConnection(); PreparedStatement pstmt = conn.prepareStatement(sql)) {
			pstmt.setString(1, email);
			try (ResultSet rs = pstmt.executeQuery()) {
				if (rs.next()) {
					user = new User();
					user.setUserId(rs.getInt("user_id"));
					user.setFirstName(rs.getString("first_name"));
					user.setLastName(rs.getString("last_name"));
					user.setEmail(rs.getString("email"));
					user.setPassword(rs.getString("password"));
					user.setRole(rs.getString("role"));
					user.setStatus(rs.getString("status"));
					user.setPhoneNumber(rs.getString("phone_number"));
					user.setAddress(rs.getString("address"));
					user.setDateOfBirth(rs.getDate("date_of_birth"));
					// 👇 new field mapping
					user.setMpin(rs.getString("mpin"));
				}
			}
		} catch (SQLException e) {
			e.printStackTrace();
		}
		return user;
	}

	// method 2
	public void createUser(User user) throws SQLException {
		// --- UPDATED SQL: added mpin ---
		String sql = "INSERT INTO users (first_name, last_name, email, password, role, status, phone_number, address, date_of_birth, mpin) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?)";

		try (Connection conn = dataSource.getConnection(); PreparedStatement pstmt = conn.prepareStatement(sql)) {
			pstmt.setString(1, user.getFirstName());
			pstmt.setString(2, user.getLastName());
			pstmt.setString(3, user.getEmail());
			pstmt.setString(4, user.getPassword());
			pstmt.setString(5, user.getRole());
			pstmt.setString(6, user.getStatus());
			pstmt.setString(7, user.getPhoneNumber());
			pstmt.setString(8, user.getAddress());
			pstmt.setDate(9, new java.sql.Date(user.getDateOfBirth().getTime()));
			pstmt.setString(10, user.getMpin()); // new
			pstmt.executeUpdate();
		}
	}

	// method 3
	public User findUserById(int userId) {
		User user = null;
		String sql = "SELECT * FROM users WHERE user_id = ?";

		try (Connection conn = dataSource.getConnection(); PreparedStatement pstmt = conn.prepareStatement(sql)) {
			pstmt.setInt(1, userId);
			try (ResultSet rs = pstmt.executeQuery()) {
				if (rs.next()) {
					user = new User();
					user.setUserId(rs.getInt("user_id"));
					user.setFirstName(rs.getString("first_name"));
					user.setLastName(rs.getString("last_name"));
					user.setEmail(rs.getString("email"));
					user.setPassword(rs.getString("password"));
					user.setRole(rs.getString("role"));
					user.setStatus(rs.getString("status"));
					user.setPhoneNumber(rs.getString("phone_number"));
					user.setAddress(rs.getString("address"));
					user.setDateOfBirth(rs.getDate("date_of_birth"));
					user.setMpin(rs.getString("mpin")); // new
				}
			}
		} catch (SQLException e) {
			e.printStackTrace();
		}
		return user;
	}

	public List<CustomerAccountDetails> getAllCustomersWithAccountDetails() {
		List<CustomerAccountDetails> customers = new ArrayList<>();
		String sql = "SELECT u.user_id, u.first_name, u.last_name, u.status, a.account_number, a.balance, a.account_id "
				+ "FROM users u " + "LEFT JOIN accounts a ON u.user_id = a.user_id " + "WHERE u.role = 'CUSTOMER'";

		try (Connection conn = dataSource.getConnection();
				PreparedStatement pstmt = conn.prepareStatement(sql);
				ResultSet rs = pstmt.executeQuery()) {

			while (rs.next()) {
				CustomerAccountDetails customer = new CustomerAccountDetails();
				customer.setUserId(rs.getInt("user_id"));
				customer.setFirstName(rs.getString("first_name"));
				customer.setLastName(rs.getString("last_name"));
				customer.setStatus(rs.getString("status"));
				customer.setAccountNumber(rs.getString("account_number"));
				customer.setBalance(rs.getDouble("balance"));
				customer.setAccountId(rs.getInt("account_id"));
				customers.add(customer);
			}
		} catch (SQLException e) {
			e.printStackTrace();
		}
		return customers;
	}

	// method 5
	public void updateUser(User user) throws SQLException {
		Connection conn = dataSource.getConnection();
		PreparedStatement pstmt = null;
		String sql;

		try {
			if (user.getPassword() != null && !user.getPassword().isEmpty()) {
				sql = "UPDATE users SET first_name = ?, last_name = ?, password = ?, phone_number = ?, address = ?, date_of_birth = ?, mpin = ? WHERE user_id = ?";
				pstmt = conn.prepareStatement(sql);
				pstmt.setString(1, user.getFirstName());
				pstmt.setString(2, user.getLastName());
				pstmt.setString(3, user.getPassword());
				pstmt.setString(4, user.getPhoneNumber());
				pstmt.setString(5, user.getAddress());
				pstmt.setDate(6, new java.sql.Date(user.getDateOfBirth().getTime()));
				pstmt.setString(7, user.getMpin());
				pstmt.setInt(8, user.getUserId());
			} else {
				sql = "UPDATE users SET first_name = ?, last_name = ?, phone_number = ?, address = ?, date_of_birth = ?, mpin = ? WHERE user_id = ?";
				pstmt = conn.prepareStatement(sql);
				pstmt.setString(1, user.getFirstName());
				pstmt.setString(2, user.getLastName());
				pstmt.setString(3, user.getPhoneNumber());
				pstmt.setString(4, user.getAddress());
				pstmt.setDate(5, new java.sql.Date(user.getDateOfBirth().getTime()));
				pstmt.setString(6, user.getMpin());
				pstmt.setInt(7, user.getUserId());
			}
			pstmt.executeUpdate();
		} finally {
			if (pstmt != null)
				pstmt.close();
			if (conn != null)
				conn.close();
		}
	}

	// method 6
	public void updateUserStatus(int userId, String newStatus) throws SQLException {
		String sql = "UPDATE users SET status = ? WHERE user_id = ?";
		try (Connection conn = dataSource.getConnection(); PreparedStatement pstmt = conn.prepareStatement(sql)) {
			pstmt.setString(1, newStatus);
			pstmt.setInt(2, userId);
			pstmt.executeUpdate();
		}
	}

	// 🔹 NEW METHOD: login with email + password (hashed)
	public User findByEmailAndPassword(String email, String hashedPw) throws SQLException {
		String sql = "SELECT * FROM users WHERE email=? AND password=? AND status='ACTIVE'";
		try (Connection conn = dataSource.getConnection(); PreparedStatement ps = conn.prepareStatement(sql)) {
			ps.setString(1, email);
			ps.setString(2, hashedPw);
			try (ResultSet rs = ps.executeQuery()) {
				if (rs.next()) {
					User user = new User();
					user.setUserId(rs.getInt("user_id"));
					user.setFirstName(rs.getString("first_name"));
					user.setLastName(rs.getString("last_name"));
					user.setEmail(rs.getString("email"));
					user.setPassword(rs.getString("password"));
					user.setRole(rs.getString("role"));
					user.setStatus(rs.getString("status"));
					user.setPhoneNumber(rs.getString("phone_number"));
					user.setAddress(rs.getString("address"));
					user.setDateOfBirth(rs.getDate("date_of_birth"));
					user.setMpin(rs.getString("mpin"));
					return user;
				}
			}
		}
		return null;
	}

	public User findByEmailAndMpin(String email, String mpin) throws SQLException {
		String sql = "SELECT * FROM users WHERE email=? AND mpin=? AND status='ACTIVE'";
		try (Connection conn = dataSource.getConnection(); PreparedStatement ps = conn.prepareStatement(sql)) {
			ps.setString(1, email);
			ps.setString(2, mpin);
			try (ResultSet rs = ps.executeQuery()) {
				if (rs.next()) {
					User user = new User();
					user.setUserId(rs.getInt("user_id"));
					user.setFirstName(rs.getString("first_name"));
					user.setLastName(rs.getString("last_name"));
					user.setEmail(rs.getString("email"));
					user.setPassword(rs.getString("password"));
					user.setRole(rs.getString("role"));
					user.setStatus(rs.getString("status"));
					user.setPhoneNumber(rs.getString("phone_number"));
					user.setAddress(rs.getString("address"));
					user.setDateOfBirth(rs.getDate("date_of_birth"));
					user.setMpin(rs.getString("mpin"));
					return user;
				}
			}
		}
		return null;
	}
}
