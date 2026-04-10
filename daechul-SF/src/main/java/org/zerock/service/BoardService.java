package org.zerock.service;

import org.zerock.dto.BoardDTO;
import org.zerock.dto.BoardListPaginDTO;

public interface BoardService {
    
    void register(BoardDTO board);
    
    // [수정] 검색 조건 추가
    BoardListPaginDTO getBoardsWithPaging(int page, int size, String types, String keyword);
    
    BoardDTO get(int seq);
    
    boolean modify(BoardDTO board);
    
    boolean remove(int seq);
}