<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Logout Successful</title>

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
    background:linear-gradient(-45deg,#0f2027,#203a43,#2c5364,#1d2671,#11998e,#38ef7d);
    background-size:400% 400%;
    animation:gradient 12s ease infinite;
    overflow:auto;
    padding:40px;
}

@keyframes gradient{
    0%{background-position:0% 50%;}
    50%{background-position:100% 50%;}
    100%{background-position:0% 50%;}
}

.card{

    width:500px;
    max-width:95%;

    padding:35px;

    border-radius:20px;

    background:rgba(255,255,255,.15);

    backdrop-filter:blur(18px);

    border:1px solid rgba(255,255,255,.25);

    box-shadow:0 20px 45px rgba(0,0,0,.35);

    text-align:center;

    color:white;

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

    width:90px;
    height:90px;

    margin:auto;

    border-radius:50%;

    background:#2ecc71;

    color:white;

    font-size:50px;

    display:flex;

    justify-content:center;

    align-items:center;

    animation:bounce 1.5s infinite;
}

@keyframes bounce{

    0%,100%{
        transform:translateY(0);
    }

    50%{
        transform:translateY(-10px);
    }
}

h1{

    margin:20px 0 10px;

    font-size:32px;
}

p{

    margin-bottom:30px;

    color:#f1f1f1;

    font-size:16px;
}

.login-area{

    margin-top:20px;

    background:rgba(255,255,255,.08);

    padding:20px;

    border-radius:15px;
}
.btn{
    display:inline-block;
    padding:14px 35px;
    background:linear-gradient(45deg,#00C6FF,#0072FF);
    color:white;
    text-decoration:none;
    border-radius:30px;
    font-weight:600;
    transition:.4s;
}

.btn:hover{
    transform:translateY(-5px);
    box-shadow:0 10px 25px rgba(0,114,255,.5);
}

</style>

</head>
<body>

<div class="card">

    <div class="icon">✓</div>

    <h1>Logout Successful</h1>

    <p>You have been logged out successfully.<br>
    Please login again to continue.</p>

    <div class="login-area">
      <a href="CustomerLogin.html" class="btn">Login Again</a>
    </div>

</div>

</body>
</html>