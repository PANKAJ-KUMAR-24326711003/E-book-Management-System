package com.user.servlet;

import java.io.File;
import java.io.FileInputStream;
import java.io.IOException;
import java.io.OutputStream;

import com.DAO.BookDAOImpl;
import com.DB.DBConnect;
import com.entity.BookDtls;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/downloadPdf")
public class DownloadPdfServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        try {

            int bookId = Integer.parseInt(req.getParameter("bookId"));

            BookDAOImpl dao = new BookDAOImpl(DBConnect.getConn());
            BookDtls book = dao.getBookById(bookId);

            if (book == null || book.getPdfFile() == null) {
                resp.getWriter().println("PDF not found");
                return;
            }

            String pdfFolder =
                    getServletContext().getRealPath("") + "books_pdf";

            File pdfFile = new File(pdfFolder, book.getPdfFile());
            System.out.println("PDF Folder = " + pdfFolder);
            System.out.println("PDF Name   = " + book.getPdfFile());
            System.out.println("Full Path  = " + pdfFile.getAbsolutePath());
            System.out.println("Exists = " + pdfFile.exists());
            if (!pdfFile.exists()) {
                resp.getWriter().println("PDF file missing on server");
                return;
            }

            resp.setContentType("application/pdf");

            // DOWNLOAD DIRECTLY
            resp.setHeader(
                    "Content-Disposition",
                    "attachment; filename=\"" + book.getPdfFile() + "\"");

            FileInputStream fis = new FileInputStream(pdfFile);
            OutputStream os = resp.getOutputStream();

            byte[] buffer = new byte[4096];
            int bytesRead;

            while ((bytesRead = fis.read(buffer)) != -1) {
                os.write(buffer, 0, bytesRead);
            }

            fis.close();
            os.flush();

        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}