<%@page import="java.util.ArrayList"%>
<%@page import="java.util.Iterator"%>
<%@page import="Com.AdminBean.ProductBean"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>eStore | Products</title>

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
    background:linear-gradient(-45deg,#0F2027,#203A43,#2C5364,#4E54C8);
    background-size:400% 400%;
    animation:bg 12s ease infinite;
}

@keyframes bg{
    0%{background-position:0% 50%;}
    50%{background-position:100% 50%;}
    100%{background-position:0% 50%;}
}

.container{
    width:90%;
    max-width:1100px;
    background:rgba(255,255,255,.12);
    backdrop-filter:blur(18px);
    border-radius:20px;
    padding:30px;
    box-shadow:0 20px 40px rgba(0,0,0,.4);
    animation:popup .8s ease;
}

@keyframes popup{
    from{
        opacity:0;
        transform:translateY(50px);
    }
    to{
        opacity:1;
        transform:translateY(0);
    }
}

h1{
    text-align:center;
    color:white;
    margin-bottom:25px;
}

table{
    width:100%;
    border-collapse:collapse;
    overflow:hidden;
    border-radius:15px;
}

th{
    background:#0072FF;
    color:white;
    padding:15px;
}

td{
    padding:14px;
    text-align:center;
    color:white;
    background:rgba(255,255,255,.08);
}

tr:hover td{
    background:rgba(255,255,255,.18);
}

.buy{
    padding:8px 18px;
    background:#00C853;
    color:white;
    text-decoration:none;
    border-radius:20px;
    transition:.3s;
}

.buy:hover{
    background:#00E676;
}

.logout{
    display:inline-block;
    margin-top:25px;
    padding:12px 28px;
    background:#ff1744;
    color:white;
    text-decoration:none;
    border-radius:30px;
    transition:.3s;
}

.logout:hover{
    background:#ff4569;
}

.msg{
    color:white;
    font-size:22px;
    text-align:center;
}

</style>

</head>

<body>

<div class="container">

<h1>🛍️ Available Products</h1>

<%

ArrayList<ProductBean> al=(ArrayList<ProductBean>)request.getAttribute("productlist");

if(al==null || al.size()==0)
{
%>

<div class="msg">
No Products Available
</div>

<%
}
else
{
%>

<table>

<tr>
<th>Code</th>
<th>Name</th>
<th>Company</th>
<th>Price</th>
<th>Quantity</th>
<th>Action</th>
</tr>

<%

Iterator<ProductBean> it=al.iterator();

while(it.hasNext())
{
ProductBean pb=it.next();

%>

<tr>

<td><%=pb.getPcode()%></td>

<td><%=pb.getPname()%></td>

<td><%=pb.getPcompy()%></td>

<td>₹ <%=pb.getPrice()%></td>

<td><%=pb.getQty()%></td>

<td>
<a class="buy" href="buypr?pcode=<%=pb.getPcode()%>">
🛒 Buy
</a>
</td>

</tr>

<%
}
%>

</table>

<%
}
%>

<center>
<a class="logout" href="clogout">
Logout
</a>
</center>

</div>

</body>
</html>