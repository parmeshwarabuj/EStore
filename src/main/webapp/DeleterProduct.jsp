<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>eStore | Status</title>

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
    animation:bgMove 12s ease infinite;
    overflow:hidden;
}

/* Animated Background */

@keyframes bgMove{
    0%{background-position:0% 50%;}
    50%{background-position:100% 50%;}
    100%{background-position:0% 50%;}
}

/* Floating Glow */

body::before,
body::after{
    content:"";
    position:absolute;
    width:260px;
    height:260px;
    border-radius:50%;
    filter:blur(35px);
    animation:float 8s infinite alternate;
}

body::before{
    background:#00E5FF66;
    top:-70px;
    left:-70px;
}

body::after{
    background:#7F00FF55;
    bottom:-80px;
    right:-80px;
}

@keyframes float{
    from{
        transform:translateY(0);
    }
    to{
        transform:translateY(40px);
    }
}

/* Card */

.card{
    width:450px;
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
    font-size:55px;
    margin-bottom:10px;
}

h1{
    color:white;
    margin-bottom:20px;
}

.message{
    color:#00FF99;
    font-size:20px;
    font-weight:600;
    margin-bottom:30px;
    animation:blink 2s infinite;
}

@keyframes blink{
    50%{
        opacity:.5;
    }
}

/* Buttons */

.btn{
    display:block;
    width:100%;
    padding:14px;
    margin:12px 0;
    text-decoration:none;
    color:white;
    font-size:17px;
    font-weight:600;
    border-radius:30px;
    transition:.4s;
}

.add{
    background:linear-gradient(45deg,#00C853,#64DD17);
}

.view{
    background:linear-gradient(45deg,#2196F3,#00B0FF);
}

.logout{
    background:linear-gradient(45deg,#FF512F,#DD2476);
}

.btn:hover{
    transform:translateY(-5px);
    box-shadow:0 12px 25px rgba(255,255,255,.2);
}

.footer{
    margin-top:20px;
    color:#ddd;
    font-size:14px;
}

</style>

</head>

<body>

<div class="card">

<div class="logo">🛍️</div>

<h1>eStore Admin</h1>

<div class="message">
<%
    String data=(String)request.getAttribute("data");
    if(data!=null){
        out.print("✅ " + data);
    }
%>
</div>

<a href="AddProduct.html" class="btn add">
➕ Add Product
</a>

<a href="viewProducts" class="btn view">
📦 View Products
</a>

<a href="logoutp" class="btn logout">
🚪 Logout
</a>

<div class="footer">
© 2026 eStore Management System
</div>

</div>

</body>
</html>