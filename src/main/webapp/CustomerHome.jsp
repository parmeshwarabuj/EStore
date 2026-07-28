<%@page import="Com.AdminBean.CustomerBean"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Customer Home</title>

<link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700&display=swap" rel="stylesheet">

<style>

*{
    margin:0;
    padding:0;
    box-sizing:border-box;
    font-family:'Poppins',sans-serif;
}

body{
    min-height:100vh;
    display:flex;
    justify-content:center;
    align-items:center;
    overflow:hidden;
    background:linear-gradient(-45deg,#141E30,#243B55,#1CB5E0,#000046,#4A00E0);
    background-size:400% 400%;
    animation:bg 12s ease infinite;
}

@keyframes bg{
    0%{background-position:0% 50%;}
    50%{background-position:100% 50%;}
    100%{background-position:0% 50%;}
}

/* Floating Circles */

body::before{
    content:"";
    position:absolute;
    width:280px;
    height:280px;
    background:rgba(255,255,255,.15);
    border-radius:50%;
    top:-80px;
    left:-80px;
    animation:float1 8s infinite alternate;
}

body::after{
    content:"";
    position:absolute;
    width:220px;
    height:220px;
    background:rgba(255,255,255,.12);
    border-radius:50%;
    right:-60px;
    bottom:-60px;
    animation:float2 7s infinite alternate;
}

@keyframes float1{
    from{transform:translateY(0);}
    to{transform:translateY(70px);}
}

@keyframes float2{
    from{transform:translateY(0);}
    to{transform:translateY(-70px);}
}

/* Card */

.card{

    width:500px;
    max-width:90%;

    padding:40px;

    text-align:center;

    background:rgba(255,255,255,.15);

    backdrop-filter:blur(18px);

    border:1px solid rgba(255,255,255,.2);

    border-radius:25px;

    color:white;

    box-shadow:0 20px 45px rgba(0,0,0,.35);

    animation:popup .8s ease;
}

@keyframes popup{

    from{
        opacity:0;
        transform:translateY(80px) scale(.8);
    }

    to{
        opacity:1;
        transform:translateY(0) scale(1);
    }
}

h1{
    font-size:32px;
    margin-bottom:10px;
}

.msg{

    font-size:18px;

    color:#ffe082;

    margin-bottom:15px;
}

.welcome{

    font-size:22px;

    margin-bottom:35px;

    font-weight:600;
}

/* Buttons */

a{

    display:block;

    width:260px;

    margin:15px auto;

    padding:14px;

    text-decoration:none;

    color:white;

    font-size:18px;

    font-weight:600;

    border-radius:50px;

    transition:.4s;

    background:linear-gradient(45deg,#00c6ff,#0072ff);
}

a:hover{

    transform:translateY(-4px);

    letter-spacing:1px;

    box-shadow:0 12px 25px rgba(0,0,0,.4);
}

.logout{

    background:linear-gradient(45deg,#ff416c,#ff4b2b);
}

</style>

</head>

<body>

<%
String msg=(String)request.getAttribute("msg");

CustomerBean cb=(CustomerBean)session.getAttribute("cb");
%>

<div class="card">

<h1>🛍 Customer Dashboard</h1>

<%
if(msg!=null){
%>
<div class="msg"><%=msg%></div>
<%
}
%>

<div class="welcome">
Welcome,
<b><%=cb.getFname()%></b> 👋
</div>

<a href="viecustp">🛒 View Products</a>

<a href="clogout" class="logout">🚪 Logout</a>

</div>

</body>
</html>	