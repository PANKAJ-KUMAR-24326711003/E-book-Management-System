<%@page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
    <%@page isELIgnored="false" %>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Ebook: Login</title>
<%@include file="all_component/allCss.jsp" %>
<link rel="preconnect" href="https://fonts.googleapis.com">
<link href="https://fonts.googleapis.com/css2?family=Poppins:wght@600;700;800&family=Inter:wght@400;500;600&display=swap" rel="stylesheet">
<style>
.login-page{
  --indigo:#4527A0;
  --violet:#7E57C2;
  --pink:#FF6F91;
  --gold:#FFC857;
  --lavender:#F3F0FF;
  background: var(--lavender);
  font-family:'Inter', sans-serif;
  padding-bottom:30px;
}
.login-page .card{
  display:flex;
  flex-direction:row;
  border:none;
  border-radius:22px;
  overflow:hidden;
  box-shadow:0 20px 50px rgba(74,30,140,0.25);
}
.login-page .login-image-panel{
  flex:0 0 42%;
  background:linear-gradient(160deg, var(--indigo) 0%, var(--violet) 55%, var(--pink) 100%);
  display:flex;
  align-items:center;
  justify-content:center;
  padding:20px;
  position:relative;
  overflow:hidden;
}
.login-page .login-image-panel::before{
  content:"";
  position:absolute;
  width:220px; height:220px;
  background:rgba(255,255,255,0.08);
  border-radius:50%;
  top:-50px; left:-50px;
}
.login-page .login-image-panel::after{
  content:"";
  position:absolute;
  width:150px; height:150px;
  background:rgba(255,200,87,0.15);
  border-radius:50%;
  bottom:-40px; right:-30px;
}
.login-page .login-image-panel svg{
  width:100%;
  max-width:230px;
  position:relative;
  z-index:1;
}
.login-page .login-tagline{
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
.login-page .card-body{
  flex:1;
  padding:40px 36px;
}
.login-page .card-body h3{
  font-family:'Poppins', sans-serif;
  font-weight:700;
  color:var(--indigo);
}
.login-page .form-group label{
  color:#4a4a4a;
  font-weight:600;
  font-size:14px;
}
.login-page .form-control{
  border:2px solid #e3d9f7;
  border-radius:10px;
  padding:10px 14px;
  transition:0.25s;
}
.login-page .form-control:focus{
  border-color:var(--violet);
  box-shadow:0 0 0 3px rgba(126,87,194,0.18);
  outline:none;
}
.login-page .btn-primary{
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
.login-page .btn-primary:hover{
  filter:brightness(1.06);
  transform:translateY(-1px);
}
.login-page .text-success{ color:#2e7d32 !important; font-weight:600; }
.login-page .text-danger{ color:#d32f2f !important; font-weight:600; }
.login-page a{
  color:var(--violet);
  font-weight:700;
  text-decoration:none;
}
@media (max-width: 768px){
  .login-page .login-image-panel{ display:none; }
  .login-page .card{ border-radius:16px; }
}
</style>
</head>
<body>
<%@include file="all_component/navbar.jsp" %>
<div class="login-page">
<div class="container">
<div class="row mt-2">
<div class="col-md-8 offset-md-2">
<div class="card">
<div class="login-image-panel">
  <div>
    <svg viewBox="0 0 280 240" xmlns="http://www.w3.org/2000/svg">
      <ellipse cx="140" cy="205" rx="105" ry="14" fill="rgba(0,0,0,0.12)"/>
      <rect x="55" y="150" width="170" height="16" rx="3" fill="#FFC857"/>
      <rect x="65" y="134" width="150" height="16" rx="3" fill="#FF6F91"/>
      <rect x="50" y="118" width="180" height="16" rx="3" fill="#ffffff"/>
      <g>
        <path d="M70 60 C70 50 80 46 100 46 C115 46 125 50 130 56 L130 150 C125 144 115 140 100 140 C80 140 70 144 70 154 Z" fill="#ffffff"/>
        <path d="M210 60 C210 50 200 46 180 46 C165 46 155 50 150 56 L150 150 C155 144 165 140 180 140 C200 140 210 144 210 154 Z" fill="#ffffff"/>
        <line x1="140" y1="50" x2="140" y2="150" stroke="#e3d9f7" stroke-width="3"/>
        <line x1="82" y1="70" x2="120" y2="65" stroke="#7E57C2" stroke-width="3" stroke-linecap="round"/>
        <line x1="82" y1="84" x2="120" y2="79" stroke="#7E57C2" stroke-width="3" stroke-linecap="round" opacity="0.7"/>
        <line x1="82" y1="98" x2="115" y2="94" stroke="#7E57C2" stroke-width="3" stroke-linecap="round" opacity="0.5"/>
        <line x1="160" y1="65" x2="198" y2="70" stroke="#FF6F91" stroke-width="3" stroke-linecap="round"/>
        <line x1="160" y1="79" x2="198" y2="84" stroke="#FF6F91" stroke-width="3" stroke-linecap="round" opacity="0.7"/>
        <line x1="165" y1="94" x2="198" y2="98" stroke="#FF6F91" stroke-width="3" stroke-linecap="round" opacity="0.5"/>
      </g>
      <circle cx="40" cy="40" r="5" fill="#FFC857"/>
      <circle cx="245" cy="55" r="4" fill="#ffffff"/>
      <circle cx="230" cy="160" r="6" fill="#FFC857" opacity="0.8"/>
      <circle cx="35" cy="170" r="4" fill="#ffffff" opacity="0.8"/>
    </svg>
    <p class="login-tagline">Login Page</p>
  </div>
</div>
<div class="card-body">
<h3 class="text-center">Login</h3>

<c:if test="${not empty failedMsg }">
<h5 class="text-center text-danger">${failedMsg }</h5>
<c:remove var="failedMsg" scope="session"/>
</c:if>

<c:if test="${not empty succMsg }">
<h5 class="text-center text-success">${succMsg }</h5>
<c:remove var="succMsg" scope="session"/>
</c:if>

<!-- bootstrap login form start -->

<form action="login" method="post">
  <div class="form-group">
    <label for="exampleInputEmail1">Email address</label>
    <input type="email" class="form-control" id="exampleInputEmail1" aria-describedby="emailHelp" required="required" name="email">

  </div>
  <div class="form-group">
    <label for="exampleInputPassword1">Password</label>
    <input type="password" class="form-control" id="exampleInputPassword1" required="required" name="password">
  </div>

  <div class="text-center">
  <button type="submit" class="btn btn-primary">Login</button><br>
  <a href="register.jsp">Create Account</a>
  </div>
</form>

<!-- bootstrap login form start -->
</div>
</div>
</div>
</div>
</div>
</div>
</body>
</html>
