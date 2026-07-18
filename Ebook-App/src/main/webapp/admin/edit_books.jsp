<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
     <%@page isELIgnored="false" %>
     <%@ page import="com.DAO.BookDAOImpl" %>
<%@ page import="com.entity.BookDtls" %>
<%@ page import="com.DB.DBConnect" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Admin: Add Books</title>
<%@include file="allCss.jsp" %>
<link rel="preconnect" href="https://fonts.googleapis.com">
<link href="https://fonts.googleapis.com/css2?family=Poppins:wght@600;700;800&family=Inter:wght@400;500;600&display=swap" rel="stylesheet">
<style>
.editbook-page{
  --indigo:#4527A0;
  --violet:#7E57C2;
  --pink:#FF6F91;
  --gold:#FFC857;
  --lavender:#F3F0FF;
  background: var(--lavender);
  font-family:'Inter', sans-serif;
}
.editbook-page .card{
  display:flex;
  flex-direction:row;
  border:none;
  border-radius:22px;
  overflow:hidden;
  box-shadow:0 20px 50px rgba(74,30,140,0.25);
}
.editbook-page .editbook-image-panel{
  flex:0 0 42%;
  background:linear-gradient(160deg, var(--indigo) 0%, var(--violet) 55%, var(--pink) 100%);
  display:flex;
  align-items:center;
  justify-content:center;
  padding:20px;
  position:relative;
  overflow:hidden;
}
.editbook-page .editbook-image-panel::before{
  content:"";
  position:absolute;
  width:220px; height:220px;
  background:rgba(255,255,255,0.08);
  border-radius:50%;
  top:-50px; left:-50px;
}
.editbook-page .editbook-image-panel::after{
  content:"";
  position:absolute;
  width:150px; height:150px;
  background:rgba(255,200,87,0.15);
  border-radius:50%;
  bottom:-40px; right:-30px;
}
.editbook-page .editbook-image-panel svg{
  width:100%;
  max-width:230px;
  position:relative;
  z-index:1;
}
.editbook-page .editbook-tagline{
  color:#fff;
  text-align:center;
  margin-top:14px;
  font-family:'Poppins', sans-serif;
  font-weight:600;
  font-size:15px;
  letter-spacing:0.3px;
  position:relative;
  z-index:1;
}
.editbook-page .card-body{
  flex:1;
  padding:40px 36px;
}
.editbook-page .card-body h4{
  font-family:'Poppins', sans-serif;
  font-weight:700;
  color:var(--indigo);
}
.editbook-page .form-group label{
  color:#4a4a4a;
  font-weight:600;
  font-size:14px;
}
.editbook-page .form-control{
  border:2px solid #e3d9f7;
  border-radius:10px;
  padding:10px 14px;
  transition:0.25s;
}
.editbook-page .form-control:focus{
  border-color:var(--violet);
  box-shadow:0 0 0 3px rgba(126,87,194,0.18);
  outline:none;
}
.editbook-page .btn-primary{
  background:linear-gradient(135deg, var(--pink), var(--gold));
  border:none;
  border-radius:10px;
  font-weight:700;
  font-family:'Poppins', sans-serif;
  width:100%;
  padding:11px;
  margin-top:8px;
  transition:0.25s;
}
.editbook-page .btn-primary:hover{
  filter:brightness(1.06);
  transform:translateY(-1px);
}
@media (max-width: 768px){
  .editbook-page .editbook-image-panel{ display:none; }
  .editbook-page .card{ border-radius:16px; }
}
</style>
</head>
<body>
<%@include file="navbar.jsp" %>
<div class="editbook-page">
<div class="container p-2">
<div class="row">
<div class="col-md-8 offset-md-2">
<div class="card">
<div class="editbook-image-panel">
  <div>
    <svg viewBox="0 0 280 240" xmlns="http://www.w3.org/2000/svg">
      <ellipse cx="140" cy="205" rx="105" ry="14" fill="rgba(0,0,0,0.12)"/>
      <rect x="55" y="150" width="170" height="16" rx="3" fill="#FFC857"/>
      <rect x="65" y="134" width="150" height="16" rx="3" fill="#FF6F91"/>
      <rect x="50" y="118" width="180" height="16" rx="3" fill="#ffffff"/>
      <g>
        <path d="M75 60 C75 50 88 46 108 46 C122 46 132 50 137 56 L137 148 C132 142 122 138 108 138 C88 138 75 142 75 152 Z" fill="#ffffff"/>
        <line x1="86" y1="68" x2="124" y2="63" stroke="#7E57C2" stroke-width="3" stroke-linecap="round"/>
        <line x1="86" y1="82" x2="124" y2="77" stroke="#7E57C2" stroke-width="3" stroke-linecap="round" opacity="0.7"/>
        <line x1="86" y1="96" x2="118" y2="92" stroke="#7E57C2" stroke-width="3" stroke-linecap="round" opacity="0.5"/>
      </g>
      <g transform="translate(168,128) rotate(45)">
        <rect x="0" y="0" width="14" height="58" rx="4" fill="#FFC857" stroke="#ffffff" stroke-width="2"/>
        <rect x="-3" y="52" width="20" height="14" rx="3" fill="#4527A0"/>
        <polygon points="0,0 14,0 7,-12" fill="#FF6F91"/>
      </g>
      <circle cx="40" cy="45" r="5" fill="#FFC857"/>
      <circle cx="245" cy="155" r="4" fill="#ffffff"/>
      <circle cx="35" cy="170" r="4" fill="#ffffff" opacity="0.8"/>
    </svg>
    <p class="editbook-tagline">Keep your catalog accurate and fresh</p>
  </div>
</div>
<div class="card-body">
<h4 class="text-center">Edit Books</h4>

<%
int id=Integer.parseInt(request.getParameter("id"));
BookDAOImpl dao=new BookDAOImpl(DBConnect.getConn());
BookDtls b=dao.getBookById(id);
%>


<form action="../edit_books" method="post">
<input type="hidden" name="id" value=<%=b.getBookId() %>>


<div class="form-group">
<label for="exampleInputEmail1">Book Name*</label> <input
name="bname" type="text" class="form-control"
id="exampleInputEmail1" aria-describedby="emailHelp"value="<%=b.getBookName() %>">
</div>

<div class="form-group">
<label for="exampleInputEmail1">Author Name*</label> <input
name="author" type="text" class="form-control"
id="exampleInputEmail1" aria-describedby="emailHelp" value="<%=b.getAuthor() %>">
</div>

<div class="form-group">
<label for="exampleInputPassword1">Price*</label> <input
name="price" type="number" class="form-control"
id="exampleInputPassword1"value="<%=b.getPrice() %>">
</div>

<div class="form-group">
<label for="inputState">Book Status</label> <select
id="inputState" name="status" class="form-control">
<!--  <option selected>--select--</option>  -->
<%
if ("Active".equals(b.getStatus())) {
	%>
	<option value="Active">Active</option>
	<option value="Inactive">Inactive</option>
	<%
}else {
%>
<option value="Inactive">Inactive</option>
<option value="Active">Active</option>
<%
}
%>
</select>
</div>

<button type="submit" class="btn btn-primary">Update</button>
</form>
</div>
</div>
</div>
</div>
</div>
</div>
<div style="margin-top: 40px;">
<%@include file="footer.jsp" %></div>
</body>
</html>
