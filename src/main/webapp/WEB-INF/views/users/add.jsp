<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
<link rel="icon" type="image/ico" href="/img/favicon.ico" />
<link rel="stylesheet" href="/css/common.css" />

<style>
	table { width : 60% }
	td {
		padding : 10px;
		width : 200px;
		text-align : center;
		
		&:nth-of-type(1){
			width : 100px;
		}
	}
	
	td:nth-of-type(1){}
	
	input { width : 100%; height : 30px; }
	input[type="submit"] {
		width : 100px;
	}
</style>
</head>
<body>
  <main>
	<h2>회원 가입</h2>
	<form action="/Users/Add" method="POST">
	  <table>
	    <tr>
	      <td>아이디</td>
	      <td><input type="text" name="userid" maxlength="10" />
	      	  <input type="button" name = "idcheck" value = "중복확인">
	      </td>
	    </tr>
	    <tr>
	      <td>비밀번호</td>
	      <td><input type="password" name="passwd" /></td>	    
	    </tr>
	    <tr>
	      <td>비밀번호 확인</td>
	      <td><input type="password" name="passwd2" /></td>
	    </tr>
	    <tr>
	      <td>이름</td>
	      <td><input type="text" name="username" /></td>
	    </tr>
	    <tr>
	      <td>이메일</td>
	      <td><input type="text" name="email" /></td>
	    </tr>	
	    <tr>	      
	      <td colspan="2">
	      <input type="submit" value="등록" />
	      </td>
	    </tr>
	  </table>
	</form>
  </main>
  
  <script>
  	const formEl = document.querySelector("form");
  	
  	formEl.addEventListener('submit', function(e){
  		//alert('ok')
  		const inputEl1 = document.querySelector('[name="userid"]')
  		if( inputEl1.value.trim().length < 6 
  				|| inputEl1.value.trim() > 12){
  			alert('6~12 자 사이로 입력해주세요')
  			e.stopPropagation();
  			e.preventDefault();
  			inputEl1.focus();
  			return false;
  		}
  		
  		// 비밀번호
  		const inputEl2 = document.querySelector('[name="passwd"]')
  		if( inputEl2.value.trim() == '' ){
  			alert('비밀번호가 입력되지 않았습니다')
  			e.stopPropagation();
  			e.preventDefault();
  			inputEl2.focus();
  			return false;

  		}
  		const inputEl3 = document.querySelector('[name="passwd2"]')
  		if( inputEl3.value.trim() == '' ){
  			alert('비밀번호가 입력되지 않았습니다')
  			e.stopPropagation();
  			e.preventDefault();
  			inputEl3.focus();
  			return false;
  		}
  		
  		// 암호 == 암호확인
  		if( inputEl2.value != inputEl3.value ){
  			alert('암호가 일치하지않습니다')
  			e.stopPropagation();
  			e.preventDefault();
  			inputEl3.focus();
  			return false;
  		}
  		
  		const inputEl4 = document.querySelector('[name="username"]')
  		if( inputEl4.value.trim() == '' ){
  			alert('이름이 입력되지 않았습니다')
  			e.stopPropagation();
  			e.preventDefault();
  			inputEl4.focus();
  			return false;
  		}
  		
  		const inputEl5 = document.querySelector('[name="email"]')
  		if( inputEl5.value.trim() == '' ){
  			alert('이메일이 입력되지 않았습니다')
  			e.stopPropagation();
  			e.preventDefault();
  			inputEl5.focus();
  			return false;
  		}
  	})
  	

  
  	
  </script>	
</body>
</html>



