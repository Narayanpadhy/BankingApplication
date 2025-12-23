package com.achyuta.transaction_dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

import com.achyuta.connection.ConnectionProvider;
import com.achyuta.txn_bean.TransactionBean;

public class TransactionDAO {

    public int transaction(TransactionBean bean) {
        int result = 0;
        Connection con = null;

        try {
            con = ConnectionProvider.getConnection();
            con.setAutoCommit(false);

            // 1. CHECK RECEIVER
            PreparedStatement checkReceiver = con.prepareStatement(
                "SELECT ACCOUNT_NUMBER FROM bank_users WHERE ACCOUNT_NUMBER=? OR PHONE_NUMBER=?"
            );
            checkReceiver.setString(1, bean.getReceiverAccount());
            checkReceiver.setString(2, bean.getReceiverAccount());
            ResultSet rsReceiver = checkReceiver.executeQuery();

            if (!rsReceiver.next()) {
                System.out.println("Receiver not found");
                return 0;
            }

            String receiverAccount = rsReceiver.getString("ACCOUNT_NUMBER");

            // 2. CHECK SENDER BALANCE
            PreparedStatement senderBalance = con.prepareStatement(
                "SELECT BALANCE FROM bank_users WHERE ACCOUNT_NUMBER=?"
            );
            senderBalance.setString(1, bean.getSenderAccount());
            ResultSet rsSender = senderBalance.executeQuery();

            if (!rsSender.next()) {
                System.out.println("Sender not found");
                return 0;
            }

            double balance = rsSender.getDouble("BALANCE");

            if (bean.getAmount() <= 0) {
                System.out.println("Invalid amount");
                return 0;
            }

            if (balance < bean.getAmount()) {
                System.out.println("Insufficient balance");
                return 0;
            }

            // 3. DEDUCT MONEY FROM SENDER
            PreparedStatement debit = con.prepareStatement(
                "UPDATE bank_users SET BALANCE = BALANCE - ? WHERE ACCOUNT_NUMBER=?"
            );
            debit.setDouble(1, bean.getAmount());
            debit.setString(2, bean.getSenderAccount());

            if (debit.executeUpdate() == 0) {
                con.rollback();
                return 0;
            }

            // 4. ADD MONEY TO RECEIVER
            PreparedStatement credit = con.prepareStatement(
                "UPDATE bank_users SET BALANCE = BALANCE + ? WHERE ACCOUNT_NUMBER=?"
            );
            credit.setDouble(1, bean.getAmount());
            credit.setString(2, receiverAccount);

            if (credit.executeUpdate() == 0) {
                con.rollback();
                return 0;
            }

            // 5. INSERT TRANSACTION HISTORY
            PreparedStatement history = con.prepareStatement(
                "INSERT INTO bank_transactions(sender_account, receiver_account, amount, txn_type, description, status) VALUES(?,?,?,?,?,?)"
            );
            history.setString(1, bean.getSenderAccount());
            history.setString(2, receiverAccount);
            history.setDouble(3, bean.getAmount());
            history.setString(4, bean.getTxn_Type());
            history.setString(5, bean.getDescription());
            history.setString(6, bean.getStatus());

            result = history.executeUpdate();
            con.commit();

        } catch (Exception e) {
            e.printStackTrace();
            try {
                if (con != null) con.rollback();
            } catch (Exception ex) { ex.printStackTrace(); }
        }

        return result;
    }

    // GET BALANCE
    public double getBalance(String accountNumber) {
        double balance = 0.0;

        try (Connection con = ConnectionProvider.getConnection()) {
            PreparedStatement ps = con.prepareStatement(
                "SELECT BALANCE FROM bank_users WHERE ACCOUNT_NUMBER=?"
            );
            ps.setString(1, accountNumber);
            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                balance = rs.getDouble("BALANCE");
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return balance;
    }
}
