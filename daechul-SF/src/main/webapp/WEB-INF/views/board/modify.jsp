<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>

<%@ include file="../common/header.jsp" %>

<div class="container mt-5">
    <h2>게시글 수정</h2>
    
    <form action="${pageContext.request.contextPath}/board/modify" method="post" id="modForm">
        
        <input type="hidden" name="page" value="${empty param.page ? 1 : param.page}">
        <input type="hidden" name="size" value="${empty param.size ? 10 : param.size}">

        <div class="mb-3">
            <label for="seq" class="form-label">번호</label>
            <input type="text" name="seq" class="form-control" value="${board.seq}" readonly>
        </div>
        
        <div class="mb-3">
            <label for="title" class="form-label">제목</label>
            <input type="text" name="title" class="form-control" value="${board.title}" required>
        </div>
        
        <div class="mb-3">
            <label for="writer" class="form-label">작성자</label>
            <input type="text" name="writer" class="form-control" value="${board.writer}" readonly>
        </div>
        
        <div class="mb-3">
            <label for="content" class="form-label">내용</label>
            <textarea name="content" class="form-control" rows="10" required>${board.content}</textarea>
        </div>
        
        <div class="text-center mt-4">
            <button type="submit" class="btn btn-success">수정 완료</button>
            <button type="button" class="btn btn-danger" onclick="deleteBoard()">삭제</button>
            <a href="${pageContext.request.contextPath}/board/list?page=${empty param.page ? 1 : param.page}&size=${empty param.size ? 10 : param.size}" class="btn btn-secondary">취소</a>
        </div>
    </form>
</div>

<form id="delForm" action="${pageContext.request.contextPath}/board/remove" method="post">
    <input type="hidden" name="seq" value="${board.seq}">
</form>

<script>
function deleteBoard() {
    if(confirm("정말로 삭제하시겠습니까?")) {
        document.getElementById("delForm").submit();
    }
}
</script>

<%@ include file="../common/footer.jsp" %>