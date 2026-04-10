package org.zerock.controller;

import org.springframework.http.HttpStatus;
import org.springframework.http.MediaType;
import org.springframework.http.ResponseEntity;
import org.springframework.security.core.Authentication;
import org.springframework.security.core.authority.SimpleGrantedAuthority;
import org.springframework.web.bind.annotation.*;
import org.zerock.dto.ReplyDTO;
import org.zerock.dto.ReplyListPaginDTO;
import org.zerock.service.ReplyService;

import lombok.RequiredArgsConstructor;
import lombok.extern.log4j.Log4j2;

@RestController
@RequestMapping("/replies")
@Log4j2
@RequiredArgsConstructor
public class ReplyController {

    private final ReplyService replyService;

    // ==========================================
    // 1. 댓글 등록 (누구나 가능 - 로그인/비로그인 구분)
    // ==========================================
    @PostMapping(value = "/new", consumes = "application/json", produces = {MediaType.TEXT_PLAIN_VALUE})
    public ResponseEntity<String> create(@RequestBody ReplyDTO reply, Authentication authentication) {
        
        log.info("댓글 등록 요청: " + reply);

        // [핵심] 로그인을 했다면? -> 작성자를 아이디로 강제 고정 (보안)
        if (authentication != null) {
            reply.setReplyer(authentication.getName());
        } 
        // [핵심] 로그인을 안 했다면? (Guest) 
        // -> 화면에서 입력한 이름(replyer)을 그대로 사용
        else {
            if(reply.getReplyer() == null || reply.getReplyer().trim().isEmpty()) {
                reply.setReplyer("익명"); // 이름이 없으면 '익명'으로 처리
            }
        }

        int insertCount = replyService.register(reply);
        
        return insertCount == 1 
            ? new ResponseEntity<>("success", HttpStatus.OK) 
            : new ResponseEntity<>(HttpStatus.INTERNAL_SERVER_ERROR);
    }

    // ==========================================
    // 2. 댓글 목록 조회 (누구나 가능)
    // ==========================================
    @GetMapping(value = "/pages/{bno}/{page}", produces = {MediaType.APPLICATION_JSON_VALUE})
    public ResponseEntity<ReplyListPaginDTO> getList(
            @PathVariable("bno") int bno,
            @PathVariable("page") int page) {
        
        // 페이징 사이즈 10 고정
        ReplyListPaginDTO replyPaginDTO = replyService.getList(bno, page, 10);
        
        return new ResponseEntity<>(replyPaginDTO, HttpStatus.OK);
    }

    // ==========================================
    // 3. 댓글 삭제 (본인 or 관리자만 가능)
    // ==========================================
    @DeleteMapping(value = "/{rno}", produces = {MediaType.TEXT_PLAIN_VALUE})
    public ResponseEntity<String> remove(@PathVariable("rno") int rno, Authentication authentication) {
        
        // 1. 삭제는 로그인이 반드시 필요함 (보안)
        if (authentication == null) {
            return new ResponseEntity<>("LOGIN_REQUIRED", HttpStatus.OK);
        }

        // 2. 댓글 존재 확인
        ReplyDTO origin = replyService.get(rno);
        if(origin == null) {
             return new ResponseEntity<>("Not Found", HttpStatus.OK);
        }

        // 3. 관리자 권한 확인 (ROLE_ADMIN)
        boolean isAdmin = authentication.getAuthorities().contains(new SimpleGrantedAuthority("ROLE_ADMIN"));
        String username = authentication.getName(); // 로그인한 내 아이디
        String writer = origin.getReplyer();        // 댓글 쓴 사람 아이디

        // 4. 권한 체크: (작성자도 아니고) AND (관리자도 아니면) -> 거부
        if (!username.equals(writer) && !isAdmin) {
            return new ResponseEntity<>("ACCESS_DENIED", HttpStatus.OK);
        }

        // 5. 통과하면 삭제 진행
        return replyService.remove(rno) == 1
            ? new ResponseEntity<>("success", HttpStatus.OK)
            : new ResponseEntity<>(HttpStatus.INTERNAL_SERVER_ERROR);
    }
    
    // ==========================================
    // 4. 댓글 수정 (본인만 가능)
    // ==========================================
    @RequestMapping(method = {RequestMethod.PUT, RequestMethod.PATCH}, 
                    value = "/{rno}", 
                    consumes = "application/json", 
                    produces = {MediaType.TEXT_PLAIN_VALUE})
    public ResponseEntity<String> modify(
            @RequestBody ReplyDTO reply, 
            @PathVariable("rno") int rno,
            Authentication authentication) {
        
        // 수정도 로그인 필수
        if (authentication == null) {
            return new ResponseEntity<>("LOGIN_REQUIRED", HttpStatus.OK);
        }

        ReplyDTO origin = replyService.get(rno);
        if(origin == null) return new ResponseEntity<>("Not Found", HttpStatus.OK);

        // 본인 확인
        String username = authentication.getName();
        String writer = origin.getReplyer();

        if (!username.equals(writer)) {
            return new ResponseEntity<>("ACCESS_DENIED", HttpStatus.OK);
        }

        reply.setRno(rno);
        return replyService.modify(reply) == 1
            ? new ResponseEntity<>("success", HttpStatus.OK)
            : new ResponseEntity<>(HttpStatus.INTERNAL_SERVER_ERROR);
    }
}