package com.DAO;

import java.sql.*;
import java.util.*;

import com.entity.Invoice;

public class InvoiceDAOImpl implements InvoiceDAO {

    private Connection conn;

    public InvoiceDAOImpl(Connection conn) {
        this.conn = conn;
    }

    @Override
    public boolean saveInvoice(Invoice i) {

        try {

            String sql =
            "insert into invoice(order_id,email,invoice_file) values(?,?,?)";

            PreparedStatement ps = conn.prepareStatement(sql);

            ps.setString(1, i.getOrderId());
            ps.setString(2, i.getEmail());
            ps.setString(3, i.getInvoiceFile());

            return ps.executeUpdate()==1;

        } catch(Exception e) {
            e.printStackTrace();
        }

        return false;
    }

    @Override
    public List<Invoice> getInvoicesByEmail(String email) {

        List<Invoice> list=new ArrayList<>();

        try {

            String sql="select * from invoice where email=?";

            PreparedStatement ps=conn.prepareStatement(sql);

            ps.setString(1,email);

            ResultSet rs=ps.executeQuery();

            while(rs.next()) {

                Invoice i=new Invoice();

                i.setInvoiceId(rs.getInt("invoice_id"));
                i.setOrderId(rs.getString("order_id"));
                i.setEmail(rs.getString("email"));
                i.setInvoiceFile(rs.getString("invoice_file"));

                list.add(i);
            }

        } catch(Exception e) {
            e.printStackTrace();
        }

        return list;
    }
    
    public Invoice getInvoiceByOrderId(String orderId){

        Invoice i=null;

        try{

            String sql=
            "select * from invoice where order_id=?";

            PreparedStatement ps=
            conn.prepareStatement(sql);

            ps.setString(1, orderId);

            ResultSet rs=ps.executeQuery();

            if(rs.next()){

                i=new Invoice();

                i.setInvoiceId(rs.getInt("id"));
                i.setOrderId(rs.getString("order_id"));
                i.setEmail(rs.getString("email"));
                i.setInvoiceFile(rs.getString("invoice_file"));
            }

        }catch(Exception e){
            e.printStackTrace();
        }

        return i;
    }
}