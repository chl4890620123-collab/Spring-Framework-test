<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://www.springframework.org/security/tags" prefix="sec" %>

<%@ include file="../common/header.jsp" %>

<div class="container mt-5">
    <h2>게시글 작성</h2>
    
    <form action="${pageContext.request.contextPath}/board/write" method="post">
        
        <div class="mb-3">
            <label for="title" class="form-label">제목</label>
            <input type="text" class="form-control" id="title" name="title" required>
        </div>
        
        <div class="mb-3">
            <label for="writer" class="form-label">작성자</label>
            <input type="text" class="form-control" id="writer" name="writer" 
                   value='<sec:authentication property="principal.username"/>' 
                   readonly> 
        </div>
        
        <div class="mb-3">
            <label for="content" class="form-label">내용</label>
            <textarea class="form-control" id="content" name="content" rows="10" required></textarea>
        </div>
        
        <button type="submit" class="btn btn-primary">등록</button>
        <a href="${pageContext.request.contextPath}/board/list" class="btn btn-secondary">취소</a>
    </form>
</div>

<%@ include file="../common/footer.jsp" %>