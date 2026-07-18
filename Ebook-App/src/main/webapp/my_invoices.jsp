<%@ page import="com.DAO.InvoiceDAOImpl"%>
<%@ page import="com.entity.User" %>
<%@page import="com.entity.Invoice"%>
<%@page import="java.util.List"%>
<%@page import="com.DB.DBConnect"%>
<html>
<head>
<title>My invoices</title>
<%@include file="all_component/allCss.jsp" %>
</head>
<body>
<%
User u=(User)session.getAttribute("userobj");

InvoiceDAOImpl dao=
new InvoiceDAOImpl(DBConnect.getConn());

List<Invoice> list=
dao.getInvoicesByEmail(u.getEmail());
%>
<%@include file="all_component/navbar.jsp" %>
<table class="table" style="font-size:25px;">

<tr>
<th>Order ID</th>
<th>Invoice</th>
</tr>

<%
for(Invoice i:list){
%>

<tr>

<td><%=i.getOrderId()%></td>

<td>

<a target="_blank" style="font-size:25px;" href="downloadInvoice?file=<%=i.getInvoiceFile()%>"
class="btn btn-success btn-sm">

Download / Print

</a>

</td>

</tr>

<%
}
%>

</table>
</body>

</html>