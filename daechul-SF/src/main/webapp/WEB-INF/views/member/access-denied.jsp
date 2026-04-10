<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<!DOCTYPE html>
<html lang="ko">
<head>
<meta charset="UTF-8">
<title>접근 거부</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
<style>
    body { background-color: #f8f9fa; display: flex; justify-content: center; align-items: center; height: 100vh; }
    .error-container { text-align: center; padding: 50px; background: white; border-radius: 10px; box-shadow: 0 4px 6px rgba(0,0,0,0.1); }
    .error-code { font-size: 80px; font-weight: bold; color: #dc3545; }
    .error-msg { font-size: 24px; margin-bottom: 20px; }
</style>
</head>
<body>

    <div class="error-container">
        <div class="error-code">403</div>
        <div class="error-msg">접근 권한이 없습니다!</div>
        <p class="text-muted">귀하는 요청하신 페이지에 접속할 권한이 없습니다.<br>관리자에게 문의하거나 다시 로그인해주세요.</p>
        
        <div class="mt-4">
            <a href="${pageContext.request.contextPath}/board/list" class="btn btn-primary">메인으로</a>
            <a href="${pageContext.request.contextPath}/member/login" class="btn btn-secondary">로그인</a>
        </div>
    </div>

</body>
</html>