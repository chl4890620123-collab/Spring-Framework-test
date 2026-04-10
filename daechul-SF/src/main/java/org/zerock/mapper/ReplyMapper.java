package org.zerock.mapper;

import java.util.List;
import org.apache.ibatis.annotations.Mapper;
import org.apache.ibatis.annotations.Param; 
import org.zerock.dto.ReplyDTO;

@Mapper
public interface ReplyMapper {

    // 1. 댓글 등록
    int insert(ReplyDTO reply);

    // 2. 댓글 조회
    ReplyDTO read(int rno);

    // 3. 댓글 삭제 
    int delete(int rno);

    // 4. 댓글 수정 
    int update(ReplyDTO reply);

    // 5. 댓글 목록
   
    List<ReplyDTO> listOfBoard(
        @Param("bno") int bno, 
        @Param("skip") int skip, 
        @Param("size") int size
    );

    // 6. 전체 댓글 수
  
    int countOfBoard(@Param("bno") int bno);
}