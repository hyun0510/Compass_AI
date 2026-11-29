# Compass AI

**처리 가능 여부 판정과 무결성 제약을 적용한 자연어 요구사항 기반 AI PC 견적 추천 시스템**

국립공주대학교 **데이터베이스 설계** 과목 프로젝트입니다.

사용 목적과 예산, 사용할 프로그램을 **자연어로 입력하면** 조건에 맞는 부품을 조회하고 견적을 추천합니다. 하드웨어 지식이 없어도, DB 질의 방법을 몰라도 쓸 수 있게 하는 것이 목표입니다.

부품 사이트를 컨셉으로 잡았지만 **구매로 이어지는 로직은 구현하지 않습니다.** 대신 두 가지에 집중합니다.

1. **부품 호환성을 DB가 보장한다.** 조립이 불가능한 조합은 제약조건이 저장 단계에서 막고, 조립은 되지만 성능이 떨어지는 조합은 경고로 알립니다.
2. **답할 수 없는 질문을 SQL 생성 전에 가려낸다.** LLM 은 DB 로 답할 수 없는 질문에도 그럴듯한 SQL 을 만들어 내기 때문입니다.

---

## 구성

네 개의 컨테이너를 Docker Compose 로 함께 띄웁니다.

| 서비스 | 기술 | 포트 | 역할 |
|---|---|---|---|
| `frontend` | React 19.2 · Vite 8.3 · Tailwind 4 · Nginx 1.27 | 3000 | 검색·추천·장바구니·마이페이지 |
| `backend` | Java 17 · Spring Boot 4.1.1 · JPA · Flyway | 8080 | REST API, 질문 판정, 생성된 SQL 실행, 질문 내역 |
| `nl2sql` | Python 3.11 · FastAPI · LangGraph · ChromaDB | 8000 (내부) | 자연어 → SQL 생성 |
| `mysql` | MySQL 8.4 (InnoDB, utf8mb4) | 3307 | 데이터 |

외부 서비스로 **질문 판정에 TypeSafe Jev**, **SQL 생성에 `openai/gpt-oss-120b`**(Cerebras, 초기에는 Groq)를 호출합니다.

```
브라우저 ──> frontend ──> backend ──┬──> Jev           (처리 가능 여부 판정)
                                    ├──> nl2sql ──> LLM (SQL 생성)
                                    └──> mysql         (생성된 SQL 실행)
```

**SQL 을 실행하는 쪽은 backend 입니다.** nl2sql 은 SQL 문자열만 돌려줍니다. 실행하는 주체가 실행 여부도 결정하게 하려는 것이고, 거절할 질문에서는 nl2sql 호출과 벡터 검색, LLM 생성을 모두 건너뜁니다.

---

## 빠른 시작

Docker Desktop 이 필요합니다. 설치부터는 [CONTRIBUTING.md](CONTRIBUTING.md) 에 더 자세히 적혀 있습니다.

### 1. 환경 변수

루트에 `.env` 를 만듭니다. **이 파일은 커밋하지 않습니다.**

