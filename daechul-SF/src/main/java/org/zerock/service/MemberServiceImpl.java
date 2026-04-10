package org.zerock.service;

import java.util.List;
import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import org.zerock.dto.MemberDTO;
import org.zerock.mapper.MemberMapper;
import lombok.RequiredArgsConstructor;
import lombok.extern.log4j.Log4j2;

@Service
@Log4j2
@RequiredArgsConstructor
public class MemberServiceImpl implements MemberService {

    private final MemberMapper memberMapper;
    private final PasswordEncoder passwordEncoder;

    @Override
    public void join(MemberDTO member) {
        // ... (기존 코드 유지)
        member.setPassword(passwordEncoder.encode(member.getPassword()));
        member.setRole("ROLE_MEMBER");
        memberMapper.insertMember(member);
        memberMapper.insertMemberRole(member.getId(), "ROLE_MEMBER");
    }

    @Override
    public boolean isDuplicateId(String id) {
        return memberMapper.confirmID(id) > 0;
    }

    @Override
    public List<MemberDTO> getAllMembers() {
        return memberMapper.selectAllMembers();
    }

    // [중요] 강퇴 기능 구현 (트랜잭션 필수)
    @Transactional 
    @Override
    public void kickMember(String id) {
        log.info("관리자 - 회원 추방 프로세스 시작: " + id);
        
        // 1. 권한 테이블(member_roles)에서 먼저 삭제 (외래키 오류 방지)
        memberMapper.deleteMemberRoles(id);
        
        // 2. 회원 테이블(members)에서 삭제
        memberMapper.deleteMember(id);
    }
}