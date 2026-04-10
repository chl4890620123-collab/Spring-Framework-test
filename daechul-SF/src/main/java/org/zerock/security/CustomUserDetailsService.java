package org.zerock.security;

import java.util.Collections;

import org.springframework.security.core.authority.SimpleGrantedAuthority;
import org.springframework.security.core.userdetails.User;
import org.springframework.security.core.userdetails.UserDetails;
import org.springframework.security.core.userdetails.UserDetailsService;
import org.springframework.security.core.userdetails.UsernameNotFoundException;
import org.springframework.stereotype.Service;
import org.zerock.dto.MemberDTO;
import org.zerock.mapper.MemberMapper;

import lombok.RequiredArgsConstructor;
import lombok.extern.log4j.Log4j2;

@Service
@Log4j2
@RequiredArgsConstructor
public class CustomUserDetailsService implements UserDetailsService {
    
    private final MemberMapper memberMapper;
    
    @Override   
    public UserDetails loadUserByUsername(String username) throws UsernameNotFoundException {
        
        log.info("Load User By Username: " + username);
        
        // 1. DB에서 회원 정보 조회
  
        MemberDTO member = memberMapper.getMember(username);
        
        // 2. 회원이 없으면 예외 발생
        if(member == null) {
            throw new UsernameNotFoundException("Member Not Found: " + username);
        }
        
        log.info("Found Member: " + member);
        
        // 3. MemberDTO -> UserDetails(User) 변환
       
        String roleName = member.getRole();
        if(!roleName.startsWith("ROLE_")) {
            roleName = "ROLE_" + roleName;
        }

        return User.builder()
                .username(member.getId())
                .password(member.getPassword())
                .authorities(new SimpleGrantedAuthority(roleName))
                .build();
    }
}