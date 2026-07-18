<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
    <%@ page import="com.DAO.DashboardDAO" %>
    <%@ page import="java.util.Map" %>
<%@ page import="com.DB.DBConnect" %>
    
    <%@page isELIgnored="false" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Admin: Home</title>
<%@include file="allCss.jsp" %>
<script src="https://cdn.jsdelivr.net/npm/chart.js"></script>
<style type="text/css">
a{
text-decoration:none;
color:black;
}

a:hover {
text-decoration:none;
color:black;
}

</style>
</head>

<body style="background-color: #f0f1f2;">
<%@include file="navbar.jsp" %>

<%-- <c:if test="${empty userobj }">
<c:redirect url="../login.jsp"/>
</c:if> --%>

<%
if (session.getAttribute("userobj") == null) {
    response.sendRedirect("../login.jsp");
    return;
}
%>
<%
DashboardDAO dash=new DashboardDAO(DBConnect.getConn());

int totalBooks=dash.getTotalBooks();
int totalUsers=dash.getTotalUsers();
int totalOrders=dash.getTotalOrders();
double revenue=dash.getRevenue();
%>



<div class="container">
<div class="row p-5">

<div class="col-md-3">
<a href="add_books.jsp">
<div class="card">
<div class="card-body text-center">
<i class="fas fa-plus-square fa-3x text-primary"></i><br>
<h4>Add Books</h4>
-------------
</div>
</div>
</a>
</div>


<div class="col-md-3">
<a href="all_books.jsp">
<div class="card">
<div class="card-body text-center">
<i class="fas fa-book-open fa-3x text-danger"></i><br>
<h4>All Books</h4>
-------------
</div>
</div>
</a>
</div>


<div class="col-md-3">
<a href="orders.jsp">
<div class="card">
<div class="card-body text-center">
<i class="fas fa-box-open fa-3x text-warning"></i><br>
<h4>Orders</h4>
-------------
</div>
</div>
</a>
</div>


<div class="col-md-3">
<a data-toggle="modal" data-target="#exampleModalCenter">
<div class="card">
<div class="card-body text-center">
<i class="fas fa-sign-out-alt fa-3x text-primary"></i><br>
<h4>Logout</h4>
-------------
</div>
</div>
</a>
</div>


</div>
</div>
<div class="container mt-4">

<div class="row">

<div class="col-md-3">
<div class="card bg-primary text-white">
<div class="card-body text-center">
<h2><%=totalBooks%></h2>
<h5>Total Books</h5>
</div>
</div>
</div>

<div class="col-md-3">
<div class="card bg-success text-white">
<div class="card-body text-center">
<h2><%=totalUsers%></h2>
<h5>Total Users</h5>
</div>
</div>
</div>

<div class="col-md-3">
<div class="card bg-warning text-white">
<div class="card-body text-center">
<h2><%=totalOrders%></h2>
<h5>Total Orders</h5>
</div>
</div>
</div>

<div class="col-md-3">
<div class="card bg-danger text-white">
<div class="card-body text-center">
<h2>₹ <%=revenue%></h2>
<h5>Total Revenue</h5>
</div>
</div>
</div>

<%
Map<String,Integer> topBooks =
        dash.getTopSellingBooks();

StringBuilder labels = new StringBuilder();
StringBuilder values = new StringBuilder();

for(Map.Entry<String,Integer> entry : topBooks.entrySet()){

    labels.append("'")
          .append(entry.getKey().replace("'", "\\'"))
          .append("',");

    values.append(entry.getValue())
          .append(",");
}
%>

</div>
</div>
<!-- Modal -->
<div class="modal fade" id="exampleModalCenter" tabindex="-1" role="dialog" aria-labelledby="exampleModalCenterTitle" aria-hidden="true">
  <div class="modal-dialog modal-dialog-centered" role="document">
    <div class="modal-content">
      <div class="modal-header">
        <h5 class="modal-title" id="exampleModalLongTitle"></h5>
        <button type="button" class="close" data-dismiss="modal" aria-label="Close">
          <span aria-hidden="true">&times;</span>
        </button>
      </div>
      <div class="modal-body">
       <div class="text-center">
        <h4>Do You Want Logout</h4>
         <button type="button" class="btn btn-secondary" data-dismiss="modal">Close</button>
        <a href="../Logout" type="button" class="btn btn-primary text-white">Logout</a>
       </div>
      </div>
      <div class="modal-footer">
       </div>
      </div>
    </div>
</div>

<div class="container mt-4 mb-5">

    <div class="card shadow">

        <div class="card-header bg-dark text-white">
            <h5 class="mb-0">Top 5 Selling Books</h5>
        </div>

        <div class="card-body">

            <canvas id="topBooksChart"></canvas>

        </div>

    </div>

</div>
<!-- end logout modal -->

<div style="margin-top: 190px;">
<%@include file="footer.jsp" %></div>
<script>

const ctx =
    document.getElementById('topBooksChart');

new Chart(ctx, {

    type: 'bar',

    data: {

        labels: [
            <%=labels.toString()%>
        ],

        datasets: [{

            label: 'Books Sold',

            data: [
                <%=values.toString()%>
            ],

            backgroundColor: [
                '#007bff',
                '#28a745',
                '#ffc107',
                '#dc3545',
                '#6f42c1'
            ],

            borderWidth: 1
        }]
    },

    options: {

        responsive: true,

        plugins: {
            legend: {
                display: true
            }
        },

        scales: {
            y: {
                beginAtZero: true
            }
        }
    }
});

</script>
</body>
</html>