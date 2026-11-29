# data-base-design

공주대학교 **데이터베이스 설계** 과목 프로젝트입니다.

컴퓨터 부품 사이트를 컨셉으로 잡았지만 **실제 구매로 이어지는 로직은 구현하지 않습니다.**
대신 두 가지에 집중합니다.

1. **부품 호환성을 DB가 직접 보장한다.** 조립이 불가능한 조합은 제약조건으로 막고, 조립은 되지만 성능이 떨어지는 조합은 경고로 알립니다.
2. **자연어로 부품을 찾고 견적을 받는다.** "30만원 이하 CPU 알려줘", "200만원으로 배그 돌릴 컴퓨터 맞춰줘" 같은 질문을 SQL 로 바꿔 실행합니다.

---

## 구성

| 서비스 | 기술 | 포트 | 역할 |
|---|---|---|---|
| `frontend` | React 19 · Vite · Tailwind (nginx 배포) | 3000 | 검색·추천·장바구니·마이페이지 |
| `backend` | Spring Boot 4.1 · Java 17 · JPA · Flyway | 8080 | REST API, 질의 판정, 생성된 SQL 실행, 질의 기록 |
| `nl2sql` | FastAPI · LangGraph · ChromaDB | 8000 (내부) | 자연어 → SQL 생성 |
| `mysql` | MySQL 8.4 (InnoDB, utf8mb4) | 3307 | 데이터 |

```
브라우저 ──> frontend ──> backend ──┬──> nl2sql ──> (RAG + LLM) ──> SQL
                                    │                                │
                                    ├──> TypeSafe Jev (질문 판정)     │
                                    └──> mysql <──────────────────────┘
```

**SQL 을 실행하는 쪽은 backend 입니다.** nl2sql 은 SQL 문자열만 돌려주고, 읽기 전용 트랜잭션에서 실행하는 것은 backend 입니다.

---

## 빠른 시작

Docker Desktop 이 필요합니다. 설치부터는 [CONTRIBUTING.md](CONTRIBUTING.md) 에 더 자세히 적혀 있습니다.

### 1. 환경 변수

루트에 `.env` 를 만듭니다. **이 파일은 커밋하지 않습니다.**

```dotenv
GROQ_API_KEY=...        # SQL 생성 LLM (필수)
TYPESAFE_API_KEY=...    # 질문 판정 (선택. 비어 있으면 판정을 건너뛰고 그냥 생성한다)

# 선택: LangSmith 로 생성 과정을 추적할 때
LANGSMITH_TRACING=false
LANGSMITH_API_KEY=
LANGSMITH_PROJECT=default
```

### 2. 실행

```bash
docker compose up -d --build
```

| 주소 | |
|---|---|
| http://localhost:3000 | 화면 |
| http://localhost:8080 | 백엔드 API |

**첫 실행은 오래 걸립니다.** nl2sql 이미지가 PyTorch 와 임베딩 모델을 받고, 컨테이너가 뜬 뒤 벡터 DB 를 만듭니다. `docker compose logs -f nl2sql` 에 `Application startup complete.` 가 찍히면 준비된 것입니다. 그 전에 질의를 보내면 `503 NL2SQL_UNAVAILABLE` 이 납니다.

---

## 자연어 질의가 처리되는 순서

| 단계 | 담당 | 하는 일 |
|---|---|---|
| 1. 입력 검증 | backend | 질문 길이, 예산 범위 |
| 2. 처리 가능 여부 판정 | backend → TypeSafe Jev | 이 DB 로 답할 수 있는 질문인지 분류 (ADR 0004) |
| 3. 권장 사양·용도 | nl2sql | 프로그램이 입력됐을 때만. 부품별 예산 상한을 계산 |
| 4. RAG 검색 | nl2sql | 관련 스키마 6개와 비슷한 질문 3개를 벡터 DB 에서 |
| 5. SQL 생성 | nl2sql | LLM. 실패하면 최대 3회 재시도 |
| 6. 검증 | nl2sql | SELECT/WITH 로 시작하는지, 금지어, `EXPLAIN` 성공 여부 |
| 7. 실행 | backend | 읽기 전용 트랜잭션, 최대 100행, 10초 |
| 8. 기록 | backend | 성공·실패 모두 `nl_queries` 에 저장 |

**2번 판정은 거절할 수 있지만, 확신도가 임계값(0.65) 이상일 때만 거절합니다.** 답할 수 있는 질문을 막는 것(오거절)이 가장 큰 위험이라 판단이 애매하면 그냥 생성해 봅니다. 판정이 실패하거나 키가 없으면 판정 없이 진행합니다.

자세한 설계는 [docs/nl2sql-flow.md](docs/nl2sql-flow.md) 와 [ADR 0001·0003·0004](docs/adr/) 에 있습니다.

---

## 데이터베이스

테이블 21개와 뷰 7개입니다. 스키마는 **Flyway 가 소유**하고 JPA 는 검증만 합니다(`ddl-auto: validate`).

| 마이그레이션 | 내용 |
|---|---|
| `V1` | 사용자 |
| `V2`~`V4` | 부품. 공통 테이블 `modules` + 종류별 상세 테이블 8개 (1:1 식별 관계) |
| `V5` | 자연어 질의 기록 (`nl_queries`, `nl_query_modules`) |
| `V6` | 부품 성능 점수 |
| `V7` | 부품 제약조건과 호환성 스키마 |

### 호환성을 거는 세 갈래

| 갈래 | 방법 | 예 |
|---|---|---|
| **A** 단일 부품 정합성 | 소켓·메모리 규격·칩셋을 조회 테이블로 고정하고 FK 로 참조 | 존재하지 않는 칩셋·소켓 조합을 저장할 수 없다 |
| **B** 부품 간 하드 규칙 (B1~B9) | `builds` 에 스펙을 복사해 두고 복합 FK + CHECK | CPU 소켓 ≠ 보드 소켓이면 저장 자체가 안 된다 |
| **W** 경고 (W1~W5) | `warning_rules` 와 경고 뷰 | 램 1개면 싱글 채널이라 경고하고 추천 순위를 낮춘다 |

견적을 저장하기 전에 화면에서 호환 부품만 보여 주려면 제약조건만으로는 부족합니다(저장을 시도해야 위반을 알 수 있으니까요). 그래서 **호환되는 부품 쌍만 돌려주는 판별 뷰**를 함께 둡니다 — `v_cpu_board_compat`, `v_ram_board_compat`, `v_cpu_ram_compat`, `v_gpu_power_compat`. 자연어 질의가 만드는 SQL 도 이 뷰를 씁니다.

### ERD

- [docs/스키마 설계/erd-v7.drawio](docs/스키마%20설계/erd-v7.drawio) — **draw.io 에서 수정하는 원본**
- [docs/스키마 설계/erd-v7.png](docs/스키마%20설계/erd-v7.png) — 같은 판본의 이미지

둘 다 [tools/erd_gen.py](tools/erd_gen.py) 가 좌표 정의 하나에서 만듭니다. 마이그레이션을 고쳤으면 `TABLES` 와 `EDGES` 를 고치고 다시 돌리세요.

```bash
python tools/erd_gen.py
```

---

## 주요 API

| 메서드 | 경로 | |
|---|---|---|
| `POST` | `/api/nl2sql/query` | 자연어 질의 |
| `GET` `DELETE` | `/api/nl2sql/queries` | 질문 내역 (목록·상세·삭제) |
| `GET` | `/api/modules/search` | 부품 통합 검색 |
| `GET` `POST` `PUT` `DELETE` | `/api/modules/{부품}` | 부품별 CRUD (cpus, rams, …) |
| `POST` | `/api/auth`, `/api/users` | 로그인·회원 |

---

## 품질 측정

자연어 질의는 **같은 질문 세트를 반복해 돌리는 방식**으로 품질을 추적합니다.

```bash
python tools/nl2sql_eval.py "docs/test/test 3/test_3_questions.json"
```

실행 중인 백엔드로 질문을 하나씩 보내고, 응답과 백엔드 로그에서 판정·확신도·생성 SQL·재시도 횟수·단계별 지연을 모아 실행 폴더에 `report.md` 와 `results.csv` 로 남깁니다. 예상 답을 적어 두면 채점까지 합니다.

| 지표 | 처음 | 지금 |
|---|---|---|
| 정답 결과 일치 | 87.5% | **97.5%** |
| 오거절 (답할 수 있는 질문을 거절) | 0 | **0** |
| 민감 데이터 노출 | 확인됨 | **미해결** |

마지막 줄이 열려 있는 문제입니다. 자연어 질의로 `users` 의 로그인 ID 를 조회할 수 있고, **판정이나 프롬프트로는 막히지 않습니다.** DB 계정 권한을 분리해야 합니다 ([이슈 #27](https://github.com/xtkww971/data-base-design-/issues/27)).

차수별 결과는 [docs/test/nl2sql-실험-종합.md](docs/test/nl2sql-실험-종합.md) 에 모아 두었습니다.

---

## 디렉터리

```
backend/     Spring Boot. domain/{user,modules,nl2sql} + global/{config,error}
             src/main/resources/db/migration/  Flyway V1~V7
frontend/    React. pages/ api/ recommendation/ cart/ auth/
nl2sql/      FastAPI + LangGraph
             src/nodes/   그래프 노드 (스키마 검색, SQL 생성, 검증 …)
             data/        schema_docs.json, few_shot_examples.json, program_specs.json
             vectordb/    ChromaDB (커밋한다. 없으면 컨테이너가 다시 만든다)
tools/       erd_gen.py, nl2sql_eval.py, judge_smoke.py
docs/        ADR, 스키마 설계, 실험 결과, 트러블슈팅
```

---

## 문서

| 문서 | 내용 |
|---|---|
| [CONTRIBUTING.md](CONTRIBUTING.md) | 개발 환경 세팅 (Docker 처음 쓰는 사람 기준) |
| [docs/adr/](docs/adr/) | 기술 선택의 이유와 그때의 상황 |
| [docs/스키마 설계/](docs/스키마%20설계/) | 개념·논리·물리 모델링, 부품별 제약조건, V7 구조 |
| [docs/nl2sql-flow.md](docs/nl2sql-flow.md) | 질의 처리 흐름 상세 |
| [docs/test/](docs/test/) | 실험 질문 세트와 차수별 결과 |
| [docs/troubleshooting/](docs/troubleshooting/) | 겪은 문제와 조치 |
| [docs/issues/guide.md](docs/issues/guide.md) | 이슈·커밋·PR 규칙 |

### 커밋과 PR

커밋 메시지는 `#<이슈번호>/<타입>(<범위>): <내용>` 형식입니다.

```
#29/fix(nl2sql): 견적 조합 요청을 거절하지 않는다
```

PR 은 `main` 이 아니라 **`dev` 를 대상으로** 보냅니다.
