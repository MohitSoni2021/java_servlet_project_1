package com.user;

import java.sql.Connection;

public class ConnectionCheck {
    public static void main(String[] args) {
        try (Connection connection = DBconnection.getConnection()) {
            System.out.println("DB connected: " + (connection != null && !connection.isClosed()));
        } catch (Exception e) {
            System.out.println("DB connection failed");
            e.printStackTrace();
        }
    }
}