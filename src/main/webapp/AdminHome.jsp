<%@page import="Com.AdminBean.AdminBean"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>eStore | Admin Dashboard</title>

<style>

@import url('https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700&display=swap');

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
    background:linear-gradient(-45deg,#141E30,#243B55,#3A6073,#16222A);
    background-size:400% 400%;
    animation:gradient 10s ease infinite;
}

/* Animated Background */

@keyframes gradient{

0%{background-position:0% 50%;}

50%{background-position:100% 50%;}

100%{background-position:0% 50%;}

}

/* Floating Glow */

body::before,
body::after{

content:"";

position:absolute;

border-radius:50%;

filter:blur(25px);

animation:float 8s infinite alternate;

}

body::before{

width:250px;

height:250px;

background:#00c6ff66;

top:-70px;

left:-70px;

}

body::after{

width:280px;

height:280px;

background:#7f00ff55;

bottom:-80px;

right:-80px;

}

@keyframes float{

from{

transform:translateY(0px);

}

to{

transform:translateY(40px);

}

}

/* Dashboard */

.dashboard{

width:460px;

padding:40px;

border-radius:25px;

text-align:center;

background:rgba(255,255,255,.12);

backdrop-filter:blur(18px);

border:1px solid rgba(255,255,255,.2);

box-shadow:0 20px 40px rgba(0,0,0,.4);

animation:popup 1s;

}

@keyframes popup{

from{

opacity:0;

transform:translateY(60px) scale(.8);

}

to{

opacity:1;

transform:translateY(0px) scale(1);

}

}

.logo{

font-size:50px;

margin-bottom:10px;

}

h1{

color:white;

margin-bottom:8px;

}

h2{

color:#00ffd5;

font-size:22px;

margin-bottom:30px;

}

/* Menu Buttons */

.menu a{

display:block;

text-decoration:none;

margin:15px 0;

padding:15px;

border-radius:40px;

font-size:18px;

font-weight:600;

color:white;

transition:.4s;

}

/* Button Colors */

.add{

background:linear-gradient(45deg,#00c853,#64dd17);

}

.view{

background:linear-gradient(45deg,#2196f3,#00b0ff);

}

.logout{

background:linear-gradient(45deg,#ff512f,#dd2476);

}

.menu a:hover{

transform:translateY(-5px);

box-shadow:0 12px 25px rgba(255,255,255,.2);

letter-spacing:1px;

}

/* Footer */

.footer{

margin-top:25px;

color:#ddd;

font-size:14px;

}

</style>

</head>

<body>

<div class="dashboard">

<div class="logo">🛒</div>

<h1>eStore Admin Panel</h1>

<h2>

<%

AdminBean ab=(AdminBean)session.getAttribute("adminbean");

if(ab!=null){

out.print("Welcome Mr. "+ab.getA_fname());

}

%>

</h2>

<div class="menu">

<a href="AddProduct.html" class="add">
➕ Add Product
</a>

<a href="viewProducts" class="view">
📦 View Products
</a>

<a href="logoutp" class="logout">
🚪 Logout
</a>

</div>

<div class="footer">

© 2026 eStore Management System

</div>

</div>

</body>
</html>