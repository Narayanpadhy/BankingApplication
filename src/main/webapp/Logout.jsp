<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
</head>
<body>
<center>
<%
     String expireSession=(String)request.getAttribute("msg");
%>
 <h4 style="color:'red'"><%=expireSession %></h4><br>
   <jsp:include page="index.jsp" />
</body>
</html>