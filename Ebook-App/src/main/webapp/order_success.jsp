 
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
<%@include file="all_component/allCss.jsp" %>
</head>
<body style="background-color: #f0f1f2;">
<%@include file="all_component/navbar.jsp" %>

<div class="container text-center mt-3">
<i class="fas fa-check-circle fa-5x text-success"></i>
<h1>Thank You</h1>
<h2>Your Order Successfully</h2>
<h5>With in 7 Days Your Product will be Delivered In your Address</h5>
<a href="index.jsp" class="btn btn-primary mt-3">Home</a>
<a href="order.jsp" class="btn btn-danger mt-3">View Order</a>
</div>

</body>
</html>


<%-- 
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Order Success</title>

<%@include file="all_component/allCss.jsp"%>

<style>
.success-box{
    margin-top:60px;
    padding:40px;
    background:#fff;
    border-radius:15px;
    box-shadow:0 4px 20px rgba(0,0,0,0.1);
}

.success-video{
    border-radius:12px;
}

.btn-custom{
    width:160px;
    font-weight:bold;
}
</style>

</head>
<body style="background-color:#f5f7fa;">

<%@include file="all_component/navbar.jsp"%>

<div class="container">
    <div class="row justify-content-center">
        <div class="col-md-8">

            <div class="success-box text-center">

                <!-- Success Animation Video -->
                <video class="success-video" width="220" autoplay muted loop>
                    <source src="img/Upload Complete.mp4" type="video/webm">
                    Your browser does not support video.
                </video>

                <h1 class="text-success mt-3 font-weight-bold">
                    Thank You
                </h1>

                <h2 class="text-dark">
                    Your Order Successfully Placed
                </h2>

                <h5 class="text-muted mt-3">
                    Within 7 Days Your Product will be Delivered to Your Address
                </h5>

                <div class="mt-4">
                    <a href="index.jsp" class="btn btn-primary btn-custom mr-3">
                        Home
                    </a>

                    <a href="order.jsp" class="btn btn-danger btn-custom">
                        View Order
                    </a>
                </div>

            </div>

        </div>
    </div>
</div>

</body>
</html>
--%>