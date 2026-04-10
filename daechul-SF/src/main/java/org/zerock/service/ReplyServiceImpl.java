package org.zerock.service;

import java.util.List;
import org.springframework.stereotype.Service;
import org.zerock.dto.ReplyDTO;
import org.zerock.dto.ReplyListPaginDTO; 
import org.zerock.mapper.ReplyMapper;
import lombok.RequiredArgsConstructor;
import lombok.extern.log4j.Log4j2;

@Service
@Log4j2
@RequiredArgsConstructor
public class ReplyServiceImpl implements ReplyService {

    private final ReplyMapper replyMapper;

    @Override
    public int register(ReplyDTO reply) {
        log.info("register......" + reply);
        return replyMapper.insert(reply);
    }

    @Override
    public ReplyDTO get(int rno) {
        log.info("get......" + rno);
        return replyMapper.read(rno);
    }

    @Override
    public int modify(ReplyDTO reply) {
        log.info("modify......" + reply);
        return replyMapper.update(reply);
    }

    @Override
    public int remove(int rno) {
        log.info("remove......" + rno);
        return replyMapper.delete(rno);
    }

    // 댓글 목록 조회 및 페이징
    @Override
    public ReplyListPaginDTO getList(int bno, int page, int size) {
        log.info("get Reply List of a Board " + bno);
        
        // 1. 유효성 검사
        if (page <= 0) page = 1;
        if (size <= 0 || size > 100) size = 10;
        
        // 2. 건너뛸 갯수
        int skip = (page - 1) * size;

        // 3. Mapper 호출 
        List<ReplyDTO> list = replyMapper.listOfBoard(bno, skip, size);
        
        // 4. 전체 댓글 수 조회 
        int total = replyMapper.countOfBoard(bno);
        
        // 5. 통합 DTO 반환
        return new ReplyListPaginDTO(list, total, page, size);
    }

    @Override
    public int getCount(int bno) {
        // 이름 수정됨
        return replyMapper.countOfBoard(bno);
    }
}