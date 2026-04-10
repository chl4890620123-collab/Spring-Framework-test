<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>회원가입 - 대철이제철</title>
<style>
    .join-form { width: 400px; margin: 0 auto; padding: 20px; border: 1px solid #ddd; border-radius: 5px; background: #fff; }
    .form-input { width: 100%; padding: 12px; margin-bottom: 10px; border: 1px solid #ccc; border-radius: 4px; box-sizing: border-box; }
    .btn-join { width: 100%; padding: 12px; background-color: #28a745; color: white; border: none; border-radius: 4px; cursor: pointer; font-size: 16px; font-weight: bold; }
    .btn-join:hover { background-color: #218838; }
</style>
</head>
<body>

    <jsp:include page="../common/header.jsp" />

    <div class="container">
        <div style="text-align: center; margin-bottom: 30px;">
            <h2> 회원가입</h2>
            <p>대철이제철의 회원이 되어주세요!</p>
        </div>
        
        <div class="join-form">
            <form action="${pageContext.request.contextPath}/member/join" method="post">
                
                <input type="text" name="id" class="form-input" placeholder="아이디" required autofocus>
                <input type="password" name="password" class="form-input" placeholder="비밀번호" required>
                <input type="text" name="name" class="form-input" placeholder="이름" required>
                <input type="email" name="email" class="form-input" placeholder="이메일 (user@example.com)" required>
                <input type="text" name="phone" class="form-input" placeholder="전화번호 (010-0000-0000)">
                
                <button type="submit" class="btn-join">가입하기</button>
            </form>
        </div>
    </div>

    <jsp:include page="../common/footer.jsp" />

</body>
</html>