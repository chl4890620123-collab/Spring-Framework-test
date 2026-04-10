package org.zerock.controller;

import org.springframework.security.core.Authentication;
import org.springframework.security.core.authority.SimpleGrantedAuthority;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;
import org.zerock.dto.BoardDTO;
import org.zerock.dto.BoardListPaginDTO;
import org.zerock.service.BoardService;

import lombok.RequiredArgsConstructor;
import lombok.extern.log4j.Log4j2;

@Controller
@RequestMapping("/board") 
@RequiredArgsConstructor
@Log4j2
public class BoardController {

    private final BoardService service;

    // 1. 목록 화면 (검색 파라미터 추가)
    @GetMapping("/list")
    public String list(
            @RequestParam(value = "page", defaultValue = "1") int page,
            @RequestParam(value = "size", defaultValue = "10") int size,
            @RequestParam(value = "types", required = false) String types,   
            @RequestParam(value = "keyword", required = false) String keyword, 
            Model model) {
        
        // 서비스 호출 시 검색 조건 전달
        BoardListPaginDTO dto = service.getBoardsWithPaging(page, size, types, keyword);
        model.addAttribute("dto", dto);
        
        return "board/list"; 
    }

    // 2. 글쓰기 화면
    @GetMapping("/write")
    public String write() {
        return "board/write";
    }

    // 3. 글 저장 처리
    @PostMapping("/write")
    public String write(BoardDTO board, RedirectAttributes rttr) {
        service.register(board);
        rttr.addFlashAttribute("result", board.getSeq());
        return "redirect:/board/list";
    }

    // 4. 상세 보기 화면
    @GetMapping("/view")
    public String view(@RequestParam("seq") int seq, Model model) {
        model.addAttribute("board", service.get(seq));
        return "board/view";
    }
    
    // 5. 수정 화면 이동
    @GetMapping("/modify")
    public String modify(@RequestParam("seq") int seq, Model model) {
        model.addAttribute("board", service.get(seq));
        return "board/modify";
    }
  
    // 6. 실제 수정 처리
    @PostMapping("/modify")
    public String modify(BoardDTO board, Authentication authentication, RedirectAttributes rttr) {
        
        BoardDTO origin = service.get(board.getSeq());
        if (origin == null) return "redirect:/board/list";

        boolean isAdmin = authentication.getAuthorities().contains(new SimpleGrantedAuthority("ROLE_ADMIN"));
        String username = authentication.getName();

        if (!username.equals(origin.getWriter()) && !isAdmin) {
            return "redirect:/member/access-denied"; 
        }
        
        if (service.modify(board)) {
            rttr.addFlashAttribute("result", "success");
        }
        return "redirect:/board/list";
    }
    
    // 7. 삭제 처리
    @PostMapping("/remove")
    public String remove(@RequestParam("seq") int seq, Authentication authentication, RedirectAttributes rttr) {
        
        BoardDTO origin = service.get(seq);
        if (origin == null) return "redirect:/board/list";

        boolean isAdmin = authentication.getAuthorities().contains(new SimpleGrantedAuthority("ROLE_ADMIN"));
        String username = authentication.getName();

        if (!username.equals(origin.getWriter()) && !isAdmin) {
            return "redirect:/member/access-denied"; 
        }
        
        if (service.remove(seq)) {
            rttr.addFlashAttribute("result", "success");
        }
        return "redirect:/board/list";
    }
}