/*package com.DAO;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

public class DashboardDAO {

    private Connection conn;

    public DashboardDAO(Connection conn) {
        this.conn = conn;
    }

    public int getTotalBooks() {
        try {
            PreparedStatement ps =
                conn.prepareStatement("select count(*) from book_dtls");
            ResultSet rs = ps.executeQuery();
            if(rs.next()) return rs.getInt(1);
        } catch(Exception e) {
            e.printStackTrace();
        }
        return 0;
    }

    public int getTotalUsers() {
        try {
            PreparedStatement ps =
                conn.prepareStatement("select count(*) from user");
            ResultSet rs = ps.executeQuery();
            if(rs.next()) return rs.getInt(1);
        } catch(Exception e) {
            e.printStackTrace();
        }
        return 0;
    }

    public int getTotalOrders() {
        try {
            PreparedStatement ps =
                conn.prepareStatement("select count(*) from book_order");
            ResultSet rs = ps.executeQuery();
            if(rs.next()) return rs.getInt(1);
        } catch(Exception e) {
            e.printStackTrace();
        }
        return 0;
    }

    public double getRevenue() {
        try {
            PreparedStatement ps =
                conn.prepareStatement(
                    "select ifnull(sum(cast(price as decimal(10,2))),0) from book_order");

            ResultSet rs = ps.executeQuery();

            if(rs.next()) return rs.getDouble(1);

        } catch(Exception e) {
            e.printStackTrace();
        }

        return 0;
    }
}*/


// version 2

package com.DAO;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.LinkedHashMap;
import java.util.Map;

public class DashboardDAO {

    private Connection conn;

    public DashboardDAO(Connection conn) {
        this.conn = conn;
    }

    public int getTotalBooks() {

        try {
            PreparedStatement ps =
                    conn.prepareStatement(
                            "select count(*) from book_dtls");

            ResultSet rs = ps.executeQuery();

            if(rs.next()) {
                return rs.getInt(1);
            }

        } catch(Exception e) {
            e.printStackTrace();
        }

        return 0;
    }

    public int getTotalUsers() {

        try {
            PreparedStatement ps =
                    conn.prepareStatement(
                            "select count(*) from user");

            ResultSet rs = ps.executeQuery();

            if(rs.next()) {
                return rs.getInt(1);
            }

        } catch(Exception e) {
            e.printStackTrace();
        }

        return 0;
    }

    public int getTotalOrders() {

        try {
            PreparedStatement ps =
                    conn.prepareStatement(
                            "select count(*) from book_order");

            ResultSet rs = ps.executeQuery();

            if(rs.next()) {
                return rs.getInt(1);
            }

        } catch(Exception e) {
            e.printStackTrace();
        }

        return 0;
    }

    public double getRevenue() {

        try {

            PreparedStatement ps =
                    conn.prepareStatement(
                            "select ifnull(sum(cast(price as decimal(10,2))),0) from book_order");

            ResultSet rs = ps.executeQuery();

            if(rs.next()) {
                return rs.getDouble(1);
            }

        } catch(Exception e) {
            e.printStackTrace();
        }

        return 0;
    }

    // TOP 5 SELLING BOOKS
    public Map<String,Integer> getTopSellingBooks() {

        Map<String,Integer> map = new LinkedHashMap<>();

        try {

            String sql =
                    "SELECT book_name, COUNT(*) total " +
                    "FROM book_order " +
                    "GROUP BY book_name " +
                    "ORDER BY total DESC " +
                    "LIMIT 5";

            PreparedStatement ps =
                    conn.prepareStatement(sql);

            ResultSet rs = ps.executeQuery();

            while(rs.next()) {

                map.put(
                        rs.getString("book_name"),
                        rs.getInt("total")
                );
            }

        } catch(Exception e) {
            e.printStackTrace();
        }

        return map;
    }
}