package com.database_design.demo.domain.nl2sql.service;

import com.database_design.demo.domain.nl2sql.dto.NlQueryResponse;
import com.fasterxml.jackson.annotation.JsonCreator;
import com.fasterxml.jackson.annotation.JsonProperty;
import java.util.ArrayList;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;

/**
 * nl_queries.result_snapshot 에 저장하는 결과 표.
 * { "columns": [...], "rows": [[...], ...], "truncated": false } 형태다.
 * 행마다 컬럼 이름을 반복하지 않으려고 값만 columns 순서대로 담는다.
 *
 * <p>truncated 는 질문 내역을 다시 열 때도 "상위 N개만 표시"라는 같은 안내가 나오게 하려고 함께 저장한다.
 * 이 필드가 없던 때 저장된 스냅샷은 false 로 읽히는데, 그 시절에는 잘림 표시 자체가 없었으므로 맞는 값이다.
 */
record ResultSnapshot(List<String> columns, List<List<Object>> rows, boolean truncated) {

    /**
     * JSON 에서 읽을 때 쓰는 생성자. truncated 가 없으면 false 로 본다.
     *
     * <p>이 필드가 생기기 전에 저장된 스냅샷에는 키 자체가 없다. Jackson 은 기본 설정에서 없는 값을
     * boolean 에 넣지 못해 예외를 내므로(FAIL_ON_NULL_FOR_PRIMITIVES), 그대로 두면 예전 질문 내역을
     * 다시 열 때 전부 실패한다. 전역 설정을 바꾸는 대신 이 타입에서만 받아 준다.
     */
    @JsonCreator
    static ResultSnapshot of(@JsonProperty("columns") List<String> columns,
            @JsonProperty("rows") List<List<Object>> rows,
            @JsonProperty("truncated") Boolean truncated) {
        return new ResultSnapshot(columns, rows, Boolean.TRUE.equals(truncated));
    }

    static ResultSnapshot from(NlQueryResponse response) {
        List<List<Object>> rows = new ArrayList<>(response.rows().size());
        for (Map<String, Object> row : response.rows()) {
            List<Object> values = new ArrayList<>(response.columns().size());
            for (String column : response.columns()) {
                values.add(row.get(column));
            }
            rows.add(values);
        }
        return new ResultSnapshot(response.columns(), rows, response.truncated());
    }

    /** POST /query 응답과 같은 { 컬럼명: 값 } 행으로 되돌린다. */
    NlQueryResponse toResponse(String question, String sql, Long queryId) {
        List<Map<String, Object>> restored = new ArrayList<>(rows.size());
        for (List<Object> values : rows) {
            Map<String, Object> row = new LinkedHashMap<>();
            for (int i = 0; i < columns.size(); i++) {
                row.put(columns.get(i), i < values.size() ? values.get(i) : null);
            }
            restored.add(row);
        }
        return new NlQueryResponse(question, sql, columns, restored, restored.size(), queryId, truncated);
    }
}
