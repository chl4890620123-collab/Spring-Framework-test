package org.zerock.mapper;

import java.util.List;
import org.apache.ibatis.annotations.Mapper;
import org.apache.ibatis.annotations.Param;
import org.zerock.dto.MemberDTO;

@Mapper
public interface MemberMapper {
    MemberDTO getMember(String id); 
    int confirmID(String id);
    void insertMember(MemberDTO member);
    void insertMemberRole(@Param("id") String id, @Param("role") String role);
    void updateMember(MemberDTO member);
    void updatePassword(@Param("id") String id, @Param("password") String password);
 //회원 강퇴 및 탈퇴 
    void deleteMember(String id);
    void deleteMemberRoles(String id);
    
    List<MemberDTO> selectAllMembers();
}