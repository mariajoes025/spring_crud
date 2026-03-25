<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Update Book</title>

<style>

body{
    margin:0;
    height:100vh;
    display:flex;
    justify-content:center;
    align-items:center;
    font-family: 'Segoe UI', sans-serif;
    background: linear-gradient(135deg,#667eea,#764ba2,#ff6a88);
}

h2{
    text-align:center;
    color:white;
    margin-bottom:25px;
    letter-spacing:1px;
}

form{
    background: rgba(255,255,255,0.15);
    backdrop-filter: blur(10px);
    padding:40px;
    border-radius:15px;
    box-shadow:0 15px 35px rgba(0,0,0,0.3);
    width:320px;
}

input{
    width:100%;
    padding:12px;
    border:none;
    border-radius:8px;
    margin-top:5px;
    background:rgba(255,255,255,0.9);
    font-size:14px;
    transition:0.3s;
}

input:focus{
    outline:none;
    transform:scale(1.03);
    box-shadow:0 0 8px rgba(0,0,0,0.2);
}

button{
    width:100%;
    padding:12px;
    border:none;
    border-radius:8px;
    font-size:16px;
    color:white;
    cursor:pointer;
    background: linear-gradient(45deg,#ff512f,#dd2476);
    transition:0.3s;
}

button:hover{
    transform:translateY(-3px);
    box-shadow:0 10px 20px rgba(0,0,0,0.3);
}

</style>

</head>
<body>
<h2>Update Book</h2>
<form action="update">
<input type="hidden" name="id" value="<%=request.getParameter("id")%>">
<input type="text" name="title" value="<%=request.getParameter("title")%>"><br><br>
<input type="text" name="author" value="<%=request.getParameter("author")%>"><br><br>
<input type="number" name="price" value="<%=request.getParameter("price")%>"><br><br>
<button type="submit">Update</button>
</form>
</body>
</html>