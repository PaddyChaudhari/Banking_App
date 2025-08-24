package com.aurionpro.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

import javax.sql.DataSource;

import com.bankingapp.dto.PassbookEntry;
import com.bankingapp.model.Transaction;

public class TransactionDao {

    private final DataSource dataSource;

    public TransactionDao(DataSource theDataSource) {
        this.dataSource = theDataSource;
    }

 
    public void createTransaction(Connection conn, Transaction transaction) throws SQLException {
        String sql = "INSERT INTO transactions (sender_acc_id, receiver_acc_id, amount, type) VALUES (?, ?, ?, ?)";

        try (PreparedStatement pstmt = conn.prepareStatement(sql)) {
            pstmt.setObject(1, transaction.getSenderAccId()); 
            pstmt.setObject(2, transaction.getReceiverAccId());
            pstmt.setDouble(3, transaction.getAmount());
            pstmt.setString(4, transaction.getType());
            pstmt.executeUpdate();
        }
    }
    
    
    public List<PassbookEntry> getTransactionsForAccount(int accountId) {
        List<PassbookEntry> entries = new ArrayList<>();
        String sql = "SELECT t.transaction_date, t.type, t.amount, " +
                     "       sender.account_number AS sender_account, " +
                     "       receiver.account_number AS receiver_account " +
                     "FROM transactions t " +
                     "LEFT JOIN accounts sender ON t.sender_acc_id = sender.account_id " +
                     "LEFT JOIN accounts receiver ON t.receiver_acc_id = receiver.account_id " +
                     "WHERE t.sender_acc_id = ? OR t.receiver_acc_id = ? " +
                     "ORDER BY t.transaction_date DESC";

        try (Connection conn = dataSource.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {

            pstmt.setInt(1, accountId);
            pstmt.setInt(2, accountId);

            try (ResultSet rs = pstmt.executeQuery()) {
                while (rs.next()) {
                    PassbookEntry entry = new PassbookEntry();
                    entry.setTransactionDate(rs.getTimestamp("transaction_date"));
                    entry.setTransactionType(rs.getString("type"));
                    entry.setAmount(rs.getDouble("amount"));
                    entry.setSenderAccountNumber(rs.getString("sender_account"));
                    entry.setReceiverAccountNumber(rs.getString("receiver_account"));
                    entries.add(entry);
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return entries;
    }
    
    
    
    
    
    
}