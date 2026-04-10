<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://www.springframework.org/security/tags" prefix="sec" %>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>

<script src="https://code.jquery.com/jquery-3.7.1.min.js"></script>

<style>
    body { font-family: 'Noto Sans KR', sans-serif; margin: 0; padding: 0; }
    
    /* 헤더 디자인 */
    .header { 
        background-color: #333; 
        color: white; 
        padding: 0 20px; 
        height: 60px; 
        line-height: 60px; 
        margin-bottom: 30px; /* 헤더 아래 여백 추가 */
    }
    .header a { color: white; text-decoration: none; margin-right: 15px; }
    .header a:hover { color: #ddd; }
    
    .logo { font-size: 1.5em; font-weight: bold; float: left; }
    .menu-right { float: right; }
    
    /* 버튼 스타일 (부트스트랩과 섞어 쓰기 위해 !important 사용 가능성 있음) */
    .btn-logout { 
        background: none; 
        border: 1px solid #777; 
        color: white; 
        padding: 5px 10px; 
        cursor: pointer; 
        border-radius: 4px; 
        font-size: 0.9rem;
    }
    .btn-logout:hover { background: #555; }
    
    /* 본문 컨테이너 (부트스트랩 container와 충돌 방지 및 중앙 정렬) */
    /* list.jsp의 container 클래스가 이 스타일의 영향을 받습니다. */
    .container { 
        max-width: 800px; /* width 고정 대신 max-width 사용 추천 */
        margin: 50px auto; 
        min-height: 600px; 
    }
    
    /* 링크 기본 스타일 제거 (부트스트랩 a 태그 간섭 최소화) */
    a { text-decoration: none; }
</style>

<div class="header">
    <a href="${pageContext.request.contextPath}/board/list" class="logo">🌱 대철이제철</a>
    
    <div class="menu-right">
        <sec:authorize access="isAnonymous()">
            <a href="${pageContext.request.contextPath}/member/login">로그인</a>
            <a href="${pageContext.request.contextPath}/member/join">회원가입</a>
        </sec:authorize>
        
        <sec:authorize access="isAuthenticated()">
            <sec:authorize access="hasRole('ROLE_ADMIN')">
                <a href="${pageContext.request.contextPath}/admin/member/list" style="color: #ff9999; font-weight:bold;">
                    👮‍♂️ 관리자
                </a>
            </sec:authorize>
        
            <span style="margin-right: 15px; color: #eee;">
                👋 <sec:authentication property="principal.username"/>님
            </span>
            
            <form action="${pageContext.request.contextPath}/member/logout" method="post" style="display:inline;">
                <button type="submit" class="btn-logout">로그아웃</button>
            </form>
        </sec:authorize>
    </div>
</div>