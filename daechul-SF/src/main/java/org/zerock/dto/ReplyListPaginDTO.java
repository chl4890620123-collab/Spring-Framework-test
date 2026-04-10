package org.zerock.dto;

import java.util.List;
import java.util.stream.Collectors;
import java.util.stream.IntStream;
import lombok.Data;

@Data
public class ReplyListPaginDTO {
    // 1. 댓글 데이터 목록
    private List<ReplyDTO> replyDTOList;

    // 2. 페이징 관련 정보
    private int totalCount; // 전체 댓글 수
    private int page;       // 현재 페이지
    private int size;       // 페이지당 댓글 수

    // 3. 화면 하단 페이지 번호 계산용 변수
    private int start;      // 시작 페이지 번호
    private int end;        // 끝 페이지 번호
    private boolean prev;   // 이전 버튼 표시 여부
    private boolean next;   // 다음 버튼 표시 여부
    
    private List<Integer> pageNums; // 화면에 뿌릴 페이지 번호 리스트

    // 생성자에서 페이징 로직 자동 계산 (게시판과 동일한 로직)
    public ReplyListPaginDTO(List<ReplyDTO> replyDTOList, int totalCount, int page, int size) {
        this.replyDTOList = replyDTOList;
        this.totalCount = totalCount;
        this.page = page;
        this.size = size;

        // 페이징 계산 공식
        this.end = (int)(Math.ceil(page / 10.0)) * 10;
        this.start = this.end - 9;
        
        int realEnd = (int)(Math.ceil((totalCount * 1.0) / size));
        
        if (realEnd < this.end) {
            this.end = realEnd;
        }
        
        this.prev = this.start > 1;
        this.next = this.end < realEnd;
        
        this.pageNums = IntStream.rangeClosed(start, end)
                                 .boxed()
                                 .collect(Collectors.toList());
    }
}