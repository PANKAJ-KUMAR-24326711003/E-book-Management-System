package com.admin.servlet;

import java.io.File;
import java.io.IOException;

import com.DAO.BookDAOImpl;
import com.DB.DBConnect;
import com.entity.BookDtls;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.MultipartConfig;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import jakarta.servlet.http.Part;

@WebServlet("/add_books")
@MultipartConfig
public class BooksAdd extends HttpServlet {
	
	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
		
		try {
			String bookName=req.getParameter("bname");
			String author=req.getParameter("author");
			String price=req.getParameter("price");
			String Categories=req.getParameter("categories");
			String status=req.getParameter("status");
			Part part=req.getPart("bimg");
			String fileName=part.getSubmittedFileName();

			Part pdfPart=req.getPart("bpdf");
			String pdfFileName=pdfPart.getSubmittedFileName();
			
			BookDtls b=new BookDtls(
					bookName,
					author,
					price,
					Categories,
					status,
					fileName,
					pdfFileName,
					"admin");
			
			
			BookDAOImpl dao=new BookDAOImpl(DBConnect.getConn());
			
			
			
			
			boolean f=dao.addBooks(b);
			
			HttpSession session=req.getSession();
			
			//String path= getServletContext().getRealPath("") + "book";
			//System.out.println(path);
			
			if(f)
			{
			
			/*String path= getServletContext().getRealPath("") + "book";
			
			File file= new File(path);
			part.write(path + File.separator + fileName);*/
			
					String imagePath=getServletContext().getRealPath("") + "book";
					String pdfPath=getServletContext().getRealPath("") + "books_pdf";
	
					new File(imagePath).mkdirs();
					new File(pdfPath).mkdirs();
	
					part.write(imagePath + File.separator + fileName);
	
					if(pdfFileName!=null && !pdfFileName.isEmpty()){
						pdfPart.write(pdfPath + File.separator + pdfFileName);
					}
			
				session.removeAttribute("failedMsg");
				session.setAttribute("succMsg", "Book Add Sucessfully");
				resp.sendRedirect("admin/add_books.jsp");
				
			}else {
				session.removeAttribute("succMsg");
				session.setAttribute("failedMsg", "Something wrong on server");
				resp.sendRedirect("admin/add_books.jsp");
			}  
			
			
			
		}catch (Exception e) {
			e.printStackTrace();
		}
	}

}
