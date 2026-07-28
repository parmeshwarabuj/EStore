<%@page import="java.util.ArrayList"%>
<%@page import="Com.AdminBean.ProductBean"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>eStore | View Products</title>

<style>

@import url('https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700&display=swap');

*{
    margin:0;
    padding:0;
    box-sizing:border-box;
    font-family:'Poppins',sans-serif;
}

body{
    background:linear-gradient(-45deg,#0F2027,#203A43,#2C5364,#4E54C8);
    background-size:400% 400%;
    animation:bg 10s ease infinite;
    min-height:100vh;
    padding:40px;
}

@keyframes bg{
    0%{background-position:0% 50%;}
    50%{background-position:100% 50%;}
    100%{background-position:0% 50%;}
}

.container{
    width:95%;
    max-width:1200px;
    margin:auto;
    background:rgba(255,255,255,.12);
    backdrop-filter:blur(15px);
    border-radius:20px;
    padding:30px;
    box-shadow:0 15px 35px rgba(0,0,0,.35);
    animation:show .8s ease;
}

@keyframes show{
    from{
        opacity:0;
        transform:translateY(40px);
    }
    to{
        opacity:1;
        transform:translateY(0);
    }
}

h1{
    color:white;
    text-align:center;
    margin-bottom:25px;
}

table{
    width:100%;
    border-collapse:collapse;
    overflow:hidden;
    border-radius:15px;
}

th{
    background:#00B0FF;
    color:white;
    padding:15px;
    font-size:17px;
}

td{
    background:rgba(255,255,255,.12);
    color:white;
    text-align:center;
    padding:14px;
}

tr:hover td{
    background:rgba(255,255,255,.22);
}

.btn{
    padding:8px 18px;
    color:white;
    text-decoration:none;
    border-radius:20px;
    font-size:14px;
    transition:.3s;
}

.edit{
    background:#00C853;
}

.delete{
    background:#F44336;
}

.edit:hover{
    background:#00E676;
}

.delete:hover{
    background:#FF1744;
}

.links{
    text-align:center;
    margin-top:25px;
}

.links a{
    display:inline-block;
    margin:10px;
    padding:12px 28px;
    text-decoration:none;
    color:white;
    border-radius:30px;
    background:linear-gradient(45deg,#2196F3,#00B0FF);
    transition:.3s;
}

.links a:hover{
    transform:translateY(-4px);
    box-shadow:0 8px 20px rgba(0,176,255,.5);
}

.empty{
    color:white;
    text-align:center;
    font-size:22px;
    margin:40px;
}

</style>

</head>

<body>

<div class="container">

<h1>🛒 eStore Product List</h1>

<%

ArrayList<ProductBean> al=(ArrayList<ProductBean>)session.getAttribute("productlist");

if(al==null || al.size()==0){

%>

<div class="empty">
📦 No Products Available
</div>

<%

}else{

%>

<table>

<tr>
<th>Code</th>
<th>Name</th>
<th>Company</th>
<th>Price</th>
<th>Quantity</th>
<th>Edit</th>
<th>Delete</th>
</tr>

<%

for(ProductBean pb:al){

%>

<tr>

<td><%=pb.getPcode()%></td>

<td><%=pb.getPname()%></td>

<td><%=pb.getPcompy()%></td>

<td>₹ <%=pb.getPrice()%></td>

<td><%=pb.getQty()%></td>

<td>

<a class="btn edit"
href="pedit?pcode=<%=pb.getPcode()%>">

✏ Edit

</a>

</td>

<td>

<a class="btn delete"
onclick="return confirm('Are you sure you want to delete this product?');"
href="pdelete?pcode=<%=pb.getPcode()%>">

🗑 Delete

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

<div class="links">

<a href="AddProduct.html">
➕ Add Product
</a>

<a href="AdminHome.jsp">
🏠 Dashboard
</a>

<a href="logoutp">
🚪 Logout
</a>

</div>

</div>

</body>
</html>