package org.zerock.dto;

import java.util.Date;
import lombok.Data;

@Data
public class ReplyDTO {
    private int rno;
    private int bno;
    private String replyText;
    private String replyer;
    private Date replyDate;
    private Date updateDate;
    private boolean deflag;    
}