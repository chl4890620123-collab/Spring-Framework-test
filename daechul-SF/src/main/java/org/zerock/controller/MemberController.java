package org.zerock.controller;

import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.zerock.dto.MemberDTO;
import org.zerock.service.MemberService;

import lombok.RequiredArgsConstructor;
import lombok.extern.log4j.Log4j2;

@Controller
@Log4j2
@RequestMapping("/member/*")
@RequiredArgsConstructor
public class MemberController {

    private final MemberService memberService;

    // 로그인 페이지 (/member/login)
    @GetMapping("/login")
    public void loginInput(@RequestParam(value = "error", required = false) String error, 
                           @RequestParam(value = "logout", required = false) String logout, 
                           Model model) {
        
        log.info("로그인 페이지 요청 - error: " + error + ", logout: " + logout);

        if (error != null) {
            model.addAttribute("error", "아이디 또는 비밀번호를 확인해주세요.");
        }
        if (logout != null) {
            model.addAttribute("logout", "로그아웃 되었습니다.");
        }
    }

    // 회원가입 페이지 
    @GetMapping("/join")
    public void joinGET() {
        log.info("회원가입 페이지 요청");
    }

    // 회원가입 처리 
    @PostMapping("/join")
    public String joinPOST(MemberDTO member) {
        log.info("회원가입 처리 요청: " + member);
        memberService.join(member);
        return "redirect:/member/login";
    }
    
    // 권한 거부 페이지 
    @GetMapping("/access-denied")
    public void accessDenied() {
        log.info("access denied page.....");
       
    }
}