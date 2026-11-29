package com.database_design.demo.global.config;

import com.zaxxer.hikari.HikariDataSource;
import java.time.Duration;
import javax.sql.DataSource;
import lombok.extern.slf4j.Slf4j;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;
import org.springframework.http.client.SimpleClientHttpRequestFactory;
import org.springframework.web.client.RestClient;

// 자연어 → SQL 변환 서비스(nl2sql, FastAPI) 호출용 클라이언트와, 생성된 SQL 을 실행할 조회 전용 커넥션
@Slf4j
@Configuration
public class Nl2SqlConfig {

    @Bean
    public RestClient nl2sqlRestClient(
            @Value("${nl2sql.base-url}") String baseUrl,
            @Value("${nl2sql.connect-timeout}") Duration connectTimeout,
            @Value("${nl2sql.read-timeout}") Duration readTimeout) {
        SimpleClientHttpRequestFactory requestFactory = new SimpleClientHttpRequestFactory();
        requestFactory.setConnectTimeout(connectTimeout);
        // LLM 호출 + 검증 재시도(최대 3회)까지 기다려야 하므로 넉넉하게 잡는다.
        requestFactory.setReadTimeout(readTimeout);

        return RestClient.builder()
                .baseUrl(baseUrl)
                .requestFactory(requestFactory)
                .build();
    }

    /**
     * 생성된 SQL 을 조회 전용 계정(V8 마이그레이션)으로 실행한다. 프롬프트·판정으로는 민감 테이블 조회를 막을 수 없어
     * DB 권한으로 막는다 (docs/test/test 8/test_8_result.md 6장).
     *
     * <p>계정 이름을 비워 두면 앱 계정으로 실행한다. 사용자 테이블까지 조회되므로 개발 편의용일 뿐이고, 경고를 남긴다.
     */
    @Bean
    public Nl2SqlReadOnlyDataSource nl2sqlReadOnlyDataSource(
            DataSource appDataSource,
            @Value("${spring.datasource.url:}") String url,
            @Value("${nl2sql.datasource.username:}") String username,
            @Value("${nl2sql.datasource.password:}") String password) {
        if (username.isBlank() || url.isBlank()) {
            log.warn("nl2sql.datasource.username 이 비어 있어 생성된 SQL 을 앱 계정으로 실행합니다. "
                    + "users 등 사용자 데이터도 조회될 수 있습니다. NL2SQL_DB_USER 를 설정하세요.");
            return new Nl2SqlReadOnlyDataSource(appDataSource, false);
        }

        HikariDataSource dataSource = new HikariDataSource();
        dataSource.setPoolName("nl2sql-readonly");
        dataSource.setJdbcUrl(url);
        dataSource.setUsername(username);
        dataSource.setPassword(password);
        // 계정 권한(SELECT 만)이 1차 방어이고, 커넥션도 읽기 전용으로 연다.
        dataSource.setReadOnly(true);
        dataSource.setMaximumPoolSize(5);
        log.info("생성된 SQL 은 조회 전용 계정 {} 으로 실행합니다.", username);
        return new Nl2SqlReadOnlyDataSource(dataSource, true);
    }
}
