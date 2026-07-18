<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@page isELIgnored="false" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Sell Book</title>
<%@include file="all_component/allCss.jsp" %>
<link rel="preconnect" href="https://fonts.googleapis.com">
<link href="https://fonts.googleapis.com/css2?family=Poppins:wght@600;700;800&family=Inter:wght@400;500;600&display=swap" rel="stylesheet">
<style>
.sell-page{
  --indigo:#4527A0;
  --violet:#7E57C2;
  --pink:#FF6F91;
  --gold:#FFC857;
  --lavender:#F3F0FF;
  background: var(--lavender);
  font-family:'Inter', sans-serif;
  padding-bottom:30px;
}
.sell-page .card{
  display:flex;
  flex-direction:row;
  border:none;
  border-radius:22px;
  overflow:hidden;
  box-shadow:0 20px 50px rgba(74,30,140,0.25);
}
.sell-page .sell-image-panel{
  flex:0 0 42%;
  background:linear-gradient(160deg, var(--indigo) 0%, var(--violet) 55%, var(--pink) 100%);
  display:flex;
  align-items:center;
  justify-content:center;
  padding:20px;
  position:relative;
  overflow:hidden;
}
.sell-page .sell-image-panel::before{
  content:"";
  position:absolute;
  width:220px; height:220px;
  background:rgba(255,255,255,0.08);
  border-radius:50%;
  top:-50px; left:-50px;
}
.sell-page .sell-image-panel::after{
  content:"";
  position:absolute;
  width:150px; height:150px;
  background:rgba(255,200,87,0.15);
  border-radius:50%;
  bottom:-40px; right:-30px;
}
.sell-page .sell-image-panel svg{
  width:100%;
  max-width:230px;
  position:relative;
  z-index:1;
}
.sell-page .sell-tagline{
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
.sell-page .card-body{
  flex:1;
  padding:40px 36px;
}
.sell-page .card-body h5{
  font-family:'Poppins', sans-serif;
  font-weight:700;
  color:var(--indigo) !important;
}
.sell-page .form-group label{
  color:#4a4a4a;
  font-weight:600;
  font-size:14px;
}
.sell-page .form-control,
.sell-page .form-control-file{
  border:2px solid #e3d9f7;
  border-radius:10px;
  padding:10px 14px;
  transition:0.25s;
}
.sell-page .form-control:focus{
  border-color:var(--violet);
  box-shadow:0 0 0 3px rgba(126,87,194,0.18);
  outline:none;
}
.sell-page .btn-primary{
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
.sell-page .btn-primary:hover{
  filter:brightness(1.06);
  transform:translateY(-1px);
}
.sell-page .text-success{ color:#2e7d32 !important; font-weight:600; }
.sell-page .text-danger{ color:#d32f2f !important; font-weight:600; }
@media (max-width: 768px){
  .sell-page .sell-image-panel{ display:none; }
  .sell-page .card{ border-radius:16px; }
}
</style>
</head>
<body>
<%@include file="all_component/navbar.jsp" %>
<c:if test="${empty userobj }">
<c:redirect url="login.jsp"/>
</c:if>

<div class="sell-page">
<div class="container">
<div class="row p-2">
<div class="col-md-8 offset-md-2">
<div class="card">
<div class="sell-image-panel">
  <div>
    <svg viewBox="0 0 280 240" xmlns="http://www.w3.org/2000/svg">
      <ellipse cx="140" cy="205" rx="105" ry="14" fill="rgba(0,0,0,0.12)"/>
      <g>
        <path d="M65 70 C65 58 80 52 110 52 C130 52 142 58 148 66 L148 175 C142 167 130 161 110 161 C80 161 65 167 65 179 Z" fill="#ffffff"/>
        <line x1="80" y1="78" x2="130" y2="73" stroke="#7E57C2" stroke-width="3" stroke-linecap="round"/>
        <line x1="80" y1="94" x2="130" y2="89" stroke="#7E57C2" stroke-width="3" stroke-linecap="round" opacity="0.75"/>
        <line x1="80" y1="110" x2="125" y2="105" stroke="#7E57C2" stroke-width="3" stroke-linecap="round" opacity="0.55"/>
        <line x1="80" y1="126" x2="120" y2="122" stroke="#7E57C2" stroke-width="3" stroke-linecap="round" opacity="0.4"/>
      </g>
      <g transform="translate(150,118) rotate(18)">
        <path d="M0 0 H62 V40 L46 56 L0 56 Z" fill="#FFC857" stroke="#fff" stroke-width="3"/>
        <circle cx="16" cy="16" r="6" fill="#ffffff"/>
      </g>
      <g transform="translate(195,150)">
        <circle cx="0" cy="0" r="26" fill="#FF6F91" stroke="#ffffff" stroke-width="3"/>
        <text x="0" y="6" font-family="Poppins, sans-serif" font-size="22" font-weight="700" fill="#ffffff" text-anchor="middle">$</text>
      </g>
      <circle cx="40" cy="50" r="5" fill="#FFC857"/>
      <circle cx="245" cy="60" r="4" fill="#ffffff"/>
      <circle cx="35" cy="170" r="4" fill="#ffffff" opacity="0.8"/>
    </svg>
    <p class="sell-tagline">Turn your old books into cash</p>
  </div>
</div>
<div class="card-body">
<h5 class="text-center text-primary p-2">Sell Old Book</h5>

<c:if test="${not empty succMsg }">
<p class="text-center text-success">${succMsg }</p>
<c:remove var="succMsg" scope="session"/>
</c:if>


<c:if test="${not empty failedMsg }">
<h5 class="text-center text-danger">${failedMsg }</h5>
<c:remove var="failedMsg" scope="session"/>
</c:if>

<form action="add_old_book" method="post"enctype="multipart/form-data">

<input type="hidden" value="${userobj.email}" name="user">

<div class="form-group">
<label for="exampleInputEmail1">Book Name*</label> <input
name="bname" type="text" class="form-control"
id="exampleInputEmail1" aria-describedby="emailHelp">
</div>

<div class="form-group">
<label for="exampleInputEmail1">Author Name*</label> <input
name="author" type="text" class="form-control"
id="exampleInputEmail1" aria-describedby="emailHelp">
</div>

<div class="form-group">
<label>Price*</label>
<input name="price" type="text" class="form-control">
</div>

<div class="form-group">
<label for="exampleFormControlFile1">Upload Photo</label> <input
name="bimg" type="file" class="form-control-file"
id="exampleFormControlFile1">
</div>

<button type="submit" class="btn btn-primary">Sell</button>
</form>

</div>
</div>
</div>
</div>
</div>
</div>
</body>
</html>
