package com.bankingapp.service;

import java.sql.SQLException;

import com.aurionpro.dao.AccountDao;
import com.bankingapp.model.Account;

public class AccountService {

    private final AccountDao accountDao;


    public AccountService(AccountDao accountDao) {
        this.accountDao = accountDao;
    }

  
    public void createAccountForUser(int userId) throws SQLException {
 
        String accountNumber = "APRO" + userId;


        Account newAccount = new Account();
        newAccount.setUserId(userId);
        newAccount.setAccountNumber(accountNumber);
        newAccount.setBalance(0.00);      
        newAccount.setStatus("ACTIVE");   

      
        accountDao.createAccount(newAccount);
    }
}
