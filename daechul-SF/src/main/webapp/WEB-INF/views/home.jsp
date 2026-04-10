<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://www.springframework.org/security/tags" prefix="sec" %> 

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>대철이제철 - 메인</title>
<style>
    /* 메인 페이지 전용 스타일 */
    .hero-section { text-align: center; padding: 80px 0; }
    .hero-title { font-size: 2.5em; color: #333; margin-bottom: 20px; font-weight: bold; }
    .hero-desc { color: #666; font-size: 1.2em; margin-bottom: 40px; }
    
    .btn-action { display: inline-block; padding: 15px 30px; margin: 10px; text-decoration: none; color: white; border-radius: 5px; font-size: 18px; transition: 0.3s; }
    .btn-login { background-color: #008CBA; }
    .btn-join { background-color: #28a745; }
    .btn-board { background-color: #fd7e14; }
    
    .btn-action:hover { opacity: 0.9; transform: translateY(-2px); }
</style>
</head>
<body>

    <jsp:include page="common/header.jsp" />

    <div class="container">
        <div class="hero-section">
            <h1 class="hero-title"> 대철이제철 게시판 프로젝트</h1>
            <p class="hero-desc">
                누구나 자유롭게 글을 쓰고 소통하는 공간입니다.<br>
                지금 바로 시작해보세요!
            </p>
            
            <div style="margin-top: 30px;">
                <sec:authorize access="isAnonymous()">
                    <a href="${pageContext.request.contextPath}/member/login" class="btn-action btn-login">로그인</a>
                    <a href="${pageContext.request.contextPath}/member/join" class="btn-action btn-join">회원가입</a>
                </sec:authorize>
                
                <sec:authorize access="isAuthenticated()">
                    <p style="font-size: 1.2em; color: #333; margin-bottom: 20px;">
                        환영합니다, <strong><sec:authentication property="principal.username"/></strong>님!
                    </p>
                    <a href="${pageContext.request.contextPath}/board/list" class="btn-action btn-board">게시판 입장하기</a>
                </sec:authorize>
            </div>
        </div>
    </div>

    <jsp:include page="common/footer.jsp" />

</body>
</html>