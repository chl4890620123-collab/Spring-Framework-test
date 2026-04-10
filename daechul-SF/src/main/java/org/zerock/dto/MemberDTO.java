package org.zerock.dto;

import java.util.Date;
import lombok.Data;

@Data
public class MemberDTO {
    private String id;
    private String password;
    private String name;
    private String email;
    private String role;
    private String phone;
    private Date regdate;       
    private boolean enabled;
}