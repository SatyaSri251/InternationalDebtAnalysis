package com.debtanalysis.dao;

import com.debtanalysis.util.DBConnection;

import java.sql.*;

public class DashboardDAO {

    public ResultSet executeQuery(String sql) {

        try {

            Connection con = DBConnection.getConnection();

            if (con == null) {
                System.out.println("Database connection is NULL");
                return null;
            }

            System.out.println("====================================");
            System.out.println("Executing SQL:");
            System.out.println(sql);
            System.out.println("====================================");

            PreparedStatement ps = con.prepareStatement(sql);

            return ps.executeQuery();

        } catch (SQLException e) {

            System.out.println("SQL Error Code : " + e.getErrorCode());
            System.out.println("SQL State      : " + e.getSQLState());
            System.out.println("Message        : " + e.getMessage());

            e.printStackTrace();

            return null;

        } catch (Exception e) {

            e.printStackTrace();

            return null;
        }
    }
}