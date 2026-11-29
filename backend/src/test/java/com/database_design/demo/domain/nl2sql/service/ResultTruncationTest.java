package com.database_design.demo.domain.nl2sql.service;

import static org.assertj.core.api.Assertions.assertThat;

import com.database_design.demo.domain.nl2sql.dto.NlQueryResponse;
import java.util.ArrayList;
import java.util.List;
import java.util.Map;
import org.junit.jupiter.api.DisplayName;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.params.ParameterizedTest;
import org.junit.jupiter.params.provider.CsvSource;

/**
 * 결과 행 수 상한과 잘림 표시를 고정한다 (이슈 #45).
 *
 * <p>상한만큼 나온 결과와 잘린 결과는 행 수가 같아서 구분되지 않는다. 그래서 상한보다 1행 더 읽어 두고
 * 그 행이 왔는지로 판단한다. 이 구분이 없으면 화면은 "100개가 전부"라고 보여 주고,
 * 평가 채점은 정답 집합과 크기가 달라 멀쩡한 SQL 을 오답으로 처리한다.
 */
class ResultTruncationTest {

    private static final List<String> COLUMNS = List.of("module_id");

    private static List<Map<String, Object>> rows(int count) {
        List<Map<String, Object>> rows = new ArrayList<>(count);
        for (int i = 0; i < count; i++) {
            rows.add(Map.of("module_id", (long) i));
        }
        return rows;
    }

    @ParameterizedTest(name = "상한 100 에 {0}행을 읽으면 {1}행을 돌려주고 truncated={2}")
    @CsvSource({
            "0,   0,   false",
            "99,  99,  false",
            "100, 100, false",   // 딱 상한. 잘린 것이 아니다
            "101, 100, true"     // 1행 더 읽혔다 = 뒤에 더 있다
    })
    void marksTruncationOnlyWhenMoreRowsExist(int read, int expectedRows, boolean expectedTruncated) {
        NlQueryResponse response =
                Nl2SqlService.trimToLimit("질문", "SELECT 1", COLUMNS, rows(read), 100);

        assertThat(response.rows()).hasSize(expectedRows);
        assertThat(response.rowCount()).isEqualTo(expectedRows);
        assertThat(response.truncated()).isEqualTo(expectedTruncated);
    }

    @Test
    @DisplayName("잘릴 때 더 읽은 행은 응답에 들어가지 않는다")
    void doesNotLeakTheExtraRow() {
        NlQueryResponse response =
                Nl2SqlService.trimToLimit("질문", "SELECT 1", COLUMNS, rows(101), 100);

        // 마지막으로 돌려주는 행은 99번(0부터 센 100번째)이어야 한다. 100번은 존재 여부만 쓰고 버린다.
        assertThat(response.rows().get(99)).containsEntry("module_id", 99L);
        assertThat(response.rows()).noneMatch(row -> row.get("module_id").equals(100L));
    }

    @Test
    @DisplayName("상한을 바꾸면 그 값으로 자른다")
    void respectsConfiguredLimit() {
        NlQueryResponse response =
                Nl2SqlService.trimToLimit("질문", "SELECT 1", COLUMNS, rows(11), 10);

        assertThat(response.rowCount()).isEqualTo(10);
        assertThat(response.truncated()).isTrue();
    }

    @Test
    @DisplayName("잘리지 않았으면 읽은 행을 그대로 돌려준다")
    void keepsColumnsAndRowsWhenNotTruncated() {
        List<Map<String, Object>> read = rows(3);

        NlQueryResponse response = Nl2SqlService.trimToLimit("질문", "SELECT 1", COLUMNS, read, 100);

        assertThat(response.columns()).isEqualTo(COLUMNS);
        assertThat(response.rows()).isEqualTo(read);
    }
}
