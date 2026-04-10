<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<%@ taglib uri="http://www.springframework.org/security/tags" prefix="sec" %>

<!DOCTYPE html>
<html lang="ko">
<head>
<meta charset="UTF-8">
<title>회원 관리 - 대철이제철</title>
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
    
    /* 테이블 스타일 */
    .table th { background-color: #f8f9fa; text-align: center; }
    .table td { vertical-align: middle; text-align: center; }
</style>
</head>
<body>

    <nav class="navbar navbar-expand-lg navbar-dark navbar-custom px-4">
        <a class="navbar-brand fw-bold" href="${pageContext.request.contextPath}/admin/main">대철이제철 관리자</a>
        
        <div class="collapse navbar-collapse">
            <ul class="navbar-nav me-auto">
                <li class="nav-item">
                    <a class="nav-link" href="${pageContext.request.contextPath}/admin/main">대시보드</a>
                </li>
                <li class="nav-item">
                    <a class="nav-link active" href="${pageContext.request.contextPath}/admin/member/list">회원 관리</a>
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
                <a href="${pageContext.request.contextPath}/admin/main" class="list-group-item list-group-item-action">
                    📊 대시보드
                </a>
                <a href="${pageContext.request.contextPath}/admin/member/list" class="list-group-item list-group-item-action active">
                    👥 회원 관리
                </a>
            </div>
        </div>

        <div class="content">
            <h3 class="mb-4">회원 관리</h3>
            
            <div class="alert alert-light border shadow-sm">
                총 회원 수