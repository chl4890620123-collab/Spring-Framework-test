package org.zerock.mapper;

import java.util.List;
import org.apache.ibatis.annotations.Param;
import org.zerock.dto.BoardDTO;

public interface BoardMapper {

    List<BoardDTO> selectBoardsWithPaging(
            @Param("skip") int skip, 
            @Param("size") int size,
            @Param("types") String types,
            @Param("keyword") String keyword
    );

    int countBoards(
            @Param("types") String types,
            @Param("keyword") String keyword
    );

    void insertBoard(BoardDTO board);
    BoardDTO selectOneBySeq(int seq);
    int updateBoard(BoardDTO board);
    int deleteBoard(int seq);
    void updateHit(int seq);
}