<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>로그인 - 대철이제철</title>
<style>
    .login-box { width: 350px; margin: 0 auto; padding: 30px; border: 1px solid #ddd; border-radius: 8px; background: #fff; box-shadow: 0 2px 5px rgba(0,0,0,0.1); }
    .form-input { width: 100%; padding: 12px; margin-bottom: 10px; border: 1px solid #ccc; border-radius: 4px; box-sizing: border-box; }
    .btn-login { width: 100%; padding: 12px; background-color: #007bff; color: white; border: none; border-radius: 4px; cursor: pointer; font-size: 16px; font-weight: bold; }
    .btn-login:hover { background-color: #0069d9; }
    .error-msg { color: #dc3545; font-size: 0.9em; margin-top: 10px; text-align: center; font-weight: bold; }
    .logout-msg { color: #28a745; font-size: 0.9em; margin-top: 10px; text-align: center; font-weight: bold; }
    .link-area { text-align: center; margin-top: 15px; font-size: 0.9em; }
    .link-area a { text-decoration: none; color: #555; }
    .link-area a:hover { color: #007bff; text-decoration: underline; }
</style>
</head>
<body>

    <jsp:include page="../common/header.jsp" />

    <div class="container">
        <div style="text-align: center; margin-bottom: 30px;">
            <h2>로그인</h2>
            <p>서비스 이용을 위해 로그인이 필요합니다.</p>
        </div>
        
        <div class="login-box">
            <c:url value="/member/login" var="loginUrl"/>
            <form action="${loginUrl}" method="post">
                
                <input type="text" name="username" class="form-input" placeholder="아이디" required autofocus>
                <input type="password" name="password" class="form-input" placeholder="비밀번호" required>
                
                <button type="submit" class="btn-login">로그인</button>
            </form>
            
            <c:if test="${param.error != null}">
                <div class="error-msg">⚠️ 아이디 또는 비밀번호가 일치하지 않습니다.</div>
            </c:if>
            
            <c:if test="${param.logout != null}">
                <div class="logout-msg">✅ 로그아웃 되었습니다.</div>
            </c:if>
            
            <div class="link-area">
                아직 회원이 아니신가요? <a href="${pageContext.request.contextPath}/member/join">회원가입</a>
            </div>
        </div>
    </div>

    <jsp:include page="../common/footer.jsp" />

</body>
</html>