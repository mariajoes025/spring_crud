<%@page import="bookproject.model.Book"%>
<%@page import="java.util.List"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>



<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>All Books</title>
</head>
<body>
<table border="1">
<tr>
<th>ID</th>
<th>Title</th>
<th>Author</th>
<th>Price</th>
<th>Delete</th>
<th>Edit</th>
</tr>
<%
List<Book> list = (List<Book>) request.getAttribute("data");
if(list != null){
for(Book b : list){
%>
<tr>
<td><%=b.getId()%></td>
<td><%=b.getTitle()%></td>
<td><%=b.getAuthor()%></td>
<td><%=b.getPrice()%></td>
<td>
<a href="did?id=<%=b.getId()%>">Delete</a>
</td>
<td>
<a href="update.jsp?id=<%=b.getId()%>&title=<%=b.getTitle()%>&author=<%=b.getAuthor()%>&price=<%=b.getPrice()%>">Edit</a></td>
</tr>
<%
}
}
%>
</table>
</body>
</html>