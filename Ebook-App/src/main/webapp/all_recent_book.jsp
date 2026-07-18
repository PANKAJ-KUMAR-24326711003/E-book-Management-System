<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@page isELIgnored="false" %>    
<%@ page import="java.util.List" %>
<%@ page import="com.DAO.BookDAOImpl" %>
<%@ page import="com.entity.BookDtls" %>
<%@ page import="com.DB.DBConnect" %>
<%@ page import="com.entity.User" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>All Recent Book</title>
<style type="text/css">
.crd-ho:hover{
background-color: #fcf7f7;
}


</style>
</head>
<%@include file="all_component/allCss.jsp" %>
<body>
<%
User u=(User)session.getAttribute("userobj");
%>


 <%@include file="all_component/navbar.jsp" %>
 <div class="container-fluid">
 <div class="row p-3">
 <%
    BookDAOImpl dao2= new BookDAOImpl(DBConnect.getConn());
    List<BookDtls> list2 = dao2.getAllRecentBook();
    for (BookDtls b: list2) {
    	%>
    	<div class="col-md-3">
          <div class="card crd-ho mt-2">
              <div class="card-body text-center">
                  <img alt="" src="book/<%=b.getPhotoName() %>" style="width: 150px; height: 200px" class="img-thumblin">
                     <p><%=b.getBookName() %></p>
                     <p><%=b.getAuthor() %></p>
                     <p>
                     
                     <%
                     if(b.getBookCategory().equals("Old"))
                     {
                    	 %>
                    	 Categories:<%=b.getBookCategory() %></p>
                    	 <div class="row">
                    	 
                     <a href="view_books.jsp?bid=<%=b.getBookId() %>" class="btn btn-success btn-sm ml-5">View Details</a> 
                     <a href="" class="btn btn-danger btn-sm ml-1"><%=b.getPrice() %><i class="fa fa-inr"></i></a>
                     </div>
                    	 <% 
                     } else {
                    	 %>
                    	  Categories:<%=b.getBookCategory() %></p>
                    	   <div class="row">
                    	   
                    	   <% if(u == null)
                     {
                    %>
                    <a href="login.jsp" class="btn btn-danger btn-sm ml"><i class="fas fa-cart-plus"></i>Add Cart</a>
                    <% 	 
                     } else {
                    	 %>
                    <a href="cart?bid=<%=b.getBookId()%>&uid=<%=u.getId()%>" class="btn btn-danger btn-sm ml"><i class="fas fa-cart-plus"></i>Add Cart</a>	 
                    	 <% 
                     }
                     %>
                    	   
                    <div class="d-flex justify-content-center align-items-center gap-1">	    
                     <a href="view_books.jsp?bid=<%=b.getBookId() %>" class="btn btn-success btn-sm ml">View Details</a> 
                     <a href="" class="btn btn-danger btn-sm"><%=b.getPrice()%><i class="fa fa-inr"></i></a>
                     </div>
                     </div>
                    	 <%
                     }
                     %>
                     
                     
                    
                   </div>
           </div>
       </div>
    	<% 
    }
    %>
 </div>
 </div>
</body>
</html>