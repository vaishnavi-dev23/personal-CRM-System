package com.codtech.util;

import java.sql.Connection;

public class DBConnectionTest {

    public static void main(String[] args) {

        try (Connection con = DBConnection.getConnection()) {

            if (con != null) {
                System.out.println("Personal CRM Database is Ready!");
            }

        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}