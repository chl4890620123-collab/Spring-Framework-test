package org.zerock.service;

import java.util.List;
import org.springframework.stereotype.Service;
import org.zerock.dto.BoardDTO;
import org.zerock.dto.BoardListPaginDTO;
import org.zerock.mapper.BoardMapper;
import lombok.RequiredArgsConstructor;
import lombok.extern.log4j.Log4j2;

@Service
@Log4j2
@RequiredArgsConstructor
public class BoardServiceImpl implements BoardService {

    private final BoardMapper mapper;

    @Override
    public void register(BoardDTO board) {
        mapper.insertBoard(board);
    }

    @Override
    public BoardListPaginDTO getBoardsWithPaging(int page, int size, String types, String keyword) {
        
        int skip = (page - 1) * size;
  
        List<BoardDTO> list = mapper.selectBoardsWithPaging(skip, size, types, keyword);
        int total = mapper.countBoards(types, keyword);
        
      
        return new BoardListPaginDTO(list, total, page, size, types, keyword);
    }

    @Override
    public BoardDTO get(int seq) {
        mapper.updateHit(seq); // 조회수 증가
        return mapper.selectOneBySeq(seq);
    }

    @Override
    public boolean modify(BoardDTO board) {
        return mapper.updateBoard(board) == 1;
    }

    @Override
    public boolean remove(int seq) {
        return mapper.deleteBoard(seq) == 1;
    }
}