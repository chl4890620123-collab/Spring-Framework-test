package org.zerock.service;

import java.util.List; // ★ List 사용을 위해 추가됨
import org.zerock.dto.MemberDTO;

public interface MemberService {
    
    // 1. 회원가입 기능
    void join(MemberDTO memberDTO);
    
    // 2. 아이디 중복 확인 기능
    boolean isDuplicateId(String id);
      
    // 3. 관리자 모든 회원 목록 가져오기
    List<MemberDTO> getAllMembers();
    
    // 4. 관리자 회원 강제 탈퇴
    void kickMember(String id);
}