package com.DAO;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

import com.entity.Book_Order;

public class BookOrderImpl  implements BookOrderDAO{
	
	private Connection conn;
	
	public BookOrderImpl(Connection conn) {
		super();
		this.conn = conn;
	}

	

	@Override
	public boolean saveOrder(List<Book_Order> blist) {
		
		boolean f=false;
		try {
			
			//String sql="insert into book_order(order_id,user_name,email,address,phno,book_name,author,price,payment) values(?,?,?,?,?,?,?,?,?)";
			//String sql="insert into book_order(order_id,user_name,email,address,phno,book_name,author,price,payment,book_id) values(?,?,?,?,?,?,?,?,?,?)";
			String sql="insert into book_order(book_id,order_id,user_name,email,address,phno,book_name,author,price,payment) values(?,?,?,?,?,?,?,?,?,?)";
			conn.setAutoCommit(false);
			PreparedStatement ps=conn.prepareStatement(sql);
			
			
				/*ps.setString(1,b.getOrderId());
				ps.setString(2, b.getUserName());
				ps.setString(3, b.getEmail());
				ps.setString(4, b.getFulladd());
				ps.setString(5, b.getPhno());
				ps.setString(6, b.getBookName());
				ps.setString(7, b.getAuthor());
				ps.setString(8, b.getPrice());
				ps.setString(9, b.getPaymentType());
				ps.setInt(10, b.getBookId());
				ps.addBatch();*/
//			for(Book_Order b:blist)
//			{
//				ps.setInt(1,b.getBookId());
//				ps.setString(2,b.getOrderId());
//				ps.setString(3,b.getUserName());
//				ps.setString(4,b.getEmail());
//				ps.setString(5,b.getFulladd());
//				ps.setString(6,b.getPhno());
//				ps.setString(7,b.getBookName());
//				ps.setString(8,b.getAuthor());
//				ps.setString(9,b.getPrice());
//				ps.setString(10,b.getPaymentType());
//				ps.addBatch();
//			}
			
			for(Book_Order b:blist)
			{
			    ps.setInt(1, b.getBookId());
			    ps.setString(2, b.getOrderId());
			    ps.setString(3, b.getUserName());
			    ps.setString(4, b.getEmail());
			    ps.setString(5, b.getFulladd());
			    ps.setString(6, b.getPhno());
			    ps.setString(7, b.getBookName());
			    ps.setString(8, b.getAuthor());
			    ps.setString(9, b.getPrice());
			    ps.setString(10, b.getPaymentType());

			    ps.addBatch();
			}
			
			int[] count=ps.executeBatch();
			conn.commit();
			f=true;
			conn.setAutoCommit(true);
			
			
		} catch (Exception e) {
			e.printStackTrace();
		}
		
		return f;
	}



	@Override
	public List<Book_Order> getBook(String email) {
		List<Book_Order> list=new ArrayList<Book_Order>();
		Book_Order o=null;
		
		try {
			
			String sql="select * from book_Order where email=?";
			PreparedStatement ps=conn.prepareStatement(sql);
			ps.setString(1, email);
			ResultSet rs=ps.executeQuery();
			while(rs.next())
			{
				o=new Book_Order();
				o.setBookId(rs.getInt("book_id"));
				o.setId(rs.getInt(1));
				o.setOrderId(rs.getString(2));
				o.setUserName(rs.getString(3));
				o.setEmail(rs.getString(4));
				o.setFulladd(rs.getString(5));
				o.setPhno(rs.getString(6));
				o.setBookName(rs.getString(7));
				o.setAuthor(rs.getString(8));
				o.setPrice(rs.getString(9));
				o.setPaymentType(rs.getString(10));
				list.add(o);
			}
			
		} catch(Exception e) {
			e.printStackTrace();
		}
		return list;
	}



	@Override
	public List<Book_Order> getAllOrder() {
		List<Book_Order> list=new ArrayList<Book_Order>();
		Book_Order o=null;
		
		try {
			
			String sql="select * from book_Order";
			PreparedStatement ps=conn.prepareStatement(sql);
			
			ResultSet rs=ps.executeQuery();
			while(rs.next())
			{
				o=new Book_Order();
				o.setId(rs.getInt(1));
				o.setOrderId(rs.getString(2));
				o.setUserName(rs.getString(3));
				o.setEmail(rs.getString(4));
				o.setFulladd(rs.getString(5));
				o.setPhno(rs.getString(6));
				o.setBookName(rs.getString(7));
				o.setAuthor(rs.getString(8));
				o.setPrice(rs.getString(9));
				o.setPaymentType(rs.getString(10));
				list.add(o);
			}
			
		} catch(Exception e) {
			e.printStackTrace();
		}
		return list;
	}
	
	@Override
	public boolean hasPurchasedBook(int userId, int bookId) {

	    boolean status = false;

	    try {

	        String sql =
	            "select * from book_order bo " +
	            "join user u on bo.email=u.email " +
	            "where u.id=? and bo.book_id=?";

	        PreparedStatement ps = conn.prepareStatement(sql);

	        ps.setInt(1, userId);
	        ps.setInt(2, bookId);

	        ResultSet rs = ps.executeQuery();

	        if(rs.next()) {
	            status = true;
	        }

	    } catch(Exception e) {
	        e.printStackTrace();
	    }

	    return status;
	}
	

}
