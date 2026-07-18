package com.user.servlet;

import java.io.File;
import java.io.FileInputStream;
import java.io.IOException;

import jakarta.servlet.ServletException;
import jakarta.servlet.ServletOutputStream;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/downloadInvoice")
public class DownloadInvoiceServlet extends HttpServlet {

    protected void doGet(HttpServletRequest req,
            HttpServletResponse resp)
            throws ServletException, IOException {

        String file=req.getParameter("file");

//        String path=
//        getServletContext().getRealPath("")+
//        "invoices"+File.separator+file;
        String path =
        		getServletContext().getRealPath("/invoices")
        		+ File.separator + file;

        File pdf=new File(path);
        System.out.println("Invoice File = " + file);
        System.out.println("Path = " + path);
        System.out.println("Exists = " + pdf.exists());

        resp.setContentType("application/pdf");
        resp.setHeader(
        "Content-Disposition",
        "inline; filename=\""+file+"\"");

        FileInputStream fis=
        new FileInputStream(pdf);

        ServletOutputStream os=
        resp.getOutputStream();

        byte[] buffer=new byte[4096];
        int bytes;

        while((bytes=fis.read(buffer))!=-1) {
            os.write(buffer,0,bytes);
        }

        fis.close();
        os.close();
    }
}
