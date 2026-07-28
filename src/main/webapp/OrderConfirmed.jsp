<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>eStore | Order Status</title>

<style>

@import url('https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700&display=swap');

*{
    margin:0;
    padding:0;
    box-sizing:border-box;
    font-family:'Poppins',sans-serif;
}

body{
    display:flex;
    justify-content:center;
    align-items:center;
    min-height:100vh;
    background:linear-gradient(-45deg,#0F2027,#203A43,#2C5364,#4E54C8);
    background-size:400% 400%;
    animation:bgAnimation 12s ease infinite;
    overflow:hidden;
}

@keyframes bgAnimation{
    0%{background-position:0% 50%;}
    50%{background-position:100% 50%;}
    100%{background-position:0% 50%;}
}

body::before,
body::after{
    content:"";
    position:absolute;
    border-radius:50%;
    filter:blur(35px);
    animation:float 8s infinite alternate;
}

body::before{
    width:260px;
    height:260px;
    background:#00E5FF66;
    top:-80px;
    left:-80px;
}

body::after{
    width:320px;
    height:320px;
    background:#7F00FF55;
    bottom:-90px;
    right:-90px;
}

@keyframes float{
    from{transform:translateY(0);}
    to{transform:translateY(40px);}
}

.container{
    width:500px;
    padding:40px;
    text-align:center;
    border-radius:25px;
    background:rgba(255,255,255,.12);
    backdrop-filter:blur(18px);
    border:1px solid rgba(255,255,255,.2);
    box-shadow:0 20px 40px rgba(0,0,0,.4);
    animation:popup .8s ease;
}

@keyframes popup{
    from{
        opacity:0;
        transform:translateY(60px) scale(.8);
    }
    to{
        opacity:1;
        transform:translateY(0) scale(1);
    }
}

.logo{
    font-size:65px;
    margin-bottom:15px;
}

h1{
    color:#fff;
    margin-bottom:25px;
}

.amount{
    color:#00FF99;
    font-size:28px;
    font-weight:bold;
    margin-bottom:15px;
}

.message{
    color:#ffffff;
    font-size:18px;
    margin-bottom:30px;
}

.btn{
    display:inline-block;
    padding:14px 30px;
    margin:10px;
    text-decoration:none;
    color:#fff;
    border-radius:30px;
    font-weight:600;
    transition:.4s;
}

.view{
    background:linear-gradient(45deg,#00C6FF,#0072FF);
}

.logout{
    background:linear-gradient(45deg,#FF416C,#FF4B2B);
}

.btn:hover{
    transform:translateY(-5px);
    box-shadow:0 10px 20px rgba(0,0,0,.4);
}

</style>

</head>

<body>

<div class="container">

<div class="logo">🎉</div>

<h1>Order Successful</h1>

<%
Double total=(Double)request.getAttribute("totalPrice");
String msg=(String)request.getAttribute("msg");
%>

<div class="amount">
₹ <%= total %>
</div>

<div class="message">
<%= msg %>
</div>

<a class="btn view" href="viecustp">🛍️ View Products</a>

<a class="btn logout" href="clogout">🚪 Logout</a>

</div>

</body>
</html>