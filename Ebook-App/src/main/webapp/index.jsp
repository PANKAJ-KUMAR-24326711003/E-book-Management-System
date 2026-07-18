<%@page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="com.entity.User" %>
<%@ page import="java.util.List" %>
<%@ page import="com.DAO.BookDAOImpl" %>
<%@ page import="com.entity.BookDtls" %>
<%@ page import="com.DB.DBConnect" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Ebook: Index</title>
<%@include file="all_component/allCss.jsp" %>
<style type="text/css">

.slider-img{
    height: 50vh;
    width:100%;
    object-fit:cover;
}

.crd-ho:hover{
    background-color:#fcf7f7;
}

.carousel-caption{
    background:rgba(0,0,0,0.5);
    border-radius:10px;
    padding:10px;
}


</style>
</head>
<body style="background-color: #f7f7f7;">
<%@include file="all_component/navbar.jsp" %>


<%
User u=(User)session.getAttribute("userobj");
%>


    
    <%-- 
    <div class="container-fluid back-img">
    <h2 class="text-center text-danger">Ebook Management System</h2>
    </div>
    --%>
    
    
   <!-- Slider Start -->

<div id="bookSlider" class="carousel slide" data-ride="carousel" data-interval="3000"
     data-wrap="true">

    <!-- Indicators -->
    <ol class="carousel-indicators">
        <li data-target="#bookSlider" data-slide-to="0" class="active"></li>
        <li data-target="#bookSlider" data-slide-to="1"></li>
        <li data-target="#bookSlider" data-slide-to="2"></li>
    </ol>

    <!-- Slides -->
    <div class="carousel-inner">

        <div class="carousel-item active">
            <img class="d-block w-100 slider-img" src="img/first slide.png" alt="First Slide">
        </div>

        <div class="carousel-item">
            <img class="d-block w-100 slider-img" src="img/second slide.png" alt="Second Slide">
        </div>

        <div class="carousel-item">
            <img class="d-block w-100 slider-img" src="img/third slide.png" alt="Third Slide">
        </div>

    </div>

    <!-- Controls -->
    <a class="carousel-control-prev" href="#bookSlider" role="button" data-slide="prev">
        <span class="carousel-control-prev-icon"></span>
    </a>

    <a class="carousel-control-next" href="#bookSlider" role="button" data-slide="next">
        <span class="carousel-control-next-icon"></span>
    </a>

</div>

<!-- Slider End -->
    
    
    
    
        <!--   Start Recent Book -->
    
    <!--     1 Book Insert  -->
    
    <div class="container">
    <h3 class="text-center">Recent Book</h3>
     <div class="row">
     
    <%
    BookDAOImpl dao2= new BookDAOImpl(DBConnect.getConn());
    List<BookDtls> list2 = dao2.getRecentBook();
    for (BookDtls b: list2) {
    	%>
    	<div class="col-md-3">
          <div class="card crd-ho">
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
        <div class="text-center mt-1">
          <a href="all_recent_book.jsp" class="btn btn-danger btn-sm text-white">View All</a>
        </div>
       
    </div>
    
     <!--   End Recent Book -->
     
     <hr>
     
      <!--   Start New Book -->
    
    <!--     1 Book Insert  -->
    <div class="container">
    <h3 class="text-center">New Book</h3>
    <div class="row"> 
    
    <%
    BookDAOImpl dao= new BookDAOImpl(DBConnect.getConn());
    List<BookDtls> list = dao.getNewBook();
    for (BookDtls b: list) {
    	%>
    	<div class="col-md-3">
    	<div class="card crd-ho">
              <div class="card-body text-center">
                  <img alt="" src="book/<%=b.getPhotoName() %>" style="width: 150px; height: 200px" class="img-thumblin">
                     <p><%=b.getBookName() %></p>
                     <p><%=b.getAuthor() %></p>
                     <p>Categories:<%=b.getBookCategory() %></p>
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
                     <a href="" class="btn btn-danger btn-sm ml"><%=b.getPrice() %><i class="fa fa-inr"></i></a>
                     </div>
                     </div>
                   </div>
           </div>
            </div>
    	<% 
    }
    %>
    
          
       </div>
        <div class="text-center mt-1">
          <a href="all_new_book.jsp" class="btn btn-danger btn-sm text-white">View All</a>
        </div>
       
    </div>
    
     <!--   End New Book -->
     
     <hr>
     
      <!--   Start Old Book -->
    
    <!--     1 Book Insert  -->
    <div class="container">
    <h3 class="text-center">Old Book</h3>
    <div class="row"> 
    
    
    <%
    BookDAOImpl dao3= new BookDAOImpl(DBConnect.getConn());
    List<BookDtls> list3 = dao3.getOldBook();
    for (BookDtls b: list3) {
    	%>
    	<div class="col-md-3">
          <div class="card crd-ho">
              <div class="card-body text-center">
                  <img alt="" src="book/<%=b.getPhotoName() %>" style="width: 150px; height: 200px" class="img-thumblin">
                     <p><%=b.getBookName() %></p>
                     <p><%=b.getAuthor() %></p>
                     <p>Categories:<%=b.getBookCategory() %></p>
                     <div class="row"> 
                     <a href="view_books.jsp?bid=<%=b.getBookId() %>" class="btn btn-success btn-sm ml-5">View Details</a> 
                     <a href="" class="btn btn-danger btn-sm ml-1"><%=b.getPrice() %><i class="fa fa-inr"></i></a>
                     </div>
                     
                     
                    
                   </div>
           </div>
       </div>
    	<% 
    }
    %>
       
       </div>
        <div class="text-center mt-1">
          <a href="all_old_book.jsp" class="btn btn-danger btn-sm text-white">View All</a>
        </div>
       
    </div>
    
     <!--   End Old Book -->
     
     
     <%@include file="all_component/footer.jsp" %>


</body>
</html>