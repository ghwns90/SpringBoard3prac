<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
  <%@taglib  prefix="c"  uri="http://java.sun.com/jsp/jstl/core"     %>     
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
<link rel="icon" type="image/ico" href="/img/favicon.ico" />
<link rel="stylesheet" href="/css/common.css" />
<style>

	
	
</style>
</head>
<body>
  <main>
	<h2>메뉴 목록</h2>
	<table>
	
	  <tr>
	    <td>아이디</td>
	    <td>이름</td>
	    <td>이메일</td>
	    <td>포인트</td>
	    <td>가입일</td>
	   
	  </tr>
	  
	  <tr>
	    <td colspan="7">
	      <a href="/Users/AddForm">유저 추가</a>
	    </td>
	  </tr>
	
	  <c:forEach  var="user" items = "${userList}" >
	  <tr>
	    <td>${ user.userid   }</td>
	    <td>${ user.username }</td>
	    <td>${ user.email    }</td>	   
	    <td>${ user.upoint   }</td>
	    <td>${ user.indate   }</td>
	    	   
	    <td><a href="/Users/Delete?userid=${user.userid}">삭제</a></td>
	    <td><a href="/Users/UpdateForm?userid=${user.userid }">수정</a></td>
	    
	  </tr>
	  </c:forEach>
	  
	</table>
  </main>	
</body>
</html>




