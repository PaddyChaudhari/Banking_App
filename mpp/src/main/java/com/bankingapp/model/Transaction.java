package com.bankingapp.model;

import java.sql.Timestamp;

public class Transaction {

    private int transactionId;
    private Integer senderAccId;   // Use Integer to allow for null values
    private Integer receiverAccId; // Use Integer to allow for null values
    private double amount;
    private String type;           // "CREDIT" or "TRANSFER"
    private Timestamp transactionDate;


    public Transaction() {
    	
    }



    public int getTransactionId() {
        return transactionId;
    }

    public void setTransactionId(int transactionId) {
        this.transactionId = transactionId;
    }

    public Integer getSenderAccId() {
        return senderAccId;
    }

    public void setSenderAccId(Integer senderAccId) {
        this.senderAccId = senderAccId;
    }

    public Integer getReceiverAccId() {
        return receiverAccId;
    }

    public void setReceiverAccId(Integer receiverAccId) {
        this.receiverAccId = receiverAccId;
    }

    public double getAmount() {
        return amount;
    }

    public void setAmount(double amount) {
        this.amount = amount;
    }

    public String getType() {
        return type;
    }

    public void setType(String type) {
        this.type = type;
    }

    public Timestamp getTransactionDate() {
        return transactionDate;
    }

    public void setTransactionDate(Timestamp transactionDate) {
        this.transactionDate = transactionDate;
    }
}