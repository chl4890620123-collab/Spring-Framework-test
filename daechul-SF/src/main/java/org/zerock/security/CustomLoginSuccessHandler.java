package org.zerock.security;

import java.io.IOException;

import org.springframework.security.core.Authentication;
import org.springframework.security.web.authentication.AuthenticationSuccessHandler;
import org.springframework.security.web.savedrequest.HttpSessionRequestCache;
import org.springframework.security.web.savedrequest.SavedRequest;

import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import lombok.extern.log4j.Log4j2;

@Log4j2
public class CustomLoginSuccessHandler implements AuthenticationSuccessHandler {

    @Override
    public void onAuthenticationSuccess(HttpServletRequest request, HttpServletResponse response,
            Authentication authentication) throws IOException, ServletException {
    
        log.info("-------------------CustomLoginSuccessHandler----------------------------------------");
        log.info("로그인 성공: " + authentication.getName());
        
        // 1. 사용자가 로그인 전에 접근하려던 URL이 있는지 확인 (SavedRequest)
        SavedRequest savedRequest = new HttpSessionRequestCache().getRequest(request, response);
        
        if (savedRequest != null) {
            // 2. 원래 가려던 곳이 있다면 그곳으로 이동 (예: 글쓰기, 관리자 페이지 등)
            log.info("원래 요청 페이지로 리다이렉트: " + savedRequest.getRedirectUrl());
            response.sendRedirect(savedRequest.getRedirectUrl());
        } else {
            // 3. 바로 로그인 버튼을 눌러서 들어왔다면, 게시판 목록으로 이동
            log.info("기본 페이지(게시판)로 리다이렉트");
            response.sendRedirect(request.getContextPath() + "/board/list");
        }
    }
}