package com.bankingapp.service;

import java.sql.Connection;
import java.sql.SQLException;
import java.util.List;

import javax.sql.DataSource;

import com.aurionpro.dao.AccountDao;
import com.aurionpro.dao.TransactionDao;
import com.bankingapp.dto.PassbookEntry;
import com.bankingapp.model.Account;
import com.bankingapp.model.Transaction;

public class TransactionService {

    private final AccountDao accountDao;
    private final TransactionDao transactionDao;
    private final DataSource dataSource;

    public TransactionService(AccountDao accountDao, TransactionDao transactionDao, DataSource dataSource) {
        this.accountDao = accountDao;
        this.transactionDao = transactionDao;
        this.dataSource = dataSource;
    }

 
    public void performTransfer(Account senderAccount, String receiverAccountNumber, double amount) throws Exception {

        if (amount <= 0) {
            throw new Exception("Transaction amount must be positive.");
        }
        if (senderAccount.getBalance() < amount) {
            throw new Exception("Insufficient funds for this transfer.");
        }

        Account receiverAccount = accountDao.findAccountByNumber(receiverAccountNumber);
        if (receiverAccount == null) {
            throw new Exception("The recipient's account number does not exist.");
        }
        if (senderAccount.getAccountId() == receiverAccount.getAccountId()) {
            throw new Exception("Cannot transfer funds to the same account.");
        }

        Connection conn = null;
        try {
    
            conn = dataSource.getConnection();
            conn.setAutoCommit(false); 

            //  debit 
            double newSenderBalance = senderAccount.getBalance() - amount;
            accountDao.updateBalance(conn, senderAccount.getAccountId(), newSenderBalance);

            // credit the receiver
            double newReceiverBalance = receiverAccount.getBalance() + amount;
            accountDao.updateBalance(conn, receiverAccount.getAccountId(), newReceiverBalance);

            // log the transaction
            Transaction transactionLog = new Transaction();
            transactionLog.setSenderAccId(senderAccount.getAccountId());
            transactionLog.setReceiverAccId(receiverAccount.getAccountId());
            transactionLog.setAmount(amount);
            transactionLog.setType("TRANSFER");
            transactionDao.createTransaction(conn, transactionLog);
            

            conn.commit();

        } catch (SQLException e) {
          
            if (conn != null) {
                try {
                    conn.rollback();
                } catch (SQLException ex) {
                    ex.printStackTrace();
                }
            }
            e.printStackTrace();
            throw new Exception("A database error occurred during the transaction. The transfer has been cancelled.");
        } finally {
            
            if (conn != null) {
                try {
                    conn.close();
                } catch (SQLException e) {
                    e.printStackTrace();
                }
            }
        }
    }
    
    
    
    
    
    public void performCredit(Account customerAccount, double amount) throws Exception {
        if (amount <= 0) {
            throw new Exception("Credit amount must be positive.");
        }

        Connection conn = null;
        try {
   
            conn = dataSource.getConnection();
            conn.setAutoCommit(false);

            // update the account balance
            double newBalance = customerAccount.getBalance() + amount;
            accountDao.updateBalance(conn, customerAccount.getAccountId(), newBalance);

            // logging to ckch ig coorrect
            Transaction transactionLog = new Transaction();
            transactionLog.setReceiverAccId(customerAccount.getAccountId());
            transactionLog.setSenderAccId(null);
            transactionLog.setAmount(amount);
            transactionLog.setType("CREDIT");
            transactionDao.createTransaction(conn, transactionLog);


            conn.commit();

        } catch (SQLException e) {
            if (conn != null) {
                conn.rollback();
            }
            e.printStackTrace();
            throw new Exception("Database error during credit. Transaction cancelled.");
        } finally {
            if (conn != null) {
                conn.close();
            }
        }
    }
    
    
    
    public List<PassbookEntry> getPassbookEntries(int accountId) {
     
        return transactionDao.getTransactionsForAccount(accountId);
    }
    
    
    
    
    
    
    
}