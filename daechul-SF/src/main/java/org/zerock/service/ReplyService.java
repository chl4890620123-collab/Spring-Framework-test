package org.zerock.service;

import org.zerock.dto.ReplyDTO;
import org.zerock.dto.ReplyListPaginDTO; // 새로 만든 DTO

public interface ReplyService {
    
    int register(ReplyDTO reply);
    
    ReplyDTO get(int rno);
    
    int modify(ReplyDTO reply);
    
    int remove(int rno);
     
    ReplyListPaginDTO getList(int bno, int page, int size);
    
    int getCount(int bno);
}