<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<%@ taglib uri="http://www.springframework.org/security/tags" prefix="sec" %>

<%@ include file="../common/header.jsp" %>

<div class="container mt-5">
    <h2>게시글 상세 보기</h2>

    <div class="card mb-3">
        <div class="card-header">
            번호: ${board.seq} / 작성자: ${board.writer} / 조회수: ${board.hit}
        </div>
        <div class="card-body">
            <h5 class="card-title">${board.title}</h5>
            <p class="card-text">${board.content}</p>
            <p class="text-muted">작성일: <fmt:formatDate value="${board.regdate}" pattern="yyyy-MM-dd HH:mm:ss"/></p>
        </div>
    </div>

    <div class="mb-4">
        <a href="${pageContext.request.contextPath}/board/list?page=${empty param.page ? 1 : param.page}&size=${empty param.size ? 10 : param.size}" class="btn btn-secondary">목록</a>
        
        <sec:authentication property="principal" var="pinfo"/>
        <sec:authorize access="hasRole('ROLE_ADMIN')" var="isAdmin"/>

        <sec:authorize access="isAuthenticated()">
            <c:if test="${(pinfo.username eq board.writer) or isAdmin}">
                
                <a href="${pageContext.request.contextPath}/board/modify?seq=${board.seq}&page=${param.page}&size=${param.size}" class="btn btn-warning">수정</a>
                
                <form action="${pageContext.request.contextPath}/board/remove" method="post" style="display:inline-block;">
                    <input type="hidden" name="seq" value="${board.seq}">
                    <button type="submit" class="btn btn-danger" onclick="return confirm('정말 삭제하시겠습니까?');">삭제</button>
                </form>

            </c:if>
        </sec:authorize>
    </div>
    
    <hr>

    <div class="row">
        <div class="col-lg-12">
            
            <div class="card mb-4">
                <div class="card-header">
                    <strong>댓글 작성</strong>
                </div>
                <div class="card-body">
                    <div class="row">
                        <div class="col-md-3 mb-2">
                            <input type="text" class="form-control" id="replyer" placeholder="작성자" 
                                   value="<sec:authorize access='isAuthenticated()'><sec:authentication property='principal.username'/></sec:authorize><sec:authorize access='isAnonymous()'>guest</sec:authorize>" readonly>
                        </div>
                        <div class="col-md-7 mb-2">
                            <input type="text" class="form-control" id="replyText" placeholder="댓글 내용을 입력하세요">
                        </div>
                        <div class="col-md-2">
                            <button id="addReplyBtn" class="btn btn-primary w-100">등록</button>
                        </div>
                    </div>
                </div>
            </div>

            <div class="card">
                <div class="card-header">댓글 목록</div>
                <ul class="list-group list-group-flush" id="replyUL">
                </ul>
                <div class="card-footer" id="replyPageFooter">
                </div>
            </div>
            
        </div>
    </div>
</div>

<script>
$(document).ready(function() {
    
    var ctx = '${pageContext.request.contextPath}';
    var bnoValue = '${board.seq}'; 
    var replyUL = $("#replyUL");
    var pageFooter = $("#replyPageFooter");
    
    // [삭제됨] CSRF 토큰 설정 코드 삭제 (SecurityConfig 충돌 방지)
    
    var pageNum = 1;

    showList(1);

    function showList(page) {
        
        $.getJSON(ctx + "/replies/pages/" + bnoValue + "/" + page, function(dto) {
            
            var list = dto.replyDTOList;
            
            if(list == null || list.length === 0){
                replyUL.html("<li class='list-group-item'>등록된 댓글이 없습니다.</li>");
                pageFooter.html(""); 
                return;
            }

            var str = "";
            
            var loginUser = null;
            <sec:authorize access="isAuthenticated()">
                loginUser = '<sec:authentication property="principal.username"/>';
            </sec:authorize>
            
            var isAdmin = false;
            <sec:authorize access="hasRole('ROLE_ADMIN')">
                isAdmin = true;
            </sec:authorize>

            for (var i = 0, len = list.length || 0; i < len; i++) {
                str += "<li class='list-group-item d-flex justify-content-between align-items-center'>";
                str += "  <div>";
                str += "    <strong class='me-2'>" + list[i].replyer + "</strong>";
                str += "    <small class='text-muted'>" + displayTime(list[i].replyDate) + "</small>";
                str += "    <p class='mb-0 mt-1'>" + list[i].replyText + "</p>";
                str += "  </div>";
                
                // 본인 댓글이거나 관리자일 때만 삭제 버튼 표시
                if(loginUser && (loginUser === list[i].replyer || isAdmin)) {
                    str += "  <button class='btn btn-sm btn-outline-danger btn-delete' data-rno='" + list[i].rno + "'>삭제</button>";
                }
                
                str += "</li>";
            }
            replyUL.html(str);

            showReplyPage(dto);
        });
    }

    function showReplyPage(dto) {
        var str = "<ul class='pagination justify-content-center m-0'>";
        
        if(dto.prev) {
            str += "<li class='page-item'><a class='page-link' href='" + (dto.start - 1) + "'>Prev</a></li>";
        }
        
        for(var i = 0; i < dto.pageNums.length; i++) {
            var num = dto.pageNums[i];
            var active = (dto.page == num) ? "active" : "";
            str += "<li class='page-item " + active + "'>";
            str += "<a class='page-link' href='" + num + "'>" + num + "</a></li>";
        }
        
        if(dto.next) {
            str += "<li class='page-item'><a class='page-link' href='" + (dto.end + 1) + "'>Next</a></li>";
        }
        
        str += "</ul>";
        pageFooter.html(str);
    }

    pageFooter.on("click", "li a", function(e) {
        e.preventDefault(); 
        var targetPageNum = $(this).attr("href"); 
        pageNum = targetPageNum; 
        showList(pageNum); 
    });

 
    // 댓글 등록 버튼 이벤트

    $("#addReplyBtn").on("click", function(e) {
        
        var replyObj = {
            replyText: $("#replyText").val(),
            replyer: $("#replyer").val(),
            bno: bnoValue
        };
        
        if(!replyObj.replyText) {
            alert("댓글 내용을 입력하세요.");
            return;
        }

        $.ajax({
            type: 'post',
            url: ctx + '/replies/new', 
            data: JSON.stringify(replyObj), 
            contentType: "application/json; charset=utf-8",
            success: function(result) {
                if (result === 'LOGIN_REQUIRED') {
                    alert("로그인이 필요합니다.");
                    location.href = ctx + "/member/login";
                }
                else if (result === "success") {
                    alert("댓글이 등록되었습니다.");
                    $("#replyText").val(""); 
                    showList(1); 
                }
            },
            // 에러 번호를 눈으로 확인할 수 있게 변경
            error: function(xhr, status, er) {
                if (xhr.status == 415) {
                    alert("415 에러: 이클립스 배포 설정(Deployment Assembly) 문제입니다.");
                } else if (xhr.status == 400) {
                    alert("400 에러: 데이터 전송 형식 문제입니다.");
                } else {
                    alert("에러 번호: " + xhr.status + "\n내용: " + er);
                }
            }
        });
    });

    // 댓글 삭제 버튼 이벤트
    replyUL.on("click", ".btn-delete", function() {
        var rno = $(this).data("rno"); 
        
        if(!confirm("댓글을 삭제하시겠습니까?")) return;

        $.ajax({
            type: 'delete',
            url: ctx + '/replies/' + rno, 
            success: function(result) {
                if (result === 'ACCESS_DENIED') {
                    alert("권한이 없습니다.");
                    location.href = ctx + "/member/access-denied"; 
                }
                else if (result === 'LOGIN_REQUIRED') {
                    alert("로그인이 필요합니다.");
                    location.href = ctx + "/member/login";
                }
                else if (result === "success") {
                    alert("댓글이 삭제되었습니다.");
                    showList(pageNum); 
                }
            },
            error: function(xhr, status, er) {
                alert("에러 번호: " + xhr.status + "\n내용: " + er);
            }
        });
    });

    function displayTime(timeValue) {
        var dateObj = new Date(timeValue);
        var year = dateObj.getFullYear();
        var month = ('0' + (dateObj.getMonth() + 1)).slice(-2);
        var day = ('0' + dateObj.getDate()).slice(-2);
        var hours = ('0' + dateObj.getHours()).slice(-2);
        var minutes = ('0' + dateObj.getMinutes()).slice(-2);
        var seconds = ('0' + dateObj.getSeconds()).slice(-2);

        return year + "-" + month + "-" + day + " " + hours + ":" + minutes + ":" + seconds;
    }

});
</script>

<%@ include file="../common/footer.jsp" %>