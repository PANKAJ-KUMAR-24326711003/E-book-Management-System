package com.admin.servlet;

import java.io.File;
import java.io.FileNotFoundException;
import java.io.FileOutputStream;
import java.io.IOException;
import java.util.List;



import com.DAO.BookOrderImpl;
import com.DAO.InvoiceDAOImpl;
import com.DB.DBConnect;
import com.entity.Book_Order;
import com.entity.Invoice;
import com.itextpdf.text.Document;
import com.itextpdf.text.DocumentException;
import com.itextpdf.text.Paragraph;
import com.itextpdf.text.pdf.PdfWriter;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/generateInvoice")
public class GenerateInvoiceServlet extends HttpServlet {

    protected void doGet(HttpServletRequest req,
            HttpServletResponse resp)
            throws ServletException, IOException {

        String orderId=req.getParameter("orderId");

        BookOrderImpl dao =
            new BookOrderImpl(DBConnect.getConn());

        List<Book_Order> list=dao.getAllOrder();

        Book_Order order=null;

        for(Book_Order o:list) {

            if(o.getOrderId().equals(orderId)) {
                order=o;
                break;
            }
        }

        if(order==null) {
            resp.getWriter().println("Order Not Found");
            return;
        }

        String invoiceName=
            "INV_"+orderId+".pdf";

//        String folder=
//        getServletContext().getRealPath("")+
//        "invoices";
        String folder =
        	    getServletContext().getRealPath("/invoices");

        new File(folder).mkdirs();

        String fullPath=
        folder+File.separator+invoiceName;

        Document document=new Document();
        System.out.println("Invoice Folder = " + folder);
        System.out.println("Invoice Name = " + invoiceName);
        System.out.println("Invoice Full Path = " + fullPath);
        try {
			PdfWriter.getInstance(document,
			        new FileOutputStream(fullPath));
			document.open();

	        document.add(new Paragraph("BOOK STORE INVOICE"));
	        document.add(new Paragraph(" "));
	        document.add(new Paragraph("Order ID : "+order.getOrderId()));
	        document.add(new Paragraph("Customer : "+order.getUserName()));
	        document.add(new Paragraph("Email : "+order.getEmail()));
	        document.add(new Paragraph("Book : "+order.getBookName()));
	        document.add(new Paragraph("Author : "+order.getAuthor()));
	        document.add(new Paragraph("Amount : Rs "+order.getPrice()));
	        document.close();
	        File testFile = new File(fullPath);

	        System.out.println("Invoice Created = " + testFile.exists());
	        System.out.println("Invoice Size = " + testFile.length());
	        
		} catch (FileNotFoundException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		} catch (DocumentException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}

        

        

        Invoice inv=new Invoice();

        inv.setOrderId(order.getOrderId());
        inv.setEmail(order.getEmail());
        inv.setInvoiceFile(invoiceName);

        InvoiceDAOImpl invoiceDao=
        new InvoiceDAOImpl(DBConnect.getConn());

        invoiceDao.saveInvoice(inv);

        resp.sendRedirect("admin/orders.jsp");
    }
}
