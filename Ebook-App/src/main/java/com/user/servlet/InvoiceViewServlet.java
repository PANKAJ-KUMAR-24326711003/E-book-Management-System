package com.user.servlet;

import java.io.IOException;

import com.DAO.InvoiceDAOImpl;
import com.DB.DBConnect;
import com.entity.Invoice;

import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

@WebServlet("/invoice")
public class InvoiceViewServlet extends HttpServlet {

    protected void doGet(HttpServletRequest req,
            HttpServletResponse resp)
            throws IOException {

        String orderId=req.getParameter("orderId");

        InvoiceDAOImpl dao =
            new InvoiceDAOImpl(DBConnect.getConn());

        Invoice inv = dao.getInvoiceByOrderId(orderId);

        if(inv==null) {
            resp.getWriter().println("Invoice Not Found");
            return;
        }

        resp.sendRedirect(
            "downloadInvoice?file="
            + inv.getInvoiceFile()
        );
    }
}