<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://www.springframework.org/security/tags" prefix="sec" %>

<!DOCTYPE html>
<html lang="ko">
<head>
<meta charset="UTF-8">
<title>관리자 메인 - 대철이제철</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
<style>
    html, body { height: 100%; margin: 0; }
    .navbar-custom { background-color: #212529; min-height: 60px; } /* 진한 검정 */
    .main-wrapper { display: flex; min-height: calc(100vh - 60px); }
    .sidebar { width: 250px; flex-shrink: 0; background-color: #f8f9fa; border-right: 1px solid #dee2e6; }
    .content { flex-grow: 1; padding: 30px; background-color: #fff; }
    
    /* 링크 스타일 통일 */
    .sidebar .list-group-item.active {
        background-color: #212529; border-color: #212529;
    }
</style>
</head>
<body>

    <nav class="navbar navbar-expand-lg navbar-dark navbar-custom px-4">
        <a class="navbar-brand fw-bold" href="${pageContext.request.contextPath}/admin/main">대철이제철 관리자</a>
        
        <div class="collapse navbar-collapse">
            <ul class="navbar-nav me-auto">
                <li class="nav-item">
                    <a class="nav-link active" href="${pageContext.request.contextPath}/admin/main">대시보드</a>
                </li>
                <li class="nav-item">
                    <a class="nav-link" href="${pageContext.request.contextPath}/admin/member/list">회원 관리</a>
                </li>
                <li class="nav-item">
                    <a class="nav-link" href="${pageContext.request.contextPath}/board/list" target="_blank">게시판 바로가기 ↗</a>
                </li>
            </ul>
            
            <span class="navbar-text text-light small">
                접속자: <strong><sec:authentication property="principal.username"/></strong> 님 |
                <form action="${pageContext.request.contextPath}/member/logout" method="post" style="display:inline;">
                    <button type="submit" class="btn btn-link text-secondary text-decoration-none p-0 border-0 ms-1" style="font-size: 0.9em;">로그아웃</button>
                </form>
            </span>
        </div>
    </nav>

    <div class="main-wrapper">
        <div class="sidebar py-3">
            <div class="list-group list-group-flush">
                <a href="${pageContext.request.contextPath}/admin/main" class="list-group-item list-group-item-action active">
                    📊 대시보드
                </a>
                <a href="${pageContext.request.contextPath}/admin/member/list" class="list-group-item list-group-item-action">
                    👥 회원 관리
                </a>
            </div>
        </div>

        <div class="content">
            <h3 class="mb-4">관리자 대시보드</h3>
            
            <div class="alert alert-secondary">
                <strong>환영합니다!</strong> 대철이제철 사이트 관리자 페이지입니다.
            </div>

            <div class="row mt-4">
                <div class="col-md-4">
                    <div class="card text-center shadow-sm">
                        <div class="card-body">
                            <h5 class="card-title text-muted">회원 관리</h5>
                            <p class="card-text display-6 my-3">👥</p>
                            <a href="${pageContext.request.contextPath}/admin/member/list" class="btn btn-outline-dark w-100">회원 목록 조회</a>
                        </div>
                    </div>
                </div>
                <div class="col-md-4">
                    <div class="card text-center shadow-sm text-muted">
                        <div class="card-body">
                            <h5 class="card-title">방문자 통계</h5>
                            <p class="card-text display-6 my-3">📈</p>
                            <button class="btn btn-outline-secondary w-100" disabled>준비 중</button>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>