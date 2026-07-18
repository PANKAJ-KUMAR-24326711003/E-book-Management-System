<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@page isELIgnored="false"%>

<%@ page import="java.util.List"%>
<%@ page import="com.DB.DBConnect"%>
<%@ page import="com.entity.User"%>
<%@ page import="com.DAO.BookOrderImpl"%>
<%@ page import="com.entity.Book_Order"%>
<%@ page import="com.DAO.InvoiceDAOImpl"%>
<%@ page import="com.entity.Invoice"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Your Orders</title>

<%@include file="all_component/allCss.jsp"%>

</head>
<body>

<c:if test="${empty userobj}">
    <c:redirect url="login.jsp"/>
</c:if>

<%@include file="all_component/navbar.jsp"%>

<div class="container p-3">

<h3 class="text-center text-primary">Your Orders</h3>

<table class="table table-bordered table-striped mt-3">

<thead class="bg-primary text-white">

<tr>

<th>Order Id</th>
<th>Name</th>
<th>Book Name</th>
<th>Author</th>
<th>Price</th>
<th>Payment Type</th>
<th>PDF</th>
<th>Invoice</th>

</tr>

</thead>

<tbody>

<%
User u=(User)session.getAttribute("userobj");

BookOrderImpl dao=new BookOrderImpl(DBConnect.getConn());

InvoiceDAOImpl dao1=new InvoiceDAOImpl(DBConnect.getConn());

List<Book_Order> blist=dao.getBook(u.getEmail());

List<Invoice> list=dao1.getInvoicesByEmail(u.getEmail());

for(Book_Order b:blist){
%>

<tr>

<td><%=b.getOrderId()%></td>

<td><%=b.getUserName()%></td>

<td><%=b.getBookName()%></td>

<td><%=b.getAuthor()%></td>

<td><%=b.getPrice()%></td>

<td><%=b.getPaymentType()%></td>

<td>

<a href="downloadPdf?bookId=<%=b.getBookId()%>"
class="btn btn-success btn-sm">

Download PDF

</a>

</td>

<td>

<%
boolean found=false;

for(Invoice i:list){

if(i.getOrderId().equals(b.getOrderId())){

found=true;
%>

<a target="_blank"
href="downloadInvoice?file=<%=i.getInvoiceFile()%>"
class="btn btn-primary btn-sm">

Download Invoice

</a>

<%
break;
}
}

if(!found){
%>

<span class="text-danger">Not Available</span>

<%
}
%>

</td>

</tr>

<%
}
%>

</tbody>

</table>

</div>

</body>
</html>