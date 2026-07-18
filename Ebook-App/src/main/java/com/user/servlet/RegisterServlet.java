

/*package com.user.servlet;

import java.io.IOException;

import com.DAO.UserDAOImpl;
import com.DB.DBConnect;
import com.entity.User;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/register")
public class RegisterServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    public RegisterServlet() {
        super();
    }

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        response.getWriter().append("Served at: ")
                .append(request.getContextPath());
    }

    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        try {
            String name = req.getParameter("fname");
            String email = req.getParameter("email");
            String phno = req.getParameter("phno");
            String password = req.getParameter("password");
            String check = req.getParameter("check");

            //System.out.println(name + " " + email + " " + phno + " " + password + " " + check);
            
            jakarta.servlet.http.HttpSession session = req.getSession();
            
            User us=new User();
            us.setName(name);
            us.setEmail(email);
            us.setPhno(phno);
            us.setPassword(password);
            
           UserDAOImpl dao=new UserDAOImpl(DBConnect.getConn()); 
           boolean f=dao.userRegister(us);
           if(f)
           {
        	   //System.out.println("User Registration Successfully..");
        	   
        	   session.setAttribute("succMsg","Registration Successfully..");
        	   resp.sendRedirect("register.jsp");
        	   
           }else {
        	   //System.out.println("Something wrong server.."); 
        	   
        	   session.setAttribute("failedMsg","Something wrong server..");
        	   resp.sendRedirect("register.jsp");
           
        	   
        }else {
        	   //System.out.println("Please Check Agree & Terms Condition"); 
        	   
        	   session.setAttribute("failedMsg","Please Check Agree & Terms Condition");
        	   resp.sendRedirect("register.jsp");
        	   
           }
        	   
        
            
            

            // optional response
            resp.getWriter().println("Registration Successful");

        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}
*/

/*
package com.user.servlet;

import java.io.IOException;


import com.DAO.UserDAOImpl;
import com.DB.DBConnect;
import com.entity.User;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

@WebServlet("/register")
public class RegisterServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        try {

            String name = req.getParameter("fname");
            String email = req.getParameter("email");
            String phno = req.getParameter("phno");
            String password = req.getParameter("password");
            String check = req.getParameter("check");

            HttpSession session = req.getSession();

            // ✅ Check Terms & Conditions
            if (check != null) {

                User us = new User();
                us.setName(name);
                us.setEmail(email);
                us.setPhno(phno);
                us.setPassword(password);

                UserDAOImpl dao = new UserDAOImpl(DBConnect.getConn());
                boolean f2=dao.checkUser(email);
                if(f2)
                {
                boolean f = dao.userRegister(us);

                if (f) {
                	session.removeAttribute("failedMsg");
                    session.setAttribute("succMsg", "Registration Successfully!");
                    
                     
                } else {
                	session.removeAttribute("succMsg");
                    session.setAttribute("failedMsg", "Something went wrong on server!");
                   
                     
                } else {
                	session.removeAttribute("succMsg");
                    session.setAttribute("failedMsg", "User Already Exist Try Another Email id");
                	
                }
                }

            } else {
            	session.removeAttribute("failedMsg");
            	session.removeAttribute("succMsg");
                session.setAttribute("failedMsg", "Please accept Terms & Conditions!");
               
            }

            resp.sendRedirect("register.jsp");

        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}
*/



package com.user.servlet;

import java.io.IOException;

import com.DAO.UserDAOImpl;
import com.DB.DBConnect;
import com.entity.User;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

@WebServlet("/register")
public class RegisterServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        try {

            String name = req.getParameter("fname");
            String email = req.getParameter("email");
            String phno = req.getParameter("phno");
            String password = req.getParameter("password");
            String check = req.getParameter("check");

            HttpSession session = req.getSession();

            // Check Terms & Conditions
            if (check != null) {

                User us = new User();
                us.setName(name);
                us.setEmail(email);
                us.setPhno(phno);
                us.setPassword(password);

                UserDAOImpl dao = new UserDAOImpl(DBConnect.getConn());

                boolean f2 = dao.checkUser(email);

                if (f2) {   // user does not exist

                    boolean f = dao.userRegister(us);

                    if (f) {
                        session.removeAttribute("failedMsg");
                        session.setAttribute("succMsg", "Registration Successfully!");

                    } else {
                        session.removeAttribute("succMsg");
                        session.setAttribute("failedMsg", "Something went wrong on server!");
                    }

                } else {   // user already exists
                    session.removeAttribute("succMsg");
                    session.setAttribute("failedMsg", "User Already Exist Try Another Email id");
                }

            } else {
                session.removeAttribute("succMsg");
                session.setAttribute("failedMsg", "Please accept Terms & Conditions!");
            }

            resp.sendRedirect("register.jsp");

        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}



