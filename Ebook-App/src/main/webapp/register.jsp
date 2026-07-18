<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

    <%@page isELIgnored="false" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Ebook: Register</title>
<%@include file="all_component/allCss.jsp" %>
<link rel="preconnect" href="https://fonts.googleapis.com">
<link href="https://fonts.googleapis.com/css2?family=Poppins:wght@600;700;800&family=Inter:wght@400;500;600&display=swap" rel="stylesheet">
<style>
.reg-page{
  --indigo:#4527A0;
  --violet:#7E57C2;
  --pink:#FF6F91;
  --gold:#FFC857;
  --lavender:#F3F0FF;
  background: var(--lavender);
  font-family:'Inter', sans-serif;
  padding:30px 15px;
}
.reg-page .auth-card{
  display:flex;
  width:100%;
  max-width:920px;
  margin:0 auto;
  background:#fff;
  border-radius:22px;
  overflow:hidden;
  box-shadow:0 20px 50px rgba(74,30,140,0.25);
}
.reg-page .auth-image-panel{
  flex:0 0 45%;
  background:linear-gradient(160deg, var(--indigo) 0%, var(--violet) 55%, var(--pink) 100%);
  display:flex;
  align-items:center;
  justify-content:center;
  padding:30px;
  position:relative;
  overflow:hidden;
}
.reg-page .auth-image-panel::before{
  content:"";
  position:absolute;
  width:260px; height:260px;
  background:rgba(255,255,255,0.08);
  border-radius:50%;
  top:-60px; left:-60px;
}
.reg-page .auth-image-panel::after{
  content:"";
  position:absolute;
  width:180px; height:180px;
  background:rgba(255,200,87,0.15);
  border-radius:50%;
  bottom:-50px; right:-40px;
}
.reg-page .auth-image-panel svg{
  width:100%;
  max-width:300px;
  position:relative;
  z-index:1;
}
.reg-page .auth-tagline{
  color:#fff;
  text-align:center;
  margin-top:18px;
  font-family:'Poppins', sans-serif;
  font-weight:600;
  font-size:16px;
  letter-spacing:0.3px;
  position:relative;
  z-index:1;
}
.reg-page .auth-form-panel{
  flex:1;
  padding:42px 40px;
}
.reg-page .auth-form-panel h4{
  font-family:'Poppins', sans-serif;
  font-weight:700;
  color:var(--indigo);
  margin-bottom:24px;
}
.reg-page .form-group label{
  color:#4a4a4a;
  font-weight:600;
  font-size:14px;
}
.reg-page .form-control{
  border:2px solid #e3d9f7;
  border-radius:10px;
  padding:10px 14px;
  transition:0.25s;
}
.reg-page .form-control:focus{
  border-color:var(--violet);
  box-shadow:0 0 0 3px rgba(126,87,194,0.18);
  outline:none;
}
.reg-page .form-control.is-invalid{
  border-color:var(--pink);
}
.reg-page .field-error{
  color:var(--pink);
  font-size:13px;
  font-weight:600;
  margin-top:4px;
  display:none;
}
.reg-page .form-check-label{
  color:#555;
}
.reg-page .btn-primary{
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
.reg-page .btn-primary:hover{
  filter:brightness(1.06);
  transform:translateY(-1px);
}
.reg-page .text-success{ color:#2e7d32 !important; font-weight:600; }
.reg-page .text-danger{ color:#d32f2f !important; font-weight:600; }
.reg-page .auth-switch{
  text-align:center;
  margin-top:16px;
  font-size:14px;
  color:#666;
}
.reg-page .auth-switch a{
  color:var(--violet);
  font-weight:700;
  text-decoration:none;
}
@media (max-width: 768px){
  .reg-page .auth-image-panel{ display:none; }
  .reg-page .auth-card{ border-radius:16px; }
}
</style>
</head>
<body>
<%@include file="all_component/navbar.jsp" %>

<div class="reg-page">
<div class="auth-wrapper">
  <div class="auth-card">

    <div class="auth-image-panel">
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
        <p class="auth-tagline">Your Ebooks, anywhere you go</p>
      </div>
    </div>

    <div class="auth-form-panel">
<h4 class="text-center">Registration Page </h4>

<c:if test="${not empty succMsg }">
<p class="text-center text-success">${succMsg }</p>
<c:remove var="succMsg" scope="session"/>
</c:if>

<c:if test="${not empty failedMsg }">
<p class="text-center text-danger">${failedMsg }</p>
<c:remove var="failedMsg" scope="session"/>
</c:if>



<!-- form bootstrap start -->

<form action="register" method="post" id="registerForm" novalidate>
<div class="form-group">
    <label for="exampleInputEmail1">Enter Full Name</label>
    <input type="text" class="form-control" id="exampleInputEmail1" aria-describedby="emailHelp" required="required" name="fname">

  </div>

  <div class="form-group">
    <label for="regEmail">Email address</label>
    <input type="email" class="form-control" id="regEmail" aria-describedby="emailHelp" required="required" name="email">
    <div class="field-error" id="regEmailError">Please enter a complete and valid email address.</div>
  </div>

  <div class="form-group">
    <label for="regPhone">Phone No</label>
    <input type="text" class="form-control" id="regPhone" aria-describedby="emailHelp" required="required" name="phno" maxlength="10">
    <div class="field-error" id="regPhoneError">Phone number must be exactly 10 digits.</div>
  </div>

  <div class="form-group">
    <label for="exampleInputPassword1">Password</label>
    <input type="password" class="form-control" id="exampleInputPassword1" required="required" name="password">
  </div>
  <div class="form-check">
    <input type="checkbox" class="form-check-input" name="check" id="exampleCheck1">
    <label class="form-check-label" for="exampleCheck1">Agree terms & Condition</label>
  </div>
  <button type="submit" class="btn btn-primary">Submit</button>
</form>

<div class="auth-switch">Already have an account? <a href="login.jsp">Log in</a></div>

<!-- form bootstrap end -->

    </div>
  </div>
</div>
</div>

<script>
(function(){
  var form = document.getElementById('registerForm');
  var emailInput = document.getElementById('regEmail');
  var phoneInput = document.getElementById('regPhone');
  var emailError = document.getElementById('regEmailError');
  var phoneError = document.getElementById('regPhoneError');

  // Complete email format: text@text.text (no trailing dot, requires a domain extension)
  var emailPattern = /^[^\s@]+@[^\s@]+\.[a-zA-Z]{2,}$/;
  // Exactly 10 digits, numbers only
  var phonePattern = /^[0-9]{10}$/;

  function validateEmail(){
    var value = emailInput.value.trim();
    if(emailPattern.test(value)){
      emailInput.classList.remove('is-invalid');
      emailError.style.display = 'none';
      return true;
    } else {
      emailInput.classList.add('is-invalid');
      emailError.style.display = 'block';
      return false;
    }
  }

  function validatePhone(){
    var value = phoneInput.value.trim();
    if(phonePattern.test(value)){
      phoneInput.classList.remove('is-invalid');
      phoneError.style.display = 'none';
      return true;
    } else {
      phoneInput.classList.add('is-invalid');
      phoneError.style.display = 'block';
      return false;
    }
  }

  // Only allow numeric input in phone field
  phoneInput.addEventListener('input', function(){
    phoneInput.value = phoneInput.value.replace(/[^0-9]/g, '').slice(0, 10);
  });

  emailInput.addEventListener('blur', validateEmail);
  phoneInput.addEventListener('blur', validatePhone);

  form.addEventListener('submit', function(e){
    var emailOk = validateEmail();
    var phoneOk = validatePhone();
    if(!emailOk || !phoneOk){
      e.preventDefault();
    }
  });
})();
</script>

<%@include file="all_component/footer.jsp" %>

</body>
</html>
