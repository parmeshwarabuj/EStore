<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>eStore | Product Status</title>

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
    background:linear-gradient(-45deg,#0f2027,#203a43,#2c5364,#4e54c8);
    background-size:400% 400%;
    animation:bgMove 10s ease infinite;
    overflow:hidden;
}

/* Background Animation */

@keyframes bgMove{
    0%{
        background-position:0% 50%;
    }
    50%{
        background-position:100% 50%;
    }
    100%{
        background-position:0% 50%;
    }
}

/* Floating Circles */

body::before,
body::after{
    content:"";
    position:absolute;
    border-radius:50%;
    filter:blur(20px);
    animation:float 8s infinite alternate;
}

body::before{
    width:280px;
    height:280px;
    background:#00e5ff55;
    top:-80px;
    left:-80px;
}

body::after{
    width:250px;
    height:250px;
    background:#ff00ff44;
    bottom:-70px;
    right:-70px;
}

@keyframes float{
    from{
        transform:translateY(0px);
    }
    to{
        transform:translateY(40px);
    }
}

/* Card */

.card{

    width:420px;
    padding:40px;
    text-align:center;

    background:rgba(255,255,255,.12);

    border:1px solid rgba(255,255,255,.2);

    backdrop-filter:blur(15px);

    border-radius:25px;

    box-shadow:0 15px 40px rgba(0,0,0,.35);

    animation:popup 1s ease;

}

@keyframes popup{

from{
opacity:0;
transform:translateY(50px) scale(.8);
}

to{
opacity:1;
transform:translateY(0px) scale(1);
}

}

h1{

color:white;
margin-bottom:20px;

}

.message{

font-size:20px;
color:#00ff95;
font-weight:600;
margin-bottom:30px;

animation:blink 2s infinite;

}

@keyframes blink{

50%{
opacity:.6;
}

}

/* Buttons */

.btn{

display:block;

width:100%;

margin:12px 0;

padding:14px;

text-decoration:none;

border-radius:30px;

font-size:17px;

font-weight:600;

color:white;

background:linear-gradient(45deg,#00c6ff,#0072ff);

transition:.4s;

}

.btn:hover{

transform:translateY(-4px);

box-shadow:0 10px 25px rgba(0,114,255,.6);

}

.logout{

background:linear-gradient(45deg,#ff512f,#dd2476);

}

.logout:hover{

box-shadow:0 10px 25px rgba(255,82,82,.6);

}

</style>

</head>

<body>

<div class="card">

<h1>🛍️ eStore Admin</h1>

<div class="message">

<%
String data=(String)request.getAttribute("msg");
if(data!=null){
    out.print("✅ "+data);
}
%>

</div>

<a href="AddProduct.html" class="btn">➕ Add Product</a>

<a href="viewProducts" class="btn">📦 View Products</a>

<a href="logoutp" class="btn logout">🚪 Logout</a>

</div>

</body>
</html>