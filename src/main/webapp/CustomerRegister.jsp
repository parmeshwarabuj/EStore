<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Customer Registration Status</title>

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

/* Glow */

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
    width:300px;
    height:300px;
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
    text-align:center;
    padding:40px;
    border-radius:25px;
    background:rgba(255,255,255,.12);
    backdrop-filter:blur(18px);
    border:1px solid rgba(255,255,255,.25);
    box-shadow:0 20px 40px rgba(0,0,0,.45);
    animation:popup .8s ease;
}

@keyframes popup{
    from{
        opacity:0;
        transform:translateY(50px) scale(.8);
    }
    to{
        opacity:1;
        transform:translateY(0) scale(1);
    }
}

.logo{
    font-size:60px;
    margin-bottom:10px;
}

h1{
    color:#fff;
    margin-bottom:20px;
}

.msg{
    color:#00FF99;
    font-size:22px;
    font-weight:bold;
    margin-bottom:25px;
}

.login-box{
    margin-top:20px;
}

</style>

</head>

<body>

<div class="container">

<div class="logo">✅</div>

<h1>Customer Registration</h1>

<div class="msg">
<%
String data=(String)request.getAttribute("msg");

if(data!=null)
{
    out.println(data);
}
else
{
    out.println("Registration Completed.");
}
%>
</div>

<div class="login-box">

<%@ include file="CustomerLogin.html" %>

</div>

</div>

</body>
</html>