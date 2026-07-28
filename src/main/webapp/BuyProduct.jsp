<%@page import="Com.AdminBean.ProductBean"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%
ProductBean pb = (ProductBean)request.getAttribute("bpb");
String msg = (String)request.getAttribute("msg");
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Buy Product</title>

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
    background:linear-gradient(-45deg,#0f2027,#203a43,#2c5364,#1d2671,#c33764);
    background-size:400% 400%;
    animation:bgMove 12s ease infinite;
}

@keyframes bgMove{
    0%{background-position:0% 50%;}
    50%{background-position:100% 50%;}
    100%{background-position:0% 50%;}
}

body::before{
    content:"";
    position:absolute;
    width:300px;
    height:300px;
    border-radius:50%;
    background:rgba(255,255,255,.18);
    top:-80px;
    left:-80px;
    animation:float1 8s infinite alternate;
}

body::after{
    content:"";
    position:absolute;
    width:250px;
    height:250px;
    border-radius:50%;
    background:rgba(255,255,255,.15);
    bottom:-80px;
    right:-60px;
    animation:float2 7s infinite alternate;
}

@keyframes float1{
    from{
        transform:translateY(0) rotate(0deg);
    }
    to{
        transform:translateY(60px) rotate(180deg);
    }
}

@keyframes float2{
    from{
        transform:translateY(0);
    }
    to{
        transform:translateY(-70px);
    }
}

.container{
    width:430px;
    padding:35px;
    border-radius:25px;
    background:rgba(255,255,255,.15);
    backdrop-filter:blur(18px);
    border:1px solid rgba(255,255,255,.25);
    box-shadow:0 15px 40px rgba(0,0,0,.35);
    color:white;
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

h2{
    text-align:center;
    margin-bottom:20px;
    font-size:30px;
}

.error{
    background:#ff4d4d;
    color:white;
    padding:10px;
    border-radius:8px;
    margin-bottom:15px;
    text-align:center;
    font-weight:bold;
}

label{
    display:block;
    margin-top:16px;
    margin-bottom:6px;
    font-weight:600;
}

input[type=text]{
    width:100%;
    padding:13px;
    border:none;
    outline:none;
    border-radius:12px;
    background:rgba(255,255,255,.25);
    color:white;
    font-size:15px;
    transition:.35s;
}

input::placeholder{
    color:white;
}

input:focus{
    background:rgba(255,255,255,.35);
    transform:scale(1.03);
}

input[readonly]{
    background:rgba(255,255,255,.18);
    cursor:not-allowed;
}

input[type=submit]{
    width:100%;
    margin-top:30px;
    padding:14px;
    border:none;
    border-radius:50px;
    background:linear-gradient(45deg,#00dbde,#fc00ff);
    color:white;
    font-size:18px;
    font-weight:bold;
    cursor:pointer;
    transition:.4s;
}

input[type=submit]:hover{
    transform:translateY(-4px);
    box-shadow:0 10px 25px rgba(0,0,0,.35);
}

</style>

<script>

function validateQty()
{
    var available = parseInt(document.getElementById("avqty").value);
    var required = parseInt(document.getElementById("reqqty").value);

    if(isNaN(required) || required<=0)
    {
        alert("Please enter a valid quantity.");
        return false;
    }

    if(required > available)
    {
        alert("Required Quantity should not exceed Available Quantity.");
        return false;
    }

    return true;
}

</script>

</head>

<body>

<div class="container">

<h2>🛒 Buy Product</h2>

<%
if(msg!=null)
{
%>

<div class="error">
<%=msg %>
</div>

<%
}
%>

<form action="buyProduct" method="post" onsubmit="return validateQty();">

<label>Product Code</label>
<input type="text" name="pcode"
value="<%=pb.getPcode()%>" readonly>

<label>Product Name</label>
<input type="text"
value="<%=pb.getPname()%>" readonly>

<label>Company</label>
<input type="text"
value="<%=pb.getPcompy()%>" readonly>

<label>Price (₹)</label>
<input type="text" name="cpprice"
value="<%=pb.getPrice()%>" readonly>

<label>Available Quantity</label>
<input type="text" id="avqty" name="avqty"
value="<%=pb.getQty()%>" readonly>

<label>Required Quantity</label>
<input type="text" id="reqqty" name="reqnod"
placeholder="Enter quantity" required>

<input type="submit" value="Buy Now">

</form>

</div>

</body>
</html>