<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<!DOCTYPE html>
<html lang="ko">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>로그아웃 - SP1 Docs</title>

<link rel="preconnect" href="https://fonts.googleapis.com">
<link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
<link href="https://fonts.googleapis.com/css2?family=Noto+Sans+KR:wght@300;400;500;700&display=swap" rel="stylesheet">

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">

<style>
    body {
        /* 로그인 페이지와 동일한 그라데이션 배경 */
        background: linear-gradient(135deg, #f5f7fa 0%, #c3cfe2 100%);
        font-family: 'Noto Sans KR', sans-serif;
        height: 100vh;
        display: flex;
        align-items: center;
        justify-content: center;
        margin: 0;
    }

    .logout-container {
        width: 100%;
        max-width: 400px;
        padding: 15px;
    }

    .logout-box {
        background: #fff;
        padding: 40px;
        border-radius: 16px;
        box-shadow: 0 10px 25px rgba(0,0,0,0.05);
        border: 1px solid rgba(0,0,0,0.02);
        text-align: center;
    }

    .logout-title {
        font-weight: 700;
        color: #333;
        margin-bottom: 10px;
    }
    
    .logout-message {
        color: #666;
        font-size: 0.95rem;
        margin-bottom: 30px;
        line-height: 1.5;
    }

    /* 로그아웃 버튼 (부드러운 레드) */
    .btn-logout {
        background-color: #ff6b6b;
        border: none;
        color: white;
        border-radius: 8px;
        padding: 12px;
        font-weight: 500;
        font-size: 1rem;
        transition: all 0.3s;
        width: 100%;
    }

    .btn-logout:hover {
        background-color: #fa5252;
        box-shadow: 0 4px 12px rgba(250, 82, 82, 0.2);
        color: white;
    }

    /* 취소 버튼 (심플한 회색) */
    .btn-cancel {
        background-color: #f1f3f5;
        border: none;
        color: #495057;
        border-radius: 8px;
        padding: 12px;
        font-weight: 500;
        font-size: 1rem;
        transition: all 0.3s;
        width: 100%;
        margin-top: 10px;
        text-decoration: none;
        display: inline-block;
    }

    .btn-cancel:hover {
        background-color: #e9ecef;
        color: #212529;
    }
</style>
</head>

<body>

<div class="logout-container">
    <div class="logout-box">

        <div style="font-size: 3rem; margin-bottom: 15px;">👋</div>

        <h3 class="logout-title">로그아웃</h3>
        <p class="logout-message">
            접속을 종료하시겠습니까?<br>
            언제든지 다시 로그인하실 수 있습니다.
        </p>

        <form method="post" action="/logout">
            <button type="submit" class="btn btn-logout">
                로그아웃
            </button>
        </form>

        <a href="/" class="btn btn-cancel">
            취소하고 돌아가기
        </a>

    </div>
</div>

</body>
</html>