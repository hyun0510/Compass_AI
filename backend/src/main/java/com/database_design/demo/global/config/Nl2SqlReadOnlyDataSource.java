package com.database_design.demo.global.config;

import com.zaxxer.hikari.HikariDataSource;
import javax.sql.DataSource;

/**
 * 자연어 질의(NL2SQL)가 만든 SQL 을 실행할 조회 전용 커넥션.
 *
 * <p>앱의 기본 DataSource 와 다른 계정(V8 마이그레이션의 조회 전용 계정)으로 접속한다.
 * DataSource 빈을 하나 더 등록하면 Spring Boot 의 기본 DataSource 자동 설정이 꺼지므로,
 * DataSource 가 아닌 이 감싼 타입으로 등록한다.
 *
 * @param dataSource 생성된 SQL 을 실행할 커넥션
 * @param owned      이 객체가 직접 만든 풀이면 true. 앱 종료 때 그 풀만 닫는다
 */
public record Nl2SqlReadOnlyDataSource(DataSource dataSource, boolean owned) implements AutoCloseable {

    @Override
    public void close() {
        if (owned && dataSource instanceof HikariDataSource hikari) {
            hikari.close();
        }
    }
}
