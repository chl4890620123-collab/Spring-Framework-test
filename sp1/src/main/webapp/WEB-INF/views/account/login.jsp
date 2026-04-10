<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<!DOCTYPE html>
<html lang="ko">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>로그인 - SP1 Docs</title>

<link rel="preconnect" href="https://fonts.googleapis.com">
<link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
<link href="https://fonts.googleapis.com/css2?family=Noto+Sans+KR:wght@300;400;500;700&display=swap" rel="stylesheet">

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">

<style>
    body {
        /* 세련된 블루-퍼플 그라데이션 배경 */
        background: linear-gradient(135deg, #f5f7fa 0%, #c3cfe2 100%);
        font-family: 'Noto Sans KR', sans-serif;
        height: 100vh;
        display: flex;
        align-items: center;
        justify-content: center;
    }

    .login-container {
        width: 100%;
        max-width: 420px;
        padding: 15px;
    }

    .login-box {
        background: #fff;
        padding: 40px;
        border-radius: 16px; /* 둥근 모서리 */
        box-shadow: 0 10px 25px rgba(0,0,0,0.05); /* 부드러운 그림자 */
        border: 1px solid rgba(0,0,0,0.02);
    }

    .login-title {
        font-weight: 700;
        color: #333;
        margin-bottom: 10px;
    }
    
    .login-subtitle {
        color: #666;
        font-size: 0.9rem;
        margin-bottom: 30px;
    }

    .form-control {
        background-color: #f8f9fa;
        border: 1px solid #e1e1e1;
        border-radius: 8px;
        padding: 12px;
        font-size: 0.95rem;
        transition: all 0.3s;
    }

    .form-control:focus {
        background-color: #fff;
        border-color: #4a90e2;
        box-shadow: 0 0 0 3px rgba(74, 144, 226, 0.1);
    }

    .btn-primary {
        background-color: #4a90e2; /* 차분한 블루 */
        border: none;
        border-radius: 8px;
        padding: 12px;
        font-weight: 500;
        font-size: 1rem;
        margin-top: 10px;
        transition: background-color 0.3s;
    }

    .btn-primary:hover {
        background-color: #357abd;
    }

    .form-check-input:checked {
        background-color: #4a90e2;
        border-color: #4a90e2;
    }
    
    .login-footer {
        margin-top: 20px;
        font-size: 0.9rem;
        color: #888;
    }
    
    .login-footer a {
        color: #4a90e2;
        text-decoration: none;
        font-weight: 500;
    }
    
    .login-footer a:hover {
        text-decoration: underline;
    }
</style>
</head>

<body>

<div class="login-container">
    <div class="login-box">

        <div class="text-center">
            <h3 class="login-title">환영합니다!</h3>
            <p class="login-subtitle">SP1 Docs 서비스에 로그인하세요</p>
        </div>

        <c:if test="${param.error != null}">
            <div class="alert alert-danger text-center p-2 small">
                아이디 또는 비밀번호가 일치하지 않습니다.
            </div>
        </c:if>

        <c:if test="${param.logout != null}">
            <div class="alert alert-success text-center p-2 small">
                안전하게 로그아웃되었습니다.
            </div>
        </c:if>

        <form method="post" action="/account/login">

            <div class="mb-3">
                <label class="form-label fw-bold small text-secondary">아이디</label>
                <input type="text" name="username" class="form-control" placeholder="아이디를 입력하세요" required>
            </div>

            <div class="mb-3">
                <label class="form-label fw-bold small text-secondary">비밀번호</label>
                <input type="password" name="password" class="form-control" placeholder="비밀번호를 입력하세요" required>
            </div>

            <div class="d-flex justify-content-between align-items-center mb-3">
                <div class="form-check">
                    <input class="form-check-input" type="checkbox" name="remember-me" id="rememberMe">
                    <label class="form-check-label small text-secondary" for="rememberMe">
                        로그인 유지
                    </label>
                </div>
            </div>

            <button type="submit" class="btn btn-primary w-100">
                로그인
            </button>

            <div class="login-footer text-center">
                계정이 없으신가요? <a href="/member/join">회원가입</a>
            </div>

        </form>

    </div>
</div>

</body>
</html>