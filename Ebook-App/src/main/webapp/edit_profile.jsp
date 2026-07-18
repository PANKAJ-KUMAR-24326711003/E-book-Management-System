<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@page isELIgnored="false" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Edit Profile</title>
<%@include file="all_component/allCss.jsp" %>
<link rel="preconnect" href="https://fonts.googleapis.com">
<link href="https://fonts.googleapis.com/css2?family=Poppins:wght@600;700;800&family=Inter:wght@400;500;600&display=swap" rel="stylesheet">
<style>
.profile-page{
  --indigo:#4527A0;
  --violet:#7E57C2;
  --pink:#FF6F91;
  --gold:#FFC857;
  --lavender:#F3F0FF;
  background: var(--lavender);
  font-family:'Inter', sans-serif;
  padding-bottom:30px;
}
.profile-page .card{
  display:flex;
  flex-direction:row;
  border:none;
  border-radius:22px;
  overflow:hidden;
  box-shadow:0 20px 50px rgba(74,30,140,0.25);
}
.profile-page .profile-image-panel{
  flex:0 0 42%;
  background:linear-gradient(160deg, var(--indigo) 0%, var(--violet) 55%, var(--pink) 100%);
  display:flex;
  align-items:center;
  justify-content:center;
  padding:20px;
  position:relative;
  overflow:hidden;
}
.profile-page .profile-image-panel::before{
  content:"";
  position:absolute;
  width:220px; height:220px;
  background:rgba(255,255,255,0.08);
  border-radius:50%;
  top:-50px; left:-50px;
}
.profile-page .profile-image-panel::after{
  content:"";
  position:absolute;
  width:150px; height:150px;
  background:rgba(255,200,87,0.15);
  border-radius:50%;
  bottom:-40px; right:-30px;
}
.profile-page .profile-image-panel svg{
  width:100%;
  max-width:230px;
  position:relative;
  z-index:1;
}
.profile-page .profile-tagline{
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
.profile-page .card-body{
  flex:1;
  padding:40px 36px;
}
.profile-page .card-body h4{
  font-family:'Poppins', sans-serif;
  font-weight:700;
  color:var(--indigo) !important;
}
.profile-page .form-group label{
  color:#4a4a4a;
  font-weight:600;
  font-size:14px;
}
.profile-page .form-control{
  border:2px solid #e3d9f7;
  border-radius:10px;
  padding:10px 14px;
  transition:0.25s;
}
.profile-page .form-control:focus{
  border-color:var(--violet);
  box-shadow:0 0 0 3px rgba(126,87,194,0.18);
  outline:none;
}
.profile-page .btn-primary{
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
.profile-page .btn-primary:hover{
  filter:brightness(1.06);
  transform:translateY(-1px);
}
.profile-page .text-success{ color:#2e7d32 !important; font-weight:600; }
.profile-page .text-danger{ color:#d32f2f !important; font-weight:600; }
@media (max-width: 768px){
  .profile-page .profile-image-panel{ display:none; }
  .profile-page .card{ border-radius:16px; }
}
</style>
</head>
<body>
 <%@include file="all_component/navbar.jsp" %>

 <div class="profile-page">
 <div class="container">
<div class="row p-2">
<div class="col-md-8 offset-md-2">
<div class="card">
<div class="profile-image-panel">
  <div>
    <svg viewBox="0 0 280 240" xmlns="http://www.w3.org/2000/svg">
      <ellipse cx="140" cy="205" rx="105" ry="14" fill="rgba(0,0,0,0.12)"/>
      <circle cx="120" cy="90" r="55" fill="#ffffff"/>
      <circle cx="120" cy="72" r="22" fill="#7E57C2"/>
      <path d="M75 130 C75 105 95 95 120 95 C145 95 165 105 165 130 L165 142 C165 148 160 152 155 152 L85 152 C80 152 75 148 75 142 Z" fill="#7E57C2"/>
      <g transform="translate(160,140) rotate(45)">
        <rect x="0" y="0" width="14" height="58" rx="4" fill="#FFC857" stroke="#ffffff" stroke-width="2"/>
        <rect x="-3" y="52" width="20" height="14" rx="3" fill="#4527A0"/>
        <polygon points="0,0 14,0 7,-12" fill="#FF6F91"/>
      </g>
      <circle cx="45" cy="50" r="5" fill="#FFC857"/>
      <circle cx="240" cy="60" r="4" fill="#ffffff"/>
      <circle cx="230" cy="165" r="6" fill="#FFC857" opacity="0.8"/>
      <circle cx="35" cy="175" r="4" fill="#ffffff" opacity="0.8"/>
    </svg>
    <p class="profile-tagline">Keep your details fresh and up to date</p>
  </div>
</div>
<div class="card-body">
<h4 class="text-center text-primary p-2">Edit Profile</h4>

<c:if test="${not empty failedMsg }">
<h5 class="text-center text-danger">${failedMsg }</h5>
<c:remove var="failedMsg" scope="session"/>
</c:if>

<c:if test="${not empty succMsg }">
<h5 class="text-center text-success">${succMsg }</h5>
<c:remove var="succMsg" scope="session"/>
</c:if>


<form action="update_profile" method="post">
<input type="hidden" value="${userobj.id }" name="id">
<div class="form-group">
    <label for="exampleInputEmail1">Enter Full Name</label>
    <input type="text" class="form-control" id="exampleInputEmail1" aria-describedby="emailHelp" required="required" name="fname" value="${userobj.name }">

  </div>

  <div class="form-group">
    <label for="exampleInputEmail1">Email address</label>
    <input type="email" class="form-control" id="exampleInputEmail1" aria-describedby="emailHelp" required="required" name="email" value="${userobj.email }">

  </div>

  <div class="form-group">
    <label for="exampleInputEmail1">Phone No</label>
    <input type="number" class="form-control" id="exampleInputEmail1" aria-describedby="emailHelp" required="required" name="phno" value="${userobj.phno }">

  </div>

  <div class="form-group">
    <label for="exampleInputPassword1">Password</label>
    <input type="password" class="form-control" id="exampleInputPassword1" required="required" name="password">
  </div>

  <button type="submit" class="btn btn-primary">Update</button>
</form>

</div>
</div>
</div>
</div>
</div>
</div>

</body>
</html>
