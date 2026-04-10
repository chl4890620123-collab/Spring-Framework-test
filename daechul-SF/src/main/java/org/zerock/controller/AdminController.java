package org.zerock.controller;

import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;
import org.zerock.service.MemberService;

import lombok.RequiredArgsConstructor;
import lombok.extern.log4j.Log4j2;

@Controller
@RequestMapping("/admin")
@Log4j2
@RequiredArgsConstructor
public class AdminController {

    private final MemberService memberService;

    // [추가] 1. 대시보드 메인 페이지 (/admin/main)
    @GetMapping("/main")
    public String main() {
        log.info("관리자 메인 페이지 요청");
        return "admin/main"; // views/admin/main.jsp
    }

    // 2. 회원 목록 페이지 이동 (/admin/member/list)
    @GetMapping("/member/list")
    public String memberList(Model model) { 
        log.info("관리자 페이지 : 회원 목록 조회 요청");
        
        // 전체 회원 목록 가져오기
        model.addAttribute("list", memberService.getAllMembers());
        
        return "admin/list"; // views/admin/list.jsp
    }

    // 3. 회원 강제 추방 (/admin/member/kick)
    @PostMapping("/member/kick")
    public String kickMember(@RequestParam("id") String id, RedirectAttributes rttr) {
        log.info("관리자 권한으로 회원 추방: " + id);
        
        // 관리자 자신은 강퇴 불가 (옵션)
        if("admin".equals(id)) {
            rttr.addFlashAttribute("msg", "관리자 계정은 삭제할 수 없습니다.");
            return "redirect:/admin/member/list";
        }
        
        memberService.kickMember(id); 
        
        rttr.addFlashAttribute("msg", "회원 [" + id + "]을(를) 추방했습니다.");
        
        return "redirect:/admin/member/list";
    }
}