package com.achyuta.txn_bean;

import java.io.Serializable;
import java.sql.Date;

@SuppressWarnings("serial")
public class TransactionBean implements Serializable{

	private String senderAccount;
	private String receiverAccount;
	private double amount;
	private  String txn_Type;
	private String description;
	private String status;
	private Date txn_date;
	public TransactionBean() {
		super();
	}
	
	
	
	public Date getTxn_date() {
		return txn_date;
	}



	public void setTxn_date(Date txn_date) {
		this.txn_date = txn_date;
	}



	public String getSenderAccount() {
		return senderAccount;
	}
	public void setSenderAccount(String senderAccount) {
		this.senderAccount = senderAccount;
	}
	public String getReceiverAccount() {
		return receiverAccount;
	}
	public void setReceiverAccount(String receiverAccount) {
		this.receiverAccount = receiverAccount;
	}
	public double getAmount() {
		return amount;
	}
	public void setAmount(double amount) {
		this.amount = amount;
	}
	public String getTxn_Type() {
		return txn_Type;
	}
	public void setTxn_Type(String txn_Type) {
		this.txn_Type = txn_Type;
	}
	public String getDescription() {
		return description;
	}
	public void setDescription(String description) {
		this.description = description;
	}
	public String getStatus() {
		return status;
	}
	public void setStatus(String status) {
		this.status = status;
	}

	  
	
	 
}
