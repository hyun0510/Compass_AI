package com.database_design.demo.domain.nl2sql.service;

import static org.assertj.core.api.Assertions.assertThat;

import com.database_design.demo.domain.nl2sql.dto.NlQueryResponse;
import java.math.BigDecimal;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import org.junit.jupiter.api.DisplayName;
import org.junit.jupiter.api.Test;
import tools.jackson.databind.ObjectMapper;
import tools.jackson.databind.json.JsonMapper;

/**
 * 질문 내역을 다시 열었을 때 처음 응답과 같은 표가 나와야 한다.
 */
class ResultSnapshotTest {

    private final ObjectMapper objectMapper = JsonMapper.builder().build();

    @Test
    @DisplayName("저장한 스냅샷을 되돌리면 컬럼 순서와 값이 처음 응답과 같다")
    void roundTrip() {
        Map<String, Object> row = new LinkedHashMap<>();
        row.put("module_id", 3L);
        row.put("name", "Ryzen 5 7600");
        row.put("price", new BigDecimal("259000"));
        row.put("has_graphics", true);
        row.put("socket", null);
        NlQueryResponse original = new NlQueryResponse("질문", "SELECT 1",
                List.of("module_id", "name", "price", "has_graphics", "socket"), List.of(row), 1, null, false);

        String json = objectMapper.writeValueAsString(ResultSnapshot.from(original));
        NlQueryResponse restored = objectMapper.readValue(json, ResultSnapshot.class)
                .toResponse("질문", "SELECT 1", 10L);

        // 행은 컬럼 이름 없이 값 배열로 저장한다.
        assertThat(json).contains("\"rows\":[[3,\"Ryzen 5 7600\",259000,true,null]]");
        assertThat(restored.columns()).isEqualTo(original.columns());
        assertThat(restored.rows().get(0).keySet()).containsExactly("module_id", "name", "price", "has_graphics",
                "socket");
        assertThat(restored.rows().get(0)).containsEntry("name", "Ryzen 5 7600").containsEntry("socket", null);
        assertThat(restored.rowCount()).isEqualTo(1);
        assertThat(restored.queryId()).isEqualTo(10L);
    }

    @Test
    @DisplayName("결과가 0행이어도 컬럼은 남는다")
    void emptyResult() {
        NlQueryResponse original = new NlQueryResponse("질문", "SELECT 1", List.of("name"), List.of(), 0, null, false);

        NlQueryResponse restored = objectMapper.readValue(
                objectMapper.writeValueAsString(ResultSnapshot.from(original)), ResultSnapshot.class)
                .toResponse("질문", "SELECT 1", 1L);

        assertThat(restored.columns()).containsExactly("name");
        assertThat(restored.rows()).isEmpty();
    }

    @Test
    @DisplayName("잘림 표시도 함께 저장돼, 내역을 다시 열어도 같은 안내가 나온다")
    void keepsTruncatedFlag() {
        NlQueryResponse original = new NlQueryResponse("질문", "SELECT 1", List.of("name"),
                List.of(Map.of("name", "a")), 1, null, true);

        String json = objectMapper.writeValueAsString(ResultSnapshot.from(original));
        NlQueryResponse restored = objectMapper.readValue(json, ResultSnapshot.class)
                .toResponse("질문", "SELECT 1", 7L);

        assertThat(json).contains("\"truncated\":true");
        assertThat(restored.truncated()).isTrue();
    }

    @Test
    @DisplayName("잘림 표시가 없던 때 저장된 스냅샷은 false 로 읽는다")
    void readsOldSnapshotWithoutTruncatedField() {
        // 이 필드가 생기기 전 nl_queries 에 쌓인 JSON. 그때는 잘림 표시 자체가 없었으므로 false 가 맞다.
        String oldJson = "{\"columns\":[\"name\"],\"rows\":[[\"a\"]]}";

        NlQueryResponse restored = objectMapper.readValue(oldJson, ResultSnapshot.class)
                .toResponse("질문", "SELECT 1", 7L);

        assertThat(restored.truncated()).isFalse();
        assertThat(restored.rowCount()).isEqualTo(1);
    }
}
