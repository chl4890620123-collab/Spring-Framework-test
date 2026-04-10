package org.zerock.dto;

import java.util.Date;
import lombok.Data;

@Data
public class BoardDTO {
    private int seq;            
    private String title;
    private String content;
    private String writer;
    private Date regdate;
    private Date updatedate;
    private int hit;
    private boolean delflag;  
}