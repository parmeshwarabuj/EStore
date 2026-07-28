<%@page import="Com.AdminBean.AdminBean"%>
<%@page import="Com.AdminBean.ProductBean"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>eStore | Edit Product</title>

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
    animation:bg 10s ease infinite;
}

@keyframes bg{
    0%{background-position:0% 50%;}
    50%{background-position:100% 50%;}
    100%{background-position:0% 50%;}
}

.card{
    width:450px;
    padding:35px;
    background:rgba(255,255,255,.12);
    backdrop-filter:blur(15px);
    border-radius:20px;
    box-shadow:0 15px 35px rgba(0,0,0,.4);
    text-align:center;
}

.card h1{
    color:white;
    margin-bottom:10px;
}

.card p{
    color:#00FFD5;
    margin-bottom:20px;
}

.input-box{
    margin:15px 0;
}

.input-box input{
    width:100%;
    padding:13px;
    border:none;
    outline:none;
    border-radius:10px;
    background:rgba(255,255,255,.18);
    color:white;
    font-size:16px;
}

.input-box input:focus{
    box-shadow:0 0 10px cyan;
}

button{
    width:100%;
    padding:14px;
    border:none;
    border-radius:30px;
    background:linear-gradient(45deg,#00C853,#64DD17);
    color:white;
    font-size:18px;
    cursor:pointer;
    transition:.3s;
}

button:hover{
    transform:translateY(-3px);
}

.links{
    margin-top:20px;
}

.links a{
    display:block;
    text-decoration:none;
    margin:10px 0;
    padding:12px;
    border-radius:25px;
    color:white;
    background:#2196F3;
}

.links a:hover{
    background:#1976D2;
}

</style>

</head>

<body>

<%
AdminBean ab=(AdminBean)session.getAttribute("adminbean");
ProductBean pb=(ProductBean)request.getAttribute("pbean");

if(pb==null){
%>

<div class="card">
<h1>❌ Product Not Found</h1>

<div class="links">
<a href="viewProducts">Back</a>
</div>

</div>

<%
return;
}
%>

<div class="card">

<h1>🛒 Edit Product</h1>

<p>
Welcome
<%= (ab!=null)?ab.getA_fname():"Admin" %>
</p>

<form action="pupdate" method="post">

<div class="input-box">
<input type="text"
name="pprice"
value="<%=pb.getPrice()%>"
placeholder="Product Price"
required>
</div>

<div class="input-box">
<input type="text"
name="pqty"
value="<%=pb.getQty()%>"
placeholder="Product Quantity"
required>
</div>

<input
type="hidden"
name="pcode"
value="<%=pb.getPcode()%>">

<button type="submit">
💾 Update Product
</button>

</form>

<div class="links">

<a href="viewProducts">
📦 View Products
</a>

<a href="AddProduct.html">
➕ Add Product
</a>

<a href="logoutp">
🚪 Logout
</a>

</div>

</div>

</body>
</html>