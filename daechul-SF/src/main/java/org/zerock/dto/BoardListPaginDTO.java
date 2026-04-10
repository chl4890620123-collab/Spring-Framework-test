package org.zerock.dto;

import java.util.List;
import java.util.stream.Collectors;
import java.util.stream.IntStream;
import lombok.Data;

@Data
public class BoardListPaginDTO {
    private List<BoardDTO> boardDTOList;
    private int totalCount;
    private int page;
    private int size;
    
    private int start;
    private int end;
    private boolean prev;
    private boolean next;
    private List<Integer> pageNums;

    private String types;
    private String keyword;


    public BoardListPaginDTO(List<BoardDTO> boardDTOList, int totalCount, int page, int size, String types, String keyword) {
        this.boardDTOList = boardDTOList;
        this.totalCount = totalCount;
        this.page = page;
        this.size = size;
        this.types = types;      
        this.keyword = keyword;   

        this.end = (int)(Math.ceil(page / 10.0)) * 10;
        this.start = this.end - 9;
        
        int realEnd = (int)(Math.ceil((totalCount * 1.0) / size));
        if (realEnd < this.end) {
            this.end = realEnd;
        }
        this.prev = this.start > 1;
        this.next = this.end < realEnd;
        this.pageNums = IntStream.rangeClosed(start, end).boxed().collect(Collectors.toList());
    }
}