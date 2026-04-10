<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>

<%@ include file="../common/header.jsp" %>

<div class="container mt-5">
    <h2>게시판 목록</h2>
    
    <div class="text-end mb-3">
        <a href="${pageContext.request.contextPath}/board/write" class="btn btn-primary">글쓰기</a>
    </div>

    <table class="table table-hover">
        <thead>
            <tr>
                <th>번호</th>
                <th>제목</th>
                <th>작성자</th>
                <th>작성일</th>
                <th>조회수</th>
            </tr>
        </thead>
        <tbody>
            <c:forEach items="${dto.boardDTOList}" var="board">
                <tr>
                    <td>${board.seq}</td>
                    <td>
                        <a href="${pageContext.request.contextPath}/board/view?seq=${board.seq}&page=${dto.page}&size=${dto.size}&types=${dto.types}&keyword=${dto.keyword}">
                            ${board.title}
                        </a>
                    </td>
                    <td>${board.writer}</td>
                    <td><fmt:formatDate value="${board.regdate}" pattern="yyyy-MM-dd"/></td>
                    <td>${board.hit}</td>
                </tr>
            </c:forEach>
        </tbody>
    </table>

    <nav>
        <div class="d-flex justify-content-center mt-4 mb-3">
            <div class="input-group" style="width: 50%;">
                <select class="form-select" name="typeSelect">
                    <option value=""    ${dto.types == null ? 'selected' : '' }>검색 조건</option>
                    <option value="T"   ${dto.types == 'T'   ? 'selected' : '' }>제목</option>
                    <option value="C"   ${dto.types == 'C'   ? 'selected' : '' }>내용</option>
                    <option value="W"   ${dto.types == 'W'   ? 'selected' : '' }>작성자</option>
                    <option value="TC"  ${dto.types == 'TC'  ? 'selected' : '' }>제목+내용</option>
                    <option value="TW"  ${dto.types == 'TW'  ? 'selected' : '' }>제목+작성자</option>
                    <option value="TCW" ${dto.types == 'TCW' ? 'selected' : '' }>전체</option>
                </select>
                <input type="text" class="form-control" name="keywordInput" value="${dto.keyword}" placeholder="검색어를 입력하세요">
                <button class="btn btn-outline-secondary searchBtn" type="button">검색</button>
            </div>
        </div>

        <ul class="pagination justify-content-center">
            
            <c:if test="${dto.prev}">
                <li class="page-item">
                    <a class="page-link" href="${pageContext.request.contextPath}/board/list?page=${dto.start - 1}&size=${dto.size}&types=${dto.types}&keyword=${dto.keyword}">Previous</a>
                </li>
            </c:if>

            <c:forEach items="${dto.pageNums}" var="num">
                <li class="page-item ${dto.page == num ? 'active' : ''}">
                    <a class="page-link" href="${pageContext.request.contextPath}/board/list?page=${num}&size=${dto.size}&types=${dto.types}&keyword=${dto.keyword}">${num}</a>
                </li>
            </c:forEach>

            <c:if test="${dto.next}">
                <li class="page-item">
                    <a class="page-link" href="${pageContext.request.contextPath}/board/list?page=${dto.end + 1}&size=${dto.size}&types=${dto.types}&keyword=${dto.keyword}">Next</a>
                </li>
            </c:if>
            
        </ul>
    </nav>
</div>

<script>
document.querySelector(".searchBtn").addEventListener("click", function(e){
    e.preventDefault();
    e.stopPropagation();
    
    // 1. 입력된 값 가져오기
    const typeSelect = document.querySelector("select[name='typeSelect']");
    const keywordInput = document.querySelector("input[name='keywordInput']");
    
    const type = typeSelect.value;
    const keyword = keywordInput.value;
    
    // 2. 검색 시 무조건 1페이지로 이동하는 URL 생성
    const url = "${pageContext.request.contextPath}/board/list?page=1&size=${dto.size}"
              + "&types=" + type 
              + "&keyword=" + encodeURIComponent(keyword); // 특수문자 처리
              
    // 3. 이동
    self.location = url;
});
</script>

<%@ include file="../common/footer.jsp" %>