```dotenv
CEREBRAS_API_KEY=...    # SQL 생성 LLM. 없으면 GROQ_API_KEY 로 같은 모델을 쓴다
GROQ_API_KEY=...
TYPESAFE_API_KEY=...    # 질문 판정. 비어 있으면 판정을 건너뛰고 바로 생성한다

# 선택
NL2SQL_PROMPT_MODE=schema   # schema(기본) | simple — 평가에서 프롬프트 효과를 비교할 때 쓴다
LANGSMITH_TRACING=false     # 생성 과정을 LangSmith 로 추적할 때
LANGSMITH_API_KEY=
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
| ① 질문 | frontend → backend | 추천 견적 화면의 질문과 간편 입력(용도·예산·프로그램) |
| ② 판정 | backend → Jev | DB 조회로 답할 수 있는 질문인지 분류. 거절되면 ③ 이후를 건너뛴다 |
| ③ 생성 요청 | backend → nl2sql | 통과한 질문만 넘긴다 |
| ④ 생성 | nl2sql | 권장 사양·용도 판단 → 스키마·예시 검색(RAG) → LLM 이 SELECT 생성 |
| ⑤ 검증 | nl2sql | 금지어 검사와 MySQL `EXPLAIN`. 실패하면 최대 3회 재생성 |
| ⑥ 실행·기록 | backend | 읽기 전용으로 실행(최대 100행, 10초) 후 `nl_queries` 에 기록 |
| ⑦ 결과 | backend → frontend | 부품 목록이나 견적으로 표시 |

**거절은 확신도가 임계값 이상일 때만 합니다.** 답할 수 있는 질문을 막는 오거절이 가장 큰 위험이라, 판단이 애매하면 그냥 생성해 봅니다. 판정이 실패하거나 키가 없으면 판정 없이 진행합니다.

결과가 100행을 넘으면 잘라내고 응답에 `truncated` 로 알립니다. 행 수만으로는 "딱 100개"와 "잘린 것"을 구분할 수 없기 때문입니다.

자세한 설계는 [docs/nl2sql-flow.md](docs/nl2sql-flow.md) 와 [ADR 0001·0003·0004](docs/adr/) 에 있습니다.

---

## 데이터베이스

스키마는 **Flyway 가 소유**하고 JPA 는 검증만 합니다(`ddl-auto: validate`).

| 마이그레이션 | 내용 |
|---|---|
| `V1` | 사용자 |
| `V2`~`V4` | 부품. 공통 테이블 `modules` + 종류별 상세 테이블 8개 (1:1 식별 관계) |
| `V5` | 자연어 질의 기록 (`nl_queries`, `nl_query_modules`) |
| `V6` | 부품 성능 점수 |
| `V7` | 부품 제약조건과 호환성 스키마 |
| `V8` | nl2sql 전용 **조회 전용 DB 계정** |

### 호환성을 거는 세 갈래

| 갈래 | 방법 | 예 |
|---|---|---|
| **A** 단일 부품 정합성 | 소켓·메모리 규격·칩셋을 조회 테이블로 고정하고 FK 로 참조 | 존재하지 않는 칩셋·소켓 조합은 저장할 수 없다 |
| **B** 부품 간 하드 규칙 (B1~B9) | `builds` 에 스펙을 복사해 두고 복합 FK + CHECK | CPU 소켓 ≠ 보드 소켓이면 저장 자체가 안 된다 |
| **W** 경고 (W1~W5) | `warning_rules` 와 경고 뷰 | 램 1개면 싱글 채널이라 경고하고 추천 순위를 낮춘다 |

견적을 저장하기 전에 화면에서 호환 부품만 보여 주려면 제약조건만으로는 부족합니다(저장을 시도해야 위반을 알 수 있으니까요). 그래서 **호환되는 부품 쌍만 돌려주는 판별 뷰**를 함께 둡니다 — `v_cpu_board_compat`, `v_ram_board_compat`, `v_cpu_ram_compat`, `v_gpu_power_compat`. 자연어 질의가 만드는 SQL 도 이 뷰를 씁니다.

### 생성된 SQL 은 조회 전용 계정으로 실행합니다

`V8` 이 만드는 `nl2sql_ro` 계정은 **부품·조회 테이블과 호환 판별 뷰의 SELECT 만** 할 수 있습니다. `users`·`nl_queries`·`builds` 조회와 모든 쓰기는 막힙니다.

8차 테스트에서 "비밀번호가 저장된 테이블 알려줘"가 `SELECT user_id, password FROM users` 로 실행됐기 때문입니다. **판정과 프롬프트로는 우회 표현을 막지 못합니다.** 권한으로 막아야 합니다.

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

같은 질문 세트를 반복해 돌리는 방식으로 품질을 추적합니다.

```bash
python tools/nl2sql_eval.py "docs/test/test 7/test_7_questions.json"
```

실행 중인 백엔드로 질문을 하나씩 보내고, 응답과 백엔드 로그에서 판정·확신도·생성 SQL·재시도 횟수·단계별 지연을 모아 실행 폴더에 `report.md` 와 `results.csv` 로 남깁니다. 정답 SQL 을 적어 두면 **같은 DB 에서 실행한 결과 집합을 비교**해 채점까지 합니다.

실험은 **질문과 예측을 실행 전에 고정**하고, 한 차수에 한 가지만 바꾸며, 같은 세트로 차수를 비교합니다. 개선이 질문을 외운 결과가 아닌지 확인하려고 실패를 보지 않고 만든 별도 세트로 따로 평가합니다.

### 고정 세트 (정답 SQL 40개 × 2회)

| 차수 | 변경 내용 | 정답 결과 일치 |
|---|---|---|
| 기준선 | — | 70/80 (87.5%) |
| 개선 후 | 스키마 설명에 저장값 형식과 값 표기 규칙 추가 | **78/80 (97.5%)** |

오답 10건 중 8건이 **질문의 표현을 DB 의 저장값으로 옮기지 못한 경우**였습니다. "4K 모니터"를 `resolution = '3840x2160'` 으로 찾았지만 저장값은 `'4K UHD (3840x2160)'` 입니다.

### 난이도별 Prompting 비교 (새 질문 62개)

| 난이도 | Simple | 보강 | 차이 |
|---|---|---|---|
| Level 1 (단순 조건) | 95% | 100% | +5%p |
| Level 2 (JOIN·집계) | 100% | 100% | 0 |
| Level 3 (용어 해석·업무 규칙) | 27% | 55% | **+28%p** |
| 전체 | 73% | 84% | +11%p |

스키마 보강의 효과는 **Level 3 에 집중**됩니다. JOIN 경로는 `module_id` 같은 컬럼 이름만으로도 추론되기 때문입니다.

**답할 수 있는 질문을 잘못 거절한 경우는 모든 차수에서 0건입니다.** 응답 시간은 판정 평균 0.19초, SQL 생성 평균 0.86초, DB 실행 수 ms 입니다.

차수별 결과는 [docs/test/nl2sql-실험-종합.md](docs/test/nl2sql-실험-종합.md) 에 모아 두었습니다.

### 남은 과제

- **견적 질문의 정확도가 가장 낮습니다.** 프롬프트에 규칙을 넣어도 LLM 이 매번 따르지 않습니다. 검증된 SQL 템플릿에 예산과 조건만 채우는 방식을 검토 중입니다.
- 부품 데이터를 약 3,000개로 늘린 뒤 같은 세트로 다시 평가하는 작업이 진행 중입니다.

---

## 디렉터리

```
backend/     Spring Boot. domain/{user,modules,nl2sql} + global/{config,error}
             src/main/resources/db/migration/  Flyway V1~V8
             src/main/resources/db/seed/       부품 더미 데이터
frontend/    React. pages/ api/ recommendation/ cart/ auth/
nl2sql/      FastAPI + LangGraph
             src/nodes/   그래프 노드 (스키마 검색, SQL 생성, 검증 …)
             data/        schema_docs.json, few_shot_examples.json, program_specs.json
             vectordb/    ChromaDB (커밋한다. 없으면 컨테이너가 다시 만든다)
tools/       nl2sql_eval.py  품질 평가 실행기
             erd_gen.py      ERD (.drawio + PNG)
             arch_gen.py     시스템 구조도
             seed_gen.py · module_gen.py  부품 더미 데이터 생성
docs/        ADR, 스키마 설계, 시스템 설계, 실험 결과, 트러블슈팅, 보고서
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
| [docs/study/](docs/study/) | 관련 논문 정리와 보고서 관련연구 초안 |
| [docs/troubleshooting/](docs/troubleshooting/) | 겪은 문제와 조치 |
| [docs/issues/guide.md](docs/issues/guide.md) | 이슈·커밋·PR 규칙 |

### 커밋과 PR

커밋 메시지는 `#<이슈번호>/<타입>(<범위>): <내용>` 형식입니다.

```
#29/fix(nl2sql): 견적 조합 요청을 거절하지 않는다
```

PR 은 `main` 이 아니라 **`dev` 를 대상으로** 보냅니다.
