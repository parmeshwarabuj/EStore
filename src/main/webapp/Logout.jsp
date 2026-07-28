<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%
    session.invalidate();
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>eStore | Logout</title>

<!-- Redirect to Home after 3 seconds -->
<meta http-equiv="refresh" content="3;url=index.html">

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

@keyframes bgMove{
    0%{background-position:0% 50%;}
    50%{background-position:100% 50%;}
    100%{background-position:0% 50%;}
}

body::before,
body::after{
    content:"";
    position:absolute;
    border-radius:50%;
    filter:blur(30px);
    animation:float 8s infinite alternate;
}

body::before{
    width:250px;
    height:250px;
    background:#00E5FF66;
    top:-70px;
    left:-70px;
}

body::after{
    width:280px;
    height:280px;
    background:#7F00FF55;
    bottom:-80px;
    right:-80px;
}

@keyframes float{
    from{transform:translateY(0);}
    to{transform:translateY(40px);}
}

.card{
    width:450px;
    padding:40px;
    text-align:center;
    border-radius:25px;
    background:rgba(255,255,255,.12);
    backdrop-filter:blur(18px);
    border:1px solid rgba(255,255,255,.2);
    box-shadow:0 20px 45px rgba(0,0,0,.4);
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

.icon{
    font-size:65px;
}

h1{
    color:#ffffff;
    margin:15px 0;
}

.msg{
    color:#00FF99;
    font-size:20px;
    margin-bottom:25px;
    animation:blink 1.5s infinite;
}

@keyframes blink{
    50%{
        opacity:.5;
    }
}

a{
    display:block;
    text-decoration:none;
    color:white;
    font-weight:600;
    padding:14px;
    border-radius:30px;
    background:linear-gradient(45deg,#2196F3,#00B0FF);
    transition:.4s;
}

a:hover{
    transform:translateY(-5px);
    box-shadow:0 10px 25px rgba(0,176,255,.5);
}

small{
    color:#ddd;
    display:block;
    margin-top:20px;
}

</style>

</head>

<body>

<div class="card">

<div class="icon">👋</div>

<h1>eStore Admin</h1>

<div class="msg">
✅ Logout Successful!
</div>

<a href="index.html">
🏠 Back to Home
</a>

<small>
Redirecting to Home in 3 seconds...
</small>

</div>

</body>
</html>