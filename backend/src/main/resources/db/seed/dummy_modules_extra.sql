-- 개발용 더미 부품 데이터 확장분. 카테고리별 225개씩 총 1800개. V7 스키마 기준.
-- dummy_modules.sql(1200개)을 넣은 DB 에 이어서 넣는다. 합치면 카테고리별 375개, 총 3000개다.
-- 다시 실행하면 같은 제품이 중복으로 들어간다. 한 번만 넣는다.
-- 생성기: tools/seed_gen.py (손으로 고치지 말고 생성기를 고쳐 다시 만든다)
--
-- 데이터 구성
-- - 모두 dummy_modules.sql 에 있는 상품의 판매 변형이다. 기존 시드의 '(벌크)', '(멀티팩)' 상품과 같은 방식이다.
-- - 이름에 태그를 붙이고 가격만 바꿨다. 태그: (벌크) (멀티팩) (병행수입) 화이트 히트싱크 무결점 (높낮이 조절) WIFI
-- - 스펙과 성능 점수는 원본 그대로다. 그래서 V7 제약조건과 스키마 설명의 값 범위가 그대로 맞는다.
-- - 메인보드 WIFI 변형은 무선랜 유무 컬럼이 없어 이름과 가격만 다르다.
-- - 하나라도 실패하면 전부 되돌리도록 한 트랜잭션으로 넣는다.

START TRANSACTION;

SET @cpu = (SELECT category_id FROM categories WHERE category_name = 'CPU');
SET @mainboard = (SELECT category_id FROM categories WHERE category_name = 'MAINBOARD');
SET @ram = (SELECT category_id FROM categories WHERE category_name = 'RAM');
SET @gpu = (SELECT category_id FROM categories WHERE category_name = 'GPU');
SET @power = (SELECT category_id FROM categories WHERE category_name = 'POWER');
SET @ssd = (SELECT category_id FROM categories WHERE category_name = 'SSD');
SET @hdd = (SELECT category_id FROM categories WHERE category_name = 'HDD');
SET @monitor = (SELECT category_id FROM categories WHERE category_name = 'MONITOR');

-- CPU (tdp_watt 단위: W, cpu_memory_clocks 단위: MT/s) — 판매 변형
INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@cpu, '인텔 코어 i3-12100 (멀티팩)', '인텔', 153000, 14000, NULL);
INSERT INTO cpus (module_id, socket, cores, threads, has_graphics, clock_speed, tdp_watt, overclockable) VALUES (LAST_INSERT_ID(), 'LGA1700', 4, 8, 1, '3.3GHz', 60, 0);
INSERT INTO cpu_memory_clocks (cpu_id, memory_spec, max_clock_2dimm, max_clock_4dimm) VALUES (LAST_INSERT_ID(), 'DDR5', 4800, 4000), (LAST_INSERT_ID(), 'DDR4', 3200, 2933);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@cpu, '인텔 코어 i3-12100F (멀티팩)', '인텔', 115000, 14000, NULL);
INSERT INTO cpus (module_id, socket, cores, threads, has_graphics, clock_speed, tdp_watt, overclockable) VALUES (LAST_INSERT_ID(), 'LGA1700', 4, 8, 0, '3.3GHz', 58, 0);
INSERT INTO cpu_memory_clocks (cpu_id, memory_spec, max_clock_2dimm, max_clock_4dimm) VALUES (LAST_INSERT_ID(), 'DDR5', 4800, 4000), (LAST_INSERT_ID(), 'DDR4', 3200, 2933);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@cpu, '인텔 코어 i3-12100F (병행수입)', '인텔', 107000, 14000, NULL);
INSERT INTO cpus (module_id, socket, cores, threads, has_graphics, clock_speed, tdp_watt, overclockable) VALUES (LAST_INSERT_ID(), 'LGA1700', 4, 8, 0, '3.3GHz', 58, 0);
INSERT INTO cpu_memory_clocks (cpu_id, memory_spec, max_clock_2dimm, max_clock_4dimm) VALUES (LAST_INSERT_ID(), 'DDR5', 4800, 4000), (LAST_INSERT_ID(), 'DDR4', 3200, 2933);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@cpu, '인텔 코어 i3-12300 (멀티팩)', '인텔', 163000, 14800, NULL);
INSERT INTO cpus (module_id, socket, cores, threads, has_graphics, clock_speed, tdp_watt, overclockable) VALUES (LAST_INSERT_ID(), 'LGA1700', 4, 8, 1, '3.5GHz', 60, 0);
INSERT INTO cpu_memory_clocks (cpu_id, memory_spec, max_clock_2dimm, max_clock_4dimm) VALUES (LAST_INSERT_ID(), 'DDR5', 4800, 4000), (LAST_INSERT_ID(), 'DDR4', 3200, 2933);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@cpu, '인텔 코어 i5-12400 (멀티팩)', '인텔', 185000, 19400, NULL);
INSERT INTO cpus (module_id, socket, cores, threads, has_graphics, clock_speed, tdp_watt, overclockable) VALUES (LAST_INSERT_ID(), 'LGA1700', 6, 12, 1, '2.5GHz', 65, 0);
INSERT INTO cpu_memory_clocks (cpu_id, memory_spec, max_clock_2dimm, max_clock_4dimm) VALUES (LAST_INSERT_ID(), 'DDR5', 4800, 4000), (LAST_INSERT_ID(), 'DDR4', 3200, 2933);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@cpu, '인텔 코어 i5-12400F (병행수입)', '인텔', 138000, 19400, NULL);
INSERT INTO cpus (module_id, socket, cores, threads, has_graphics, clock_speed, tdp_watt, overclockable) VALUES (LAST_INSERT_ID(), 'LGA1700', 6, 12, 0, '2.5GHz', 65, 0);
INSERT INTO cpu_memory_clocks (cpu_id, memory_spec, max_clock_2dimm, max_clock_4dimm) VALUES (LAST_INSERT_ID(), 'DDR5', 4800, 4000), (LAST_INSERT_ID(), 'DDR4', 3200, 2933);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@cpu, '인텔 코어 i5-12490F (벌크)', '인텔', 157000, 20400, NULL);
INSERT INTO cpus (module_id, socket, cores, threads, has_graphics, clock_speed, tdp_watt, overclockable) VALUES (LAST_INSERT_ID(), 'LGA1700', 6, 12, 0, '3.0GHz', 65, 0);
INSERT INTO cpu_memory_clocks (cpu_id, memory_spec, max_clock_2dimm, max_clock_4dimm) VALUES (LAST_INSERT_ID(), 'DDR5', 4800, 4000), (LAST_INSERT_ID(), 'DDR4', 3200, 2933);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@cpu, '인텔 코어 i5-12490F (멀티팩)', '인텔', 160000, 20400, NULL);
INSERT INTO cpus (module_id, socket, cores, threads, has_graphics, clock_speed, tdp_watt, overclockable) VALUES (LAST_INSERT_ID(), 'LGA1700', 6, 12, 0, '3.0GHz', 65, 0);
INSERT INTO cpu_memory_clocks (cpu_id, memory_spec, max_clock_2dimm, max_clock_4dimm) VALUES (LAST_INSERT_ID(), 'DDR5', 4800, 4000), (LAST_INSERT_ID(), 'DDR4', 3200, 2933);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@cpu, '인텔 코어 i5-12490F (병행수입)', '인텔', 155000, 20400, NULL);
INSERT INTO cpus (module_id, socket, cores, threads, has_graphics, clock_speed, tdp_watt, overclockable) VALUES (LAST_INSERT_ID(), 'LGA1700', 6, 12, 0, '3.0GHz', 65, 0);
INSERT INTO cpu_memory_clocks (cpu_id, memory_spec, max_clock_2dimm, max_clock_4dimm) VALUES (LAST_INSERT_ID(), 'DDR5', 4800, 4000), (LAST_INSERT_ID(), 'DDR4', 3200, 2933);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@cpu, '인텔 코어 i5-12500 (병행수입)', '인텔', 218000, 20500, NULL);
INSERT INTO cpus (module_id, socket, cores, threads, has_graphics, clock_speed, tdp_watt, overclockable) VALUES (LAST_INSERT_ID(), 'LGA1700', 6, 12, 1, '3.0GHz', 65, 0);
INSERT INTO cpu_memory_clocks (cpu_id, memory_spec, max_clock_2dimm, max_clock_4dimm) VALUES (LAST_INSERT_ID(), 'DDR5', 4800, 4000), (LAST_INSERT_ID(), 'DDR4', 3200, 2933);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@cpu, '인텔 코어 i5-12600 (멀티팩)', '인텔', 251000, 21500, NULL);
INSERT INTO cpus (module_id, socket, cores, threads, has_graphics, clock_speed, tdp_watt, overclockable) VALUES (LAST_INSERT_ID(), 'LGA1700', 6, 12, 1, '3.3GHz', 65, 0);
INSERT INTO cpu_memory_clocks (cpu_id, memory_spec, max_clock_2dimm, max_clock_4dimm) VALUES (LAST_INSERT_ID(), 'DDR5', 4800, 4000), (LAST_INSERT_ID(), 'DDR4', 3200, 2933);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@cpu, '인텔 코어 i5-12600K (멀티팩)', '인텔', 256000, 27600, NULL);
INSERT INTO cpus (module_id, socket, cores, threads, has_graphics, clock_speed, tdp_watt, overclockable) VALUES (LAST_INSERT_ID(), 'LGA1700', 10, 16, 1, '3.7GHz', 125, 1);
INSERT INTO cpu_memory_clocks (cpu_id, memory_spec, max_clock_2dimm, max_clock_4dimm) VALUES (LAST_INSERT_ID(), 'DDR5', 4800, 4000), (LAST_INSERT_ID(), 'DDR4', 3200, 2933);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@cpu, '인텔 코어 i5-12600K (병행수입)', '인텔', 245000, 27600, NULL);
INSERT INTO cpus (module_id, socket, cores, threads, has_graphics, clock_speed, tdp_watt, overclockable) VALUES (LAST_INSERT_ID(), 'LGA1700', 10, 16, 1, '3.7GHz', 125, 1);
INSERT INTO cpu_memory_clocks (cpu_id, memory_spec, max_clock_2dimm, max_clock_4dimm) VALUES (LAST_INSERT_ID(), 'DDR5', 4800, 4000), (LAST_INSERT_ID(), 'DDR4', 3200, 2933);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@cpu, '인텔 코어 i5-12600KF (멀티팩)', '인텔', 228000, 27600, NULL);
INSERT INTO cpus (module_id, socket, cores, threads, has_graphics, clock_speed, tdp_watt, overclockable) VALUES (LAST_INSERT_ID(), 'LGA1700', 10, 16, 0, '3.7GHz', 125, 1);
INSERT INTO cpu_memory_clocks (cpu_id, memory_spec, max_clock_2dimm, max_clock_4dimm) VALUES (LAST_INSERT_ID(), 'DDR5', 4800, 4000), (LAST_INSERT_ID(), 'DDR4', 3200, 2933);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@cpu, '인텔 코어 i7-12700 (벌크)', '인텔', 353000, 30500, NULL);
INSERT INTO cpus (module_id, socket, cores, threads, has_graphics, clock_speed, tdp_watt, overclockable) VALUES (LAST_INSERT_ID(), 'LGA1700', 12, 20, 1, '2.1GHz', 65, 0);
INSERT INTO cpu_memory_clocks (cpu_id, memory_spec, max_clock_2dimm, max_clock_4dimm) VALUES (LAST_INSERT_ID(), 'DDR5', 4800, 4000), (LAST_INSERT_ID(), 'DDR4', 3200, 2933);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@cpu, '인텔 코어 i7-12700 (멀티팩)', '인텔', 374000, 30500, NULL);
INSERT INTO cpus (module_id, socket, cores, threads, has_graphics, clock_speed, tdp_watt, overclockable) VALUES (LAST_INSERT_ID(), 'LGA1700', 12, 20, 1, '2.1GHz', 65, 0);
INSERT INTO cpu_memory_clocks (cpu_id, memory_spec, max_clock_2dimm, max_clock_4dimm) VALUES (LAST_INSERT_ID(), 'DDR5', 4800, 4000), (LAST_INSERT_ID(), 'DDR4', 3200, 2933);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@cpu, '인텔 코어 i7-12700F (벌크)', '인텔', 329000, 30500, NULL);
INSERT INTO cpus (module_id, socket, cores, threads, has_graphics, clock_speed, tdp_watt, overclockable) VALUES (LAST_INSERT_ID(), 'LGA1700', 12, 20, 0, '2.1GHz', 65, 0);
INSERT INTO cpu_memory_clocks (cpu_id, memory_spec, max_clock_2dimm, max_clock_4dimm) VALUES (LAST_INSERT_ID(), 'DDR5', 4800, 4000), (LAST_INSERT_ID(), 'DDR4', 3200, 2933);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@cpu, '인텔 코어 i7-12700F (멀티팩)', '인텔', 338000, 30500, NULL);
INSERT INTO cpus (module_id, socket, cores, threads, has_graphics, clock_speed, tdp_watt, overclockable) VALUES (LAST_INSERT_ID(), 'LGA1700', 12, 20, 0, '2.1GHz', 65, 0);
INSERT INTO cpu_memory_clocks (cpu_id, memory_spec, max_clock_2dimm, max_clock_4dimm) VALUES (LAST_INSERT_ID(), 'DDR5', 4800, 4000), (LAST_INSERT_ID(), 'DDR4', 3200, 2933);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@cpu, '인텔 코어 i7-12700F (병행수입)', '인텔', 316000, 30500, NULL);
INSERT INTO cpus (module_id, socket, cores, threads, has_graphics, clock_speed, tdp_watt, overclockable) VALUES (LAST_INSERT_ID(), 'LGA1700', 12, 20, 0, '2.1GHz', 65, 0);
INSERT INTO cpu_memory_clocks (cpu_id, memory_spec, max_clock_2dimm, max_clock_4dimm) VALUES (LAST_INSERT_ID(), 'DDR5', 4800, 4000), (LAST_INSERT_ID(), 'DDR4', 3200, 2933);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@cpu, '인텔 코어 i7-12700K (벌크)', '인텔', 373000, 34500, NULL);
INSERT INTO cpus (module_id, socket, cores, threads, has_graphics, clock_speed, tdp_watt, overclockable) VALUES (LAST_INSERT_ID(), 'LGA1700', 12, 20, 1, '3.6GHz', 125, 1);
INSERT INTO cpu_memory_clocks (cpu_id, memory_spec, max_clock_2dimm, max_clock_4dimm) VALUES (LAST_INSERT_ID(), 'DDR5', 4800, 4000), (LAST_INSERT_ID(), 'DDR4', 3200, 2933);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@cpu, '인텔 코어 i7-12700K (멀티팩)', '인텔', 394000, 34500, NULL);
INSERT INTO cpus (module_id, socket, cores, threads, has_graphics, clock_speed, tdp_watt, overclockable) VALUES (LAST_INSERT_ID(), 'LGA1700', 12, 20, 1, '3.6GHz', 125, 1);
INSERT INTO cpu_memory_clocks (cpu_id, memory_spec, max_clock_2dimm, max_clock_4dimm) VALUES (LAST_INSERT_ID(), 'DDR5', 4800, 4000), (LAST_INSERT_ID(), 'DDR4', 3200, 2933);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@cpu, '인텔 코어 i7-12700K (병행수입)', '인텔', 380000, 34500, NULL);
INSERT INTO cpus (module_id, socket, cores, threads, has_graphics, clock_speed, tdp_watt, overclockable) VALUES (LAST_INSERT_ID(), 'LGA1700', 12, 20, 1, '3.6GHz', 125, 1);
INSERT INTO cpu_memory_clocks (cpu_id, memory_spec, max_clock_2dimm, max_clock_4dimm) VALUES (LAST_INSERT_ID(), 'DDR5', 4800, 4000), (LAST_INSERT_ID(), 'DDR4', 3200, 2933);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@cpu, '인텔 코어 i7-12700KF (벌크)', '인텔', 356000, 34500, NULL);
INSERT INTO cpus (module_id, socket, cores, threads, has_graphics, clock_speed, tdp_watt, overclockable) VALUES (LAST_INSERT_ID(), 'LGA1700', 12, 20, 0, '3.6GHz', 125, 1);
INSERT INTO cpu_memory_clocks (cpu_id, memory_spec, max_clock_2dimm, max_clock_4dimm) VALUES (LAST_INSERT_ID(), 'DDR5', 4800, 4000), (LAST_INSERT_ID(), 'DDR4', 3200, 2933);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@cpu, '인텔 코어 i9-12900 (벌크)', '인텔', 522000, 36000, NULL);
INSERT INTO cpus (module_id, socket, cores, threads, has_graphics, clock_speed, tdp_watt, overclockable) VALUES (LAST_INSERT_ID(), 'LGA1700', 16, 24, 1, '2.4GHz', 65, 0);
INSERT INTO cpu_memory_clocks (cpu_id, memory_spec, max_clock_2dimm, max_clock_4dimm) VALUES (LAST_INSERT_ID(), 'DDR5', 4800, 4000), (LAST_INSERT_ID(), 'DDR4', 3200, 2933);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@cpu, '인텔 코어 i9-12900 (멀티팩)', '인텔', 525000, 36000, NULL);
INSERT INTO cpus (module_id, socket, cores, threads, has_graphics, clock_speed, tdp_watt, overclockable) VALUES (LAST_INSERT_ID(), 'LGA1700', 16, 24, 1, '2.4GHz', 65, 0);
INSERT INTO cpu_memory_clocks (cpu_id, memory_spec, max_clock_2dimm, max_clock_4dimm) VALUES (LAST_INSERT_ID(), 'DDR5', 4800, 4000), (LAST_INSERT_ID(), 'DDR4', 3200, 2933);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@cpu, '인텔 코어 i9-12900F (벌크)', '인텔', 476000, 36000, NULL);
INSERT INTO cpus (module_id, socket, cores, threads, has_graphics, clock_speed, tdp_watt, overclockable) VALUES (LAST_INSERT_ID(), 'LGA1700', 16, 24, 0, '2.4GHz', 65, 0);
INSERT INTO cpu_memory_clocks (cpu_id, memory_spec, max_clock_2dimm, max_clock_4dimm) VALUES (LAST_INSERT_ID(), 'DDR5', 4800, 4000), (LAST_INSERT_ID(), 'DDR4', 3200, 2933);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@cpu, '인텔 코어 i9-12900K (벌크)', '인텔', 542000, 41000, NULL);
INSERT INTO cpus (module_id, socket, cores, threads, has_graphics, clock_speed, tdp_watt, overclockable) VALUES (LAST_INSERT_ID(), 'LGA1700', 16, 24, 1, '3.2GHz', 125, 1);
INSERT INTO cpu_memory_clocks (cpu_id, memory_spec, max_clock_2dimm, max_clock_4dimm) VALUES (LAST_INSERT_ID(), 'DDR5', 4800, 4000), (LAST_INSERT_ID(), 'DDR4', 3200, 2933);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@cpu, '인텔 코어 i9-12900K (멀티팩)', '인텔', 564000, 41000, NULL);
INSERT INTO cpus (module_id, socket, cores, threads, has_graphics, clock_speed, tdp_watt, overclockable) VALUES (LAST_INSERT_ID(), 'LGA1700', 16, 24, 1, '3.2GHz', 125, 1);
INSERT INTO cpu_memory_clocks (cpu_id, memory_spec, max_clock_2dimm, max_clock_4dimm) VALUES (LAST_INSERT_ID(), 'DDR5', 4800, 4000), (LAST_INSERT_ID(), 'DDR4', 3200, 2933);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@cpu, '인텔 코어 i9-12900K (병행수입)', '인텔', 527000, 41000, NULL);
INSERT INTO cpus (module_id, socket, cores, threads, has_graphics, clock_speed, tdp_watt, overclockable) VALUES (LAST_INSERT_ID(), 'LGA1700', 16, 24, 1, '3.2GHz', 125, 1);
INSERT INTO cpu_memory_clocks (cpu_id, memory_spec, max_clock_2dimm, max_clock_4dimm) VALUES (LAST_INSERT_ID(), 'DDR5', 4800, 4000), (LAST_INSERT_ID(), 'DDR4', 3200, 2933);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@cpu, '인텔 코어 i9-12900KF (벌크)', '인텔', 512000, 41000, NULL);
INSERT INTO cpus (module_id, socket, cores, threads, has_graphics, clock_speed, tdp_watt, overclockable) VALUES (LAST_INSERT_ID(), 'LGA1700', 16, 24, 0, '3.2GHz', 125, 1);
INSERT INTO cpu_memory_clocks (cpu_id, memory_spec, max_clock_2dimm, max_clock_4dimm) VALUES (LAST_INSERT_ID(), 'DDR5', 4800, 4000), (LAST_INSERT_ID(), 'DDR4', 3200, 2933);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@cpu, '인텔 코어 i9-12900KF (멀티팩)', '인텔', 516000, 41000, NULL);
INSERT INTO cpus (module_id, socket, cores, threads, has_graphics, clock_speed, tdp_watt, overclockable) VALUES (LAST_INSERT_ID(), 'LGA1700', 16, 24, 0, '3.2GHz', 125, 1);
INSERT INTO cpu_memory_clocks (cpu_id, memory_spec, max_clock_2dimm, max_clock_4dimm) VALUES (LAST_INSERT_ID(), 'DDR5', 4800, 4000), (LAST_INSERT_ID(), 'DDR4', 3200, 2933);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@cpu, '인텔 코어 i9-12900KF (병행수입)', '인텔', 485000, 41000, NULL);
INSERT INTO cpus (module_id, socket, cores, threads, has_graphics, clock_speed, tdp_watt, overclockable) VALUES (LAST_INSERT_ID(), 'LGA1700', 16, 24, 0, '3.2GHz', 125, 1);
INSERT INTO cpu_memory_clocks (cpu_id, memory_spec, max_clock_2dimm, max_clock_4dimm) VALUES (LAST_INSERT_ID(), 'DDR5', 4800, 4000), (LAST_INSERT_ID(), 'DDR4', 3200, 2933);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@cpu, '인텔 코어 i9-12900KS (벌크)', '인텔', 650000, 43000, NULL);
INSERT INTO cpus (module_id, socket, cores, threads, has_graphics, clock_speed, tdp_watt, overclockable) VALUES (LAST_INSERT_ID(), 'LGA1700', 16, 24, 1, '3.4GHz', 150, 1);
INSERT INTO cpu_memory_clocks (cpu_id, memory_spec, max_clock_2dimm, max_clock_4dimm) VALUES (LAST_INSERT_ID(), 'DDR5', 4800, 4000), (LAST_INSERT_ID(), 'DDR4', 3200, 2933);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@cpu, '인텔 코어 i9-12900KS (멀티팩)', '인텔', 669000, 43000, NULL);
INSERT INTO cpus (module_id, socket, cores, threads, has_graphics, clock_speed, tdp_watt, overclockable) VALUES (LAST_INSERT_ID(), 'LGA1700', 16, 24, 1, '3.4GHz', 150, 1);
INSERT INTO cpu_memory_clocks (cpu_id, memory_spec, max_clock_2dimm, max_clock_4dimm) VALUES (LAST_INSERT_ID(), 'DDR5', 4800, 4000), (LAST_INSERT_ID(), 'DDR4', 3200, 2933);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@cpu, '인텔 코어 i3-12100T (벌크)', '인텔', 150000, 12500, NULL);
INSERT INTO cpus (module_id, socket, cores, threads, has_graphics, clock_speed, tdp_watt, overclockable) VALUES (LAST_INSERT_ID(), 'LGA1700', 4, 8, 1, '2.2GHz', 35, 0);
INSERT INTO cpu_memory_clocks (cpu_id, memory_spec, max_clock_2dimm, max_clock_4dimm) VALUES (LAST_INSERT_ID(), 'DDR5', 4800, 4000), (LAST_INSERT_ID(), 'DDR4', 3200, 2933);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@cpu, '인텔 코어 i3-12100T (멀티팩)', '인텔', 149000, 12500, NULL);
INSERT INTO cpus (module_id, socket, cores, threads, has_graphics, clock_speed, tdp_watt, overclockable) VALUES (LAST_INSERT_ID(), 'LGA1700', 4, 8, 1, '2.2GHz', 35, 0);
INSERT INTO cpu_memory_clocks (cpu_id, memory_spec, max_clock_2dimm, max_clock_4dimm) VALUES (LAST_INSERT_ID(), 'DDR5', 4800, 4000), (LAST_INSERT_ID(), 'DDR4', 3200, 2933);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@cpu, '인텔 코어 i5-12500T (벌크)', '인텔', 215000, 17500, NULL);
INSERT INTO cpus (module_id, socket, cores, threads, has_graphics, clock_speed, tdp_watt, overclockable) VALUES (LAST_INSERT_ID(), 'LGA1700', 6, 12, 1, '2.0GHz', 35, 0);
INSERT INTO cpu_memory_clocks (cpu_id, memory_spec, max_clock_2dimm, max_clock_4dimm) VALUES (LAST_INSERT_ID(), 'DDR5', 4800, 4000), (LAST_INSERT_ID(), 'DDR4', 3200, 2933);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@cpu, '인텔 코어 i5-12600T (벌크)', '인텔', 235000, 18500, NULL);
INSERT INTO cpus (module_id, socket, cores, threads, has_graphics, clock_speed, tdp_watt, overclockable) VALUES (LAST_INSERT_ID(), 'LGA1700', 6, 12, 1, '2.1GHz', 35, 0);
INSERT INTO cpu_memory_clocks (cpu_id, memory_spec, max_clock_2dimm, max_clock_4dimm) VALUES (LAST_INSERT_ID(), 'DDR5', 4800, 4000), (LAST_INSERT_ID(), 'DDR4', 3200, 2933);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@cpu, '인텔 코어 i5-12600T (멀티팩)', '인텔', 240000, 18500, NULL);
INSERT INTO cpus (module_id, socket, cores, threads, has_graphics, clock_speed, tdp_watt, overclockable) VALUES (LAST_INSERT_ID(), 'LGA1700', 6, 12, 1, '2.1GHz', 35, 0);
INSERT INTO cpu_memory_clocks (cpu_id, memory_spec, max_clock_2dimm, max_clock_4dimm) VALUES (LAST_INSERT_ID(), 'DDR5', 4800, 4000), (LAST_INSERT_ID(), 'DDR4', 3200, 2933);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@cpu, '인텔 코어 i7-12700T (벌크)', '인텔', 347000, 25000, NULL);
INSERT INTO cpus (module_id, socket, cores, threads, has_graphics, clock_speed, tdp_watt, overclockable) VALUES (LAST_INSERT_ID(), 'LGA1700', 12, 20, 1, '1.4GHz', 35, 0);
INSERT INTO cpu_memory_clocks (cpu_id, memory_spec, max_clock_2dimm, max_clock_4dimm) VALUES (LAST_INSERT_ID(), 'DDR5', 4800, 4000), (LAST_INSERT_ID(), 'DDR4', 3200, 2933);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@cpu, '인텔 코어 i7-12700T (병행수입)', '인텔', 347000, 25000, NULL);
INSERT INTO cpus (module_id, socket, cores, threads, has_graphics, clock_speed, tdp_watt, overclockable) VALUES (LAST_INSERT_ID(), 'LGA1700', 12, 20, 1, '1.4GHz', 35, 0);
INSERT INTO cpu_memory_clocks (cpu_id, memory_spec, max_clock_2dimm, max_clock_4dimm) VALUES (LAST_INSERT_ID(), 'DDR5', 4800, 4000), (LAST_INSERT_ID(), 'DDR4', 3200, 2933);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@cpu, '인텔 코어 i9-12900T (병행수입)', '인텔', 479000, 29000, NULL);
INSERT INTO cpus (module_id, socket, cores, threads, has_graphics, clock_speed, tdp_watt, overclockable) VALUES (LAST_INSERT_ID(), 'LGA1700', 16, 24, 1, '1.4GHz', 35, 0);
INSERT INTO cpu_memory_clocks (cpu_id, memory_spec, max_clock_2dimm, max_clock_4dimm) VALUES (LAST_INSERT_ID(), 'DDR5', 4800, 4000), (LAST_INSERT_ID(), 'DDR4', 3200, 2933);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@cpu, '인텔 코어 i3-13100 (멀티팩)', '인텔', 163000, 14800, NULL);
INSERT INTO cpus (module_id, socket, cores, threads, has_graphics, clock_speed, tdp_watt, overclockable) VALUES (LAST_INSERT_ID(), 'LGA1700', 4, 8, 1, '3.4GHz', 60, 0);
INSERT INTO cpu_memory_clocks (cpu_id, memory_spec, max_clock_2dimm, max_clock_4dimm) VALUES (LAST_INSERT_ID(), 'DDR5', 4800, 4000), (LAST_INSERT_ID(), 'DDR4', 3200, 2933);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@cpu, '인텔 코어 i3-13100F (벌크)', '인텔', 120000, 14800, NULL);
INSERT INTO cpus (module_id, socket, cores, threads, has_graphics, clock_speed, tdp_watt, overclockable) VALUES (LAST_INSERT_ID(), 'LGA1700', 4, 8, 0, '3.4GHz', 58, 0);
INSERT INTO cpu_memory_clocks (cpu_id, memory_spec, max_clock_2dimm, max_clock_4dimm) VALUES (LAST_INSERT_ID(), 'DDR5', 4800, 4000), (LAST_INSERT_ID(), 'DDR4', 3200, 2933);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@cpu, '인텔 코어 i3-13100F (멀티팩)', '인텔', 122000, 14800, NULL);
INSERT INTO cpus (module_id, socket, cores, threads, has_graphics, clock_speed, tdp_watt, overclockable) VALUES (LAST_INSERT_ID(), 'LGA1700', 4, 8, 0, '3.4GHz', 58, 0);
INSERT INTO cpu_memory_clocks (cpu_id, memory_spec, max_clock_2dimm, max_clock_4dimm) VALUES (LAST_INSERT_ID(), 'DDR5', 4800, 4000), (LAST_INSERT_ID(), 'DDR4', 3200, 2933);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@cpu, '인텔 코어 i3-13100F (병행수입)', '인텔', 115000, 14800, NULL);
INSERT INTO cpus (module_id, socket, cores, threads, has_graphics, clock_speed, tdp_watt, overclockable) VALUES (LAST_INSERT_ID(), 'LGA1700', 4, 8, 0, '3.4GHz', 58, 0);
INSERT INTO cpu_memory_clocks (cpu_id, memory_spec, max_clock_2dimm, max_clock_4dimm) VALUES (LAST_INSERT_ID(), 'DDR5', 4800, 4000), (LAST_INSERT_ID(), 'DDR4', 3200, 2933);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@cpu, '인텔 코어 i5-13400 (벌크)', '인텔', 228000, 25000, NULL);
INSERT INTO cpus (module_id, socket, cores, threads, has_graphics, clock_speed, tdp_watt, overclockable) VALUES (LAST_INSERT_ID(), 'LGA1700', 10, 16, 1, '2.5GHz', 65, 0);
INSERT INTO cpu_memory_clocks (cpu_id, memory_spec, max_clock_2dimm, max_clock_4dimm) VALUES (LAST_INSERT_ID(), 'DDR5', 4800, 4000), (LAST_INSERT_ID(), 'DDR4', 3200, 2933);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@cpu, '인텔 코어 i5-13400 (멀티팩)', '인텔', 236000, 25000, NULL);
INSERT INTO cpus (module_id, socket, cores, threads, has_graphics, clock_speed, tdp_watt, overclockable) VALUES (LAST_INSERT_ID(), 'LGA1700', 10, 16, 1, '2.5GHz', 65, 0);
INSERT INTO cpu_memory_clocks (cpu_id, memory_spec, max_clock_2dimm, max_clock_4dimm) VALUES (LAST_INSERT_ID(), 'DDR5', 4800, 4000), (LAST_INSERT_ID(), 'DDR4', 3200, 2933);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@cpu, '인텔 코어 i5-13400F (멀티팩)', '인텔', 198000, 25000, NULL);
INSERT INTO cpus (module_id, socket, cores, threads, has_graphics, clock_speed, tdp_watt, overclockable) VALUES (LAST_INSERT_ID(), 'LGA1700', 10, 16, 0, '2.5GHz', 65, 0);
INSERT INTO cpu_memory_clocks (cpu_id, memory_spec, max_clock_2dimm, max_clock_4dimm) VALUES (LAST_INSERT_ID(), 'DDR5', 4800, 4000), (LAST_INSERT_ID(), 'DDR4', 3200, 2933);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@cpu, '인텔 코어 i5-13490F (벌크)', '인텔', 216000, 25500, NULL);
INSERT INTO cpus (module_id, socket, cores, threads, has_graphics, clock_speed, tdp_watt, overclockable) VALUES (LAST_INSERT_ID(), 'LGA1700', 10, 16, 0, '2.5GHz', 65, 0);
INSERT INTO cpu_memory_clocks (cpu_id, memory_spec, max_clock_2dimm, max_clock_4dimm) VALUES (LAST_INSERT_ID(), 'DDR5', 4800, 4000), (LAST_INSERT_ID(), 'DDR4', 3200, 2933);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@cpu, '인텔 코어 i5-13490F (멀티팩)', '인텔', 218000, 25500, NULL);
INSERT INTO cpus (module_id, socket, cores, threads, has_graphics, clock_speed, tdp_watt, overclockable) VALUES (LAST_INSERT_ID(), 'LGA1700', 10, 16, 0, '2.5GHz', 65, 0);
INSERT INTO cpu_memory_clocks (cpu_id, memory_spec, max_clock_2dimm, max_clock_4dimm) VALUES (LAST_INSERT_ID(), 'DDR5', 4800, 4000), (LAST_INSERT_ID(), 'DDR4', 3200, 2933);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@cpu, '인텔 코어 i5-13490F (병행수입)', '인텔', 212000, 25500, NULL);
INSERT INTO cpus (module_id, socket, cores, threads, has_graphics, clock_speed, tdp_watt, overclockable) VALUES (LAST_INSERT_ID(), 'LGA1700', 10, 16, 0, '2.5GHz', 65, 0);
INSERT INTO cpu_memory_clocks (cpu_id, memory_spec, max_clock_2dimm, max_clock_4dimm) VALUES (LAST_INSERT_ID(), 'DDR5', 4800, 4000), (LAST_INSERT_ID(), 'DDR4', 3200, 2933);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@cpu, '인텔 코어 i5-13500 (멀티팩)', '인텔', 293000, 32500, NULL);
INSERT INTO cpus (module_id, socket, cores, threads, has_graphics, clock_speed, tdp_watt, overclockable) VALUES (LAST_INSERT_ID(), 'LGA1700', 14, 20, 1, '2.5GHz', 65, 0);
INSERT INTO cpu_memory_clocks (cpu_id, memory_spec, max_clock_2dimm, max_clock_4dimm) VALUES (LAST_INSERT_ID(), 'DDR5', 4800, 4000), (LAST_INSERT_ID(), 'DDR4', 3200, 2933);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@cpu, '인텔 코어 i5-13600 (벌크)', '인텔', 299000, 34500, NULL);
INSERT INTO cpus (module_id, socket, cores, threads, has_graphics, clock_speed, tdp_watt, overclockable) VALUES (LAST_INSERT_ID(), 'LGA1700', 14, 20, 1, '2.7GHz', 65, 0);
INSERT INTO cpu_memory_clocks (cpu_id, memory_spec, max_clock_2dimm, max_clock_4dimm) VALUES (LAST_INSERT_ID(), 'DDR5', 4800, 4000), (LAST_INSERT_ID(), 'DDR4', 3200, 2933);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@cpu, '인텔 코어 i5-13600K (벌크)', '인텔', 330000, 38000, NULL);
INSERT INTO cpus (module_id, socket, cores, threads, has_graphics, clock_speed, tdp_watt, overclockable) VALUES (LAST_INSERT_ID(), 'LGA1700', 14, 20, 1, '3.5GHz', 125, 1);
INSERT INTO cpu_memory_clocks (cpu_id, memory_spec, max_clock_2dimm, max_clock_4dimm) VALUES (LAST_INSERT_ID(), 'DDR5', 5600, 4400), (LAST_INSERT_ID(), 'DDR4', 3200, 2933);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@cpu, '인텔 코어 i5-13600K (멀티팩)', '인텔', 335000, 38000, NULL);
INSERT INTO cpus (module_id, socket, cores, threads, has_graphics, clock_speed, tdp_watt, overclockable) VALUES (LAST_INSERT_ID(), 'LGA1700', 14, 20, 1, '3.5GHz', 125, 1);
INSERT INTO cpu_memory_clocks (cpu_id, memory_spec, max_clock_2dimm, max_clock_4dimm) VALUES (LAST_INSERT_ID(), 'DDR5', 5600, 4400), (LAST_INSERT_ID(), 'DDR4', 3200, 2933);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@cpu, '인텔 코어 i5-13600KF (멀티팩)', '인텔', 303000, 38000, NULL);
INSERT INTO cpus (module_id, socket, cores, threads, has_graphics, clock_speed, tdp_watt, overclockable) VALUES (LAST_INSERT_ID(), 'LGA1700', 14, 20, 0, '3.5GHz', 125, 1);
INSERT INTO cpu_memory_clocks (cpu_id, memory_spec, max_clock_2dimm, max_clock_4dimm) VALUES (LAST_INSERT_ID(), 'DDR5', 5600, 4400), (LAST_INSERT_ID(), 'DDR4', 3200, 2933);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@cpu, '인텔 코어 i5-13600KF (병행수입)', '인텔', 286000, 38000, NULL);
INSERT INTO cpus (module_id, socket, cores, threads, has_graphics, clock_speed, tdp_watt, overclockable) VALUES (LAST_INSERT_ID(), 'LGA1700', 14, 20, 0, '3.5GHz', 125, 1);
INSERT INTO cpu_memory_clocks (cpu_id, memory_spec, max_clock_2dimm, max_clock_4dimm) VALUES (LAST_INSERT_ID(), 'DDR5', 5600, 4400), (LAST_INSERT_ID(), 'DDR4', 3200, 2933);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@cpu, '인텔 코어 i7-13700 (멀티팩)', '인텔', 430000, 41000, NULL);
INSERT INTO cpus (module_id, socket, cores, threads, has_graphics, clock_speed, tdp_watt, overclockable) VALUES (LAST_INSERT_ID(), 'LGA1700', 16, 24, 1, '2.1GHz', 65, 0);
INSERT INTO cpu_memory_clocks (cpu_id, memory_spec, max_clock_2dimm, max_clock_4dimm) VALUES (LAST_INSERT_ID(), 'DDR5', 5600, 4400), (LAST_INSERT_ID(), 'DDR4', 3200, 2933);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@cpu, '인텔 코어 i7-13700F (벌크)', '인텔', 391000, 41000, NULL);
INSERT INTO cpus (module_id, socket, cores, threads, has_graphics, clock_speed, tdp_watt, overclockable) VALUES (LAST_INSERT_ID(), 'LGA1700', 16, 24, 0, '2.1GHz', 65, 0);
INSERT INTO cpu_memory_clocks (cpu_id, memory_spec, max_clock_2dimm, max_clock_4dimm) VALUES (LAST_INSERT_ID(), 'DDR5', 5600, 4400), (LAST_INSERT_ID(), 'DDR4', 3200, 2933);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@cpu, '인텔 코어 i7-13700F (병행수입)', '인텔', 395000, 41000, NULL);
INSERT INTO cpus (module_id, socket, cores, threads, has_graphics, clock_speed, tdp_watt, overclockable) VALUES (LAST_INSERT_ID(), 'LGA1700', 16, 24, 0, '2.1GHz', 65, 0);
INSERT INTO cpu_memory_clocks (cpu_id, memory_spec, max_clock_2dimm, max_clock_4dimm) VALUES (LAST_INSERT_ID(), 'DDR5', 5600, 4400), (LAST_INSERT_ID(), 'DDR4', 3200, 2933);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@cpu, '인텔 코어 i7-13700K (벌크)', '인텔', 465000, 46500, NULL);
INSERT INTO cpus (module_id, socket, cores, threads, has_graphics, clock_speed, tdp_watt, overclockable) VALUES (LAST_INSERT_ID(), 'LGA1700', 16, 24, 1, '3.4GHz', 125, 1);
INSERT INTO cpu_memory_clocks (cpu_id, memory_spec, max_clock_2dimm, max_clock_4dimm) VALUES (LAST_INSERT_ID(), 'DDR5', 5600, 4400), (LAST_INSERT_ID(), 'DDR4', 3200, 2933);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@cpu, '인텔 코어 i7-13700KF (멀티팩)', '인텔', 452000, 46500, NULL);
INSERT INTO cpus (module_id, socket, cores, threads, has_graphics, clock_speed, tdp_watt, overclockable) VALUES (LAST_INSERT_ID(), 'LGA1700', 16, 24, 0, '3.4GHz', 125, 1);
INSERT INTO cpu_memory_clocks (cpu_id, memory_spec, max_clock_2dimm, max_clock_4dimm) VALUES (LAST_INSERT_ID(), 'DDR5', 5600, 4400), (LAST_INSERT_ID(), 'DDR4', 3200, 2933);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@cpu, '인텔 코어 i7-13790F (병행수입)', '인텔', 405000, 42000, NULL);
INSERT INTO cpus (module_id, socket, cores, threads, has_graphics, clock_speed, tdp_watt, overclockable) VALUES (LAST_INSERT_ID(), 'LGA1700', 16, 24, 0, '2.1GHz', 65, 0);
INSERT INTO cpu_memory_clocks (cpu_id, memory_spec, max_clock_2dimm, max_clock_4dimm) VALUES (LAST_INSERT_ID(), 'DDR5', 5600, 4400), (LAST_INSERT_ID(), 'DDR4', 3200, 2933);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@cpu, '인텔 코어 i9-13900 (멀티팩)', '인텔', 604000, 49000, NULL);
INSERT INTO cpus (module_id, socket, cores, threads, has_graphics, clock_speed, tdp_watt, overclockable) VALUES (LAST_INSERT_ID(), 'LGA1700', 24, 32, 1, '2.0GHz', 65, 0);
INSERT INTO cpu_memory_clocks (cpu_id, memory_spec, max_clock_2dimm, max_clock_4dimm) VALUES (LAST_INSERT_ID(), 'DDR5', 5600, 4400), (LAST_INSERT_ID(), 'DDR4', 3200, 2933);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@cpu, '인텔 코어 i9-13900F (벌크)', '인텔', 568000, 49000, NULL);
INSERT INTO cpus (module_id, socket, cores, threads, has_graphics, clock_speed, tdp_watt, overclockable) VALUES (LAST_INSERT_ID(), 'LGA1700', 24, 32, 0, '2.0GHz', 65, 0);
INSERT INTO cpu_memory_clocks (cpu_id, memory_spec, max_clock_2dimm, max_clock_4dimm) VALUES (LAST_INSERT_ID(), 'DDR5', 5600, 4400), (LAST_INSERT_ID(), 'DDR4', 3200, 2933);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@cpu, '인텔 코어 i9-13900F (병행수입)', '인텔', 542000, 49000, NULL);
INSERT INTO cpus (module_id, socket, cores, threads, has_graphics, clock_speed, tdp_watt, overclockable) VALUES (LAST_INSERT_ID(), 'LGA1700', 24, 32, 0, '2.0GHz', 65, 0);
INSERT INTO cpu_memory_clocks (cpu_id, memory_spec, max_clock_2dimm, max_clock_4dimm) VALUES (LAST_INSERT_ID(), 'DDR5', 5600, 4400), (LAST_INSERT_ID(), 'DDR4', 3200, 2933);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@cpu, '인텔 코어 i9-13900K (벌크)', '인텔', 649000, 59500, NULL);
INSERT INTO cpus (module_id, socket, cores, threads, has_graphics, clock_speed, tdp_watt, overclockable) VALUES (LAST_INSERT_ID(), 'LGA1700', 24, 32, 1, '3.0GHz', 125, 1);
INSERT INTO cpu_memory_clocks (cpu_id, memory_spec, max_clock_2dimm, max_clock_4dimm) VALUES (LAST_INSERT_ID(), 'DDR5', 5600, 4400), (LAST_INSERT_ID(), 'DDR4', 3200, 2933);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@cpu, '인텔 코어 i9-13900KF (멀티팩)', '인텔', 613000, 59500, NULL);
INSERT INTO cpus (module_id, socket, cores, threads, has_graphics, clock_speed, tdp_watt, overclockable) VALUES (LAST_INSERT_ID(), 'LGA1700', 24, 32, 0, '3.0GHz', 125, 1);
INSERT INTO cpu_memory_clocks (cpu_id, memory_spec, max_clock_2dimm, max_clock_4dimm) VALUES (LAST_INSERT_ID(), 'DDR5', 5600, 4400), (LAST_INSERT_ID(), 'DDR4', 3200, 2933);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@cpu, '인텔 코어 i9-13900KF (병행수입)', '인텔', 612000, 59500, NULL);
INSERT INTO cpus (module_id, socket, cores, threads, has_graphics, clock_speed, tdp_watt, overclockable) VALUES (LAST_INSERT_ID(), 'LGA1700', 24, 32, 0, '3.0GHz', 125, 1);
INSERT INTO cpu_memory_clocks (cpu_id, memory_spec, max_clock_2dimm, max_clock_4dimm) VALUES (LAST_INSERT_ID(), 'DDR5', 5600, 4400), (LAST_INSERT_ID(), 'DDR4', 3200, 2933);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@cpu, '인텔 코어 i9-13900KS (멀티팩)', '인텔', 763000, 62000, NULL);
INSERT INTO cpus (module_id, socket, cores, threads, has_graphics, clock_speed, tdp_watt, overclockable) VALUES (LAST_INSERT_ID(), 'LGA1700', 24, 32, 1, '3.2GHz', 150, 1);
INSERT INTO cpu_memory_clocks (cpu_id, memory_spec, max_clock_2dimm, max_clock_4dimm) VALUES (LAST_INSERT_ID(), 'DDR5', 5600, 4400), (LAST_INSERT_ID(), 'DDR4', 3200, 2933);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@cpu, '인텔 코어 i9-13900KS (병행수입)', '인텔', 733000, 62000, NULL);
INSERT INTO cpus (module_id, socket, cores, threads, has_graphics, clock_speed, tdp_watt, overclockable) VALUES (LAST_INSERT_ID(), 'LGA1700', 24, 32, 1, '3.2GHz', 150, 1);
INSERT INTO cpu_memory_clocks (cpu_id, memory_spec, max_clock_2dimm, max_clock_4dimm) VALUES (LAST_INSERT_ID(), 'DDR5', 5600, 4400), (LAST_INSERT_ID(), 'DDR4', 3200, 2933);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@cpu, '인텔 코어 i3-13100T (멀티팩)', '인텔', 160000, 12800, NULL);
INSERT INTO cpus (module_id, socket, cores, threads, has_graphics, clock_speed, tdp_watt, overclockable) VALUES (LAST_INSERT_ID(), 'LGA1700', 4, 8, 1, '2.5GHz', 35, 0);
INSERT INTO cpu_memory_clocks (cpu_id, memory_spec, max_clock_2dimm, max_clock_4dimm) VALUES (LAST_INSERT_ID(), 'DDR5', 4800, 4000), (LAST_INSERT_ID(), 'DDR4', 3200, 2933);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@cpu, '인텔 코어 i5-13400T (벌크)', '인텔', 223000, 20000, NULL);
INSERT INTO cpus (module_id, socket, cores, threads, has_graphics, clock_speed, tdp_watt, overclockable) VALUES (LAST_INSERT_ID(), 'LGA1700', 10, 16, 1, '1.3GHz', 35, 0);
INSERT INTO cpu_memory_clocks (cpu_id, memory_spec, max_clock_2dimm, max_clock_4dimm) VALUES (LAST_INSERT_ID(), 'DDR5', 4800, 4000), (LAST_INSERT_ID(), 'DDR4', 3200, 2933);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@cpu, '인텔 코어 i5-13400T (멀티팩)', '인텔', 226000, 20000, NULL);
INSERT INTO cpus (module_id, socket, cores, threads, has_graphics, clock_speed, tdp_watt, overclockable) VALUES (LAST_INSERT_ID(), 'LGA1700', 10, 16, 1, '1.3GHz', 35, 0);
INSERT INTO cpu_memory_clocks (cpu_id, memory_spec, max_clock_2dimm, max_clock_4dimm) VALUES (LAST_INSERT_ID(), 'DDR5', 4800, 4000), (LAST_INSERT_ID(), 'DDR4', 3200, 2933);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@cpu, '인텔 코어 i5-13400T (병행수입)', '인텔', 211000, 20000, NULL);
INSERT INTO cpus (module_id, socket, cores, threads, has_graphics, clock_speed, tdp_watt, overclockable) VALUES (LAST_INSERT_ID(), 'LGA1700', 10, 16, 1, '1.3GHz', 35, 0);
INSERT INTO cpu_memory_clocks (cpu_id, memory_spec, max_clock_2dimm, max_clock_4dimm) VALUES (LAST_INSERT_ID(), 'DDR5', 4800, 4000), (LAST_INSERT_ID(), 'DDR4', 3200, 2933);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@cpu, '인텔 코어 i5-13500T (멀티팩)', '인텔', 285000, 26000, NULL);
INSERT INTO cpus (module_id, socket, cores, threads, has_graphics, clock_speed, tdp_watt, overclockable) VALUES (LAST_INSERT_ID(), 'LGA1700', 14, 20, 1, '1.6GHz', 35, 0);
INSERT INTO cpu_memory_clocks (cpu_id, memory_spec, max_clock_2dimm, max_clock_4dimm) VALUES (LAST_INSERT_ID(), 'DDR5', 4800, 4000), (LAST_INSERT_ID(), 'DDR4', 3200, 2933);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@cpu, '인텔 코어 i5-13600T (벌크)', '인텔', 296000, 27500, NULL);
INSERT INTO cpus (module_id, socket, cores, threads, has_graphics, clock_speed, tdp_watt, overclockable) VALUES (LAST_INSERT_ID(), 'LGA1700', 14, 20, 1, '1.8GHz', 35, 0);
INSERT INTO cpu_memory_clocks (cpu_id, memory_spec, max_clock_2dimm, max_clock_4dimm) VALUES (LAST_INSERT_ID(), 'DDR5', 4800, 4000), (LAST_INSERT_ID(), 'DDR4', 3200, 2933);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@cpu, '인텔 코어 i5-13600T (병행수입)', '인텔', 291000, 27500, NULL);
INSERT INTO cpus (module_id, socket, cores, threads, has_graphics, clock_speed, tdp_watt, overclockable) VALUES (LAST_INSERT_ID(), 'LGA1700', 14, 20, 1, '1.8GHz', 35, 0);
INSERT INTO cpu_memory_clocks (cpu_id, memory_spec, max_clock_2dimm, max_clock_4dimm) VALUES (LAST_INSERT_ID(), 'DDR5', 4800, 4000), (LAST_INSERT_ID(), 'DDR4', 3200, 2933);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@cpu, '인텔 코어 i7-13700T (벌크)', '인텔', 424000, 31000, NULL);
INSERT INTO cpus (module_id, socket, cores, threads, has_graphics, clock_speed, tdp_watt, overclockable) VALUES (LAST_INSERT_ID(), 'LGA1700', 16, 24, 1, '1.4GHz', 35, 0);
INSERT INTO cpu_memory_clocks (cpu_id, memory_spec, max_clock_2dimm, max_clock_4dimm) VALUES (LAST_INSERT_ID(), 'DDR5', 5600, 4400), (LAST_INSERT_ID(), 'DDR4', 3200, 2933);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@cpu, '인텔 코어 i9-13900T (벌크)', '인텔', 566000, 36000, NULL);
INSERT INTO cpus (module_id, socket, cores, threads, has_graphics, clock_speed, tdp_watt, overclockable) VALUES (LAST_INSERT_ID(), 'LGA1700', 24, 32, 1, '1.1GHz', 35, 0);
INSERT INTO cpu_memory_clocks (cpu_id, memory_spec, max_clock_2dimm, max_clock_4dimm) VALUES (LAST_INSERT_ID(), 'DDR5', 5600, 4400), (LAST_INSERT_ID(), 'DDR4', 3200, 2933);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@cpu, '인텔 코어 i9-13900T (병행수입)', '인텔', 557000, 36000, NULL);
INSERT INTO cpus (module_id, socket, cores, threads, has_graphics, clock_speed, tdp_watt, overclockable) VALUES (LAST_INSERT_ID(), 'LGA1700', 24, 32, 1, '1.1GHz', 35, 0);
INSERT INTO cpu_memory_clocks (cpu_id, memory_spec, max_clock_2dimm, max_clock_4dimm) VALUES (LAST_INSERT_ID(), 'DDR5', 5600, 4400), (LAST_INSERT_ID(), 'DDR4', 3200, 2933);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@cpu, '인텔 코어 i3-14100 (멀티팩)', '인텔', 172000, 15300, NULL);
INSERT INTO cpus (module_id, socket, cores, threads, has_graphics, clock_speed, tdp_watt, overclockable) VALUES (LAST_INSERT_ID(), 'LGA1700', 4, 8, 1, '3.5GHz', 60, 0);
INSERT INTO cpu_memory_clocks (cpu_id, memory_spec, max_clock_2dimm, max_clock_4dimm) VALUES (LAST_INSERT_ID(), 'DDR5', 4800, 4000), (LAST_INSERT_ID(), 'DDR4', 3200, 2933);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@cpu, '인텔 코어 i3-14100F (벌크)', '인텔', 131000, 15300, NULL);
INSERT INTO cpus (module_id, socket, cores, threads, has_graphics, clock_speed, tdp_watt, overclockable) VALUES (LAST_INSERT_ID(), 'LGA1700', 4, 8, 0, '3.5GHz', 58, 0);
INSERT INTO cpu_memory_clocks (cpu_id, memory_spec, max_clock_2dimm, max_clock_4dimm) VALUES (LAST_INSERT_ID(), 'DDR5', 4800, 4000), (LAST_INSERT_ID(), 'DDR4', 3200, 2933);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@cpu, '인텔 코어 i3-14100F (병행수입)', '인텔', 125000, 15300, NULL);
INSERT INTO cpus (module_id, socket, cores, threads, has_graphics, clock_speed, tdp_watt, overclockable) VALUES (LAST_INSERT_ID(), 'LGA1700', 4, 8, 0, '3.5GHz', 58, 0);
INSERT INTO cpu_memory_clocks (cpu_id, memory_spec, max_clock_2dimm, max_clock_4dimm) VALUES (LAST_INSERT_ID(), 'DDR5', 4800, 4000), (LAST_INSERT_ID(), 'DDR4', 3200, 2933);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@cpu, '인텔 코어 i5-14400 (멀티팩)', '인텔', 217000, 25400, NULL);
INSERT INTO cpus (module_id, socket, cores, threads, has_graphics, clock_speed, tdp_watt, overclockable) VALUES (LAST_INSERT_ID(), 'LGA1700', 10, 16, 1, '2.5GHz', 65, 0);
INSERT INTO cpu_memory_clocks (cpu_id, memory_spec, max_clock_2dimm, max_clock_4dimm) VALUES (LAST_INSERT_ID(), 'DDR5', 4800, 4000), (LAST_INSERT_ID(), 'DDR4', 3200, 2933);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@cpu, '인텔 코어 i5-14400F (병행수입)', '인텔', 169000, 25393, NULL);
INSERT INTO cpus (module_id, socket, cores, threads, has_graphics, clock_speed, tdp_watt, overclockable) VALUES (LAST_INSERT_ID(), 'LGA1700', 10, 16, 0, '2.5GHz', 65, 0);
INSERT INTO cpu_memory_clocks (cpu_id, memory_spec, max_clock_2dimm, max_clock_4dimm) VALUES (LAST_INSERT_ID(), 'DDR5', 4800, 4000), (LAST_INSERT_ID(), 'DDR4', 3200, 2933);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@cpu, '인텔 코어 i5-14490F (벌크)', '인텔', 207000, 26500, NULL);
INSERT INTO cpus (module_id, socket, cores, threads, has_graphics, clock_speed, tdp_watt, overclockable) VALUES (LAST_INSERT_ID(), 'LGA1700', 10, 16, 0, '2.8GHz', 65, 0);
INSERT INTO cpu_memory_clocks (cpu_id, memory_spec, max_clock_2dimm, max_clock_4dimm) VALUES (LAST_INSERT_ID(), 'DDR5', 4800, 4000), (LAST_INSERT_ID(), 'DDR4', 3200, 2933);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@cpu, '인텔 코어 i5-14490F (멀티팩)', '인텔', 209000, 26500, NULL);
INSERT INTO cpus (module_id, socket, cores, threads, has_graphics, clock_speed, tdp_watt, overclockable) VALUES (LAST_INSERT_ID(), 'LGA1700', 10, 16, 0, '2.8GHz', 65, 0);
INSERT INTO cpu_memory_clocks (cpu_id, memory_spec, max_clock_2dimm, max_clock_4dimm) VALUES (LAST_INSERT_ID(), 'DDR5', 4800, 4000), (LAST_INSERT_ID(), 'DDR4', 3200, 2933);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@cpu, '인텔 코어 i5-14490F (병행수입)', '인텔', 195000, 26500, NULL);
INSERT INTO cpus (module_id, socket, cores, threads, has_graphics, clock_speed, tdp_watt, overclockable) VALUES (LAST_INSERT_ID(), 'LGA1700', 10, 16, 0, '2.8GHz', 65, 0);
INSERT INTO cpu_memory_clocks (cpu_id, memory_spec, max_clock_2dimm, max_clock_4dimm) VALUES (LAST_INSERT_ID(), 'DDR5', 4800, 4000), (LAST_INSERT_ID(), 'DDR4', 3200, 2933);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@cpu, '인텔 코어 i5-14500 (병행수입)', '인텔', 272000, 33500, NULL);
INSERT INTO cpus (module_id, socket, cores, threads, has_graphics, clock_speed, tdp_watt, overclockable) VALUES (LAST_INSERT_ID(), 'LGA1700', 14, 20, 1, '2.6GHz', 65, 0);
INSERT INTO cpu_memory_clocks (cpu_id, memory_spec, max_clock_2dimm, max_clock_4dimm) VALUES (LAST_INSERT_ID(), 'DDR5', 4800, 4000), (LAST_INSERT_ID(), 'DDR4', 3200, 2933);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@cpu, '인텔 코어 i5-14600 (벌크)', '인텔', 292000, 35000, NULL);
INSERT INTO cpus (module_id, socket, cores, threads, has_graphics, clock_speed, tdp_watt, overclockable) VALUES (LAST_INSERT_ID(), 'LGA1700', 14, 20, 1, '2.7GHz', 65, 0);
INSERT INTO cpu_memory_clocks (cpu_id, memory_spec, max_clock_2dimm, max_clock_4dimm) VALUES (LAST_INSERT_ID(), 'DDR5', 4800, 4000), (LAST_INSERT_ID(), 'DDR4', 3200, 2933);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@cpu, '인텔 코어 i5-14600 (병행수입)', '인텔', 291000, 35000, NULL);
INSERT INTO cpus (module_id, socket, cores, threads, has_graphics, clock_speed, tdp_watt, overclockable) VALUES (LAST_INSERT_ID(), 'LGA1700', 14, 20, 1, '2.7GHz', 65, 0);
INSERT INTO cpu_memory_clocks (cpu_id, memory_spec, max_clock_2dimm, max_clock_4dimm) VALUES (LAST_INSERT_ID(), 'DDR5', 4800, 4000), (LAST_INSERT_ID(), 'DDR4', 3200, 2933);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@cpu, '인텔 코어 i5-14600K (병행수입)', '인텔', 306000, 38349, NULL);
INSERT INTO cpus (module_id, socket, cores, threads, has_graphics, clock_speed, tdp_watt, overclockable) VALUES (LAST_INSERT_ID(), 'LGA1700', 14, 20, 1, '3.5GHz', 125, 1);
INSERT INTO cpu_memory_clocks (cpu_id, memory_spec, max_clock_2dimm, max_clock_4dimm) VALUES (LAST_INSERT_ID(), 'DDR5', 5600, 4400), (LAST_INSERT_ID(), 'DDR4', 3200, 2933);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@cpu, '인텔 코어 i5-14600KF (멀티팩)', '인텔', 289000, 38300, NULL);
INSERT INTO cpus (module_id, socket, cores, threads, has_graphics, clock_speed, tdp_watt, overclockable) VALUES (LAST_INSERT_ID(), 'LGA1700', 14, 20, 0, '3.5GHz', 125, 1);
INSERT INTO cpu_memory_clocks (cpu_id, memory_spec, max_clock_2dimm, max_clock_4dimm) VALUES (LAST_INSERT_ID(), 'DDR5', 5600, 4400), (LAST_INSERT_ID(), 'DDR4', 3200, 2933);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@cpu, '인텔 코어 i7-14700 (멀티팩)', '인텔', 447000, 46000, NULL);
INSERT INTO cpus (module_id, socket, cores, threads, has_graphics, clock_speed, tdp_watt, overclockable) VALUES (LAST_INSERT_ID(), 'LGA1700', 20, 28, 1, '2.1GHz', 65, 0);
INSERT INTO cpu_memory_clocks (cpu_id, memory_spec, max_clock_2dimm, max_clock_4dimm) VALUES (LAST_INSERT_ID(), 'DDR5', 5600, 4400), (LAST_INSERT_ID(), 'DDR4', 3200, 2933);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@cpu, '인텔 코어 i7-14700 (병행수입)', '인텔', 423000, 46000, NULL);
INSERT INTO cpus (module_id, socket, cores, threads, has_graphics, clock_speed, tdp_watt, overclockable) VALUES (LAST_INSERT_ID(), 'LGA1700', 20, 28, 1, '2.1GHz', 65, 0);
INSERT INTO cpu_memory_clocks (cpu_id, memory_spec, max_clock_2dimm, max_clock_4dimm) VALUES (LAST_INSERT_ID(), 'DDR5', 5600, 4400), (LAST_INSERT_ID(), 'DDR4', 3200, 2933);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@cpu, '인텔 코어 i7-14700F (멀티팩)', '인텔', 414000, 46000, NULL);
INSERT INTO cpus (module_id, socket, cores, threads, has_graphics, clock_speed, tdp_watt, overclockable) VALUES (LAST_INSERT_ID(), 'LGA1700', 20, 28, 0, '2.1GHz', 65, 0);
INSERT INTO cpu_memory_clocks (cpu_id, memory_spec, max_clock_2dimm, max_clock_4dimm) VALUES (LAST_INSERT_ID(), 'DDR5', 5600, 4400), (LAST_INSERT_ID(), 'DDR4', 3200, 2933);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@cpu, '인텔 코어 i7-14700F (병행수입)', '인텔', 402000, 46000, NULL);
INSERT INTO cpus (module_id, socket, cores, threads, has_graphics, clock_speed, tdp_watt, overclockable) VALUES (LAST_INSERT_ID(), 'LGA1700', 20, 28, 0, '2.1GHz', 65, 0);
INSERT INTO cpu_memory_clocks (cpu_id, memory_spec, max_clock_2dimm, max_clock_4dimm) VALUES (LAST_INSERT_ID(), 'DDR5', 5600, 4400), (LAST_INSERT_ID(), 'DDR4', 3200, 2933);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@cpu, '인텔 코어 i7-14700K (멀티팩)', '인텔', 505000, 51906, NULL);
INSERT INTO cpus (module_id, socket, cores, threads, has_graphics, clock_speed, tdp_watt, overclockable) VALUES (LAST_INSERT_ID(), 'LGA1700', 20, 28, 1, '3.4GHz', 125, 1);
INSERT INTO cpu_memory_clocks (cpu_id, memory_spec, max_clock_2dimm, max_clock_4dimm) VALUES (LAST_INSERT_ID(), 'DDR5', 5600, 4400), (LAST_INSERT_ID(), 'DDR4', 3200, 2933);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@cpu, '인텔 코어 i7-14700K (병행수입)', '인텔', 482000, 51906, NULL);
INSERT INTO cpus (module_id, socket, cores, threads, has_graphics, clock_speed, tdp_watt, overclockable) VALUES (LAST_INSERT_ID(), 'LGA1700', 20, 28, 1, '3.4GHz', 125, 1);
INSERT INTO cpu_memory_clocks (cpu_id, memory_spec, max_clock_2dimm, max_clock_4dimm) VALUES (LAST_INSERT_ID(), 'DDR5', 5600, 4400), (LAST_INSERT_ID(), 'DDR4', 3200, 2933);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@cpu, '인텔 코어 i7-14700KF (벌크)', '인텔', 466000, 51800, NULL);
INSERT INTO cpus (module_id, socket, cores, threads, has_graphics, clock_speed, tdp_watt, overclockable) VALUES (LAST_INSERT_ID(), 'LGA1700', 20, 28, 0, '3.4GHz', 125, 1);
INSERT INTO cpu_memory_clocks (cpu_id, memory_spec, max_clock_2dimm, max_clock_4dimm) VALUES (LAST_INSERT_ID(), 'DDR5', 5600, 4400), (LAST_INSERT_ID(), 'DDR4', 3200, 2933);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@cpu, '인텔 코어 i7-14700KF (병행수입)', '인텔', 440000, 51800, NULL);
INSERT INTO cpus (module_id, socket, cores, threads, has_graphics, clock_speed, tdp_watt, overclockable) VALUES (LAST_INSERT_ID(), 'LGA1700', 20, 28, 0, '3.4GHz', 125, 1);
INSERT INTO cpu_memory_clocks (cpu_id, memory_spec, max_clock_2dimm, max_clock_4dimm) VALUES (LAST_INSERT_ID(), 'DDR5', 5600, 4400), (LAST_INSERT_ID(), 'DDR4', 3200, 2933);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@cpu, '인텔 코어 i7-14790F (병행수입)', '인텔', 411000, 42500, NULL);
INSERT INTO cpus (module_id, socket, cores, threads, has_graphics, clock_speed, tdp_watt, overclockable) VALUES (LAST_INSERT_ID(), 'LGA1700', 16, 24, 0, '2.1GHz', 65, 0);
INSERT INTO cpu_memory_clocks (cpu_id, memory_spec, max_clock_2dimm, max_clock_4dimm) VALUES (LAST_INSERT_ID(), 'DDR5', 5600, 4400), (LAST_INSERT_ID(), 'DDR4', 3200, 2933);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@cpu, '인텔 코어 i9-14900 (멀티팩)', '인텔', 623000, 50000, NULL);
INSERT INTO cpus (module_id, socket, cores, threads, has_graphics, clock_speed, tdp_watt, overclockable) VALUES (LAST_INSERT_ID(), 'LGA1700', 24, 32, 1, '2.0GHz', 65, 0);
INSERT INTO cpu_memory_clocks (cpu_id, memory_spec, max_clock_2dimm, max_clock_4dimm) VALUES (LAST_INSERT_ID(), 'DDR5', 5600, 4400), (LAST_INSERT_ID(), 'DDR4', 3200, 2933);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@cpu, '인텔 코어 i9-14900 (병행수입)', '인텔', 588000, 50000, NULL);
INSERT INTO cpus (module_id, socket, cores, threads, has_graphics, clock_speed, tdp_watt, overclockable) VALUES (LAST_INSERT_ID(), 'LGA1700', 24, 32, 1, '2.0GHz', 65, 0);
INSERT INTO cpu_memory_clocks (cpu_id, memory_spec, max_clock_2dimm, max_clock_4dimm) VALUES (LAST_INSERT_ID(), 'DDR5', 5600, 4400), (LAST_INSERT_ID(), 'DDR4', 3200, 2933);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@cpu, '인텔 코어 i9-14900F (벌크)', '인텔', 584000, 50000, NULL);
INSERT INTO cpus (module_id, socket, cores, threads, has_graphics, clock_speed, tdp_watt, overclockable) VALUES (LAST_INSERT_ID(), 'LGA1700', 24, 32, 0, '2.0GHz', 65, 0);
INSERT INTO cpu_memory_clocks (cpu_id, memory_spec, max_clock_2dimm, max_clock_4dimm) VALUES (LAST_INSERT_ID(), 'DDR5', 5600, 4400), (LAST_INSERT_ID(), 'DDR4', 3200, 2933);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@cpu, '인텔 코어 i9-14900F (병행수입)', '인텔', 569000, 50000, NULL);
INSERT INTO cpus (module_id, socket, cores, threads, has_graphics, clock_speed, tdp_watt, overclockable) VALUES (LAST_INSERT_ID(), 'LGA1700', 24, 32, 0, '2.0GHz', 65, 0);
INSERT INTO cpu_memory_clocks (cpu_id, memory_spec, max_clock_2dimm, max_clock_4dimm) VALUES (LAST_INSERT_ID(), 'DDR5', 5600, 4400), (LAST_INSERT_ID(), 'DDR4', 3200, 2933);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@cpu, '인텔 코어 i9-14900K (병행수입)', '인텔', 651000, 60500, NULL);
INSERT INTO cpus (module_id, socket, cores, threads, has_graphics, clock_speed, tdp_watt, overclockable) VALUES (LAST_INSERT_ID(), 'LGA1700', 24, 32, 1, '3.2GHz', 125, 1);
INSERT INTO cpu_memory_clocks (cpu_id, memory_spec, max_clock_2dimm, max_clock_4dimm) VALUES (LAST_INSERT_ID(), 'DDR5', 5600, 4400), (LAST_INSERT_ID(), 'DDR4', 3200, 2933);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@cpu, '인텔 코어 i9-14900KF (멀티팩)', '인텔', 661000, 60500, NULL);
INSERT INTO cpus (module_id, socket, cores, threads, has_graphics, clock_speed, tdp_watt, overclockable) VALUES (LAST_INSERT_ID(), 'LGA1700', 24, 32, 0, '3.2GHz', 125, 1);
INSERT INTO cpu_memory_clocks (cpu_id, memory_spec, max_clock_2dimm, max_clock_4dimm) VALUES (LAST_INSERT_ID(), 'DDR5', 5600, 4400), (LAST_INSERT_ID(), 'DDR4', 3200, 2933);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@cpu, '인텔 코어 i9-14900KS (벌크)', '인텔', 788000, 63000, NULL);
INSERT INTO cpus (module_id, socket, cores, threads, has_graphics, clock_speed, tdp_watt, overclockable) VALUES (LAST_INSERT_ID(), 'LGA1700', 24, 32, 1, '3.2GHz', 150, 1);
INSERT INTO cpu_memory_clocks (cpu_id, memory_spec, max_clock_2dimm, max_clock_4dimm) VALUES (LAST_INSERT_ID(), 'DDR5', 5600, 4400), (LAST_INSERT_ID(), 'DDR4', 3200, 2933);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@cpu, '인텔 코어 i9-14900KS (병행수입)', '인텔', 769000, 63000, NULL);
INSERT INTO cpus (module_id, socket, cores, threads, has_graphics, clock_speed, tdp_watt, overclockable) VALUES (LAST_INSERT_ID(), 'LGA1700', 24, 32, 1, '3.2GHz', 150, 1);
INSERT INTO cpu_memory_clocks (cpu_id, memory_spec, max_clock_2dimm, max_clock_4dimm) VALUES (LAST_INSERT_ID(), 'DDR5', 5600, 4400), (LAST_INSERT_ID(), 'DDR4', 3200, 2933);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@cpu, '인텔 코어 i3-14100T (멀티팩)', '인텔', 167000, 13000, NULL);
INSERT INTO cpus (module_id, socket, cores, threads, has_graphics, clock_speed, tdp_watt, overclockable) VALUES (LAST_INSERT_ID(), 'LGA1700', 4, 8, 1, '2.7GHz', 35, 0);
INSERT INTO cpu_memory_clocks (cpu_id, memory_spec, max_clock_2dimm, max_clock_4dimm) VALUES (LAST_INSERT_ID(), 'DDR5', 4800, 4000), (LAST_INSERT_ID(), 'DDR4', 3200, 2933);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@cpu, '인텔 코어 i3-14100T (병행수입)', '인텔', 160000, 13000, NULL);
INSERT INTO cpus (module_id, socket, cores, threads, has_graphics, clock_speed, tdp_watt, overclockable) VALUES (LAST_INSERT_ID(), 'LGA1700', 4, 8, 1, '2.7GHz', 35, 0);
INSERT INTO cpu_memory_clocks (cpu_id, memory_spec, max_clock_2dimm, max_clock_4dimm) VALUES (LAST_INSERT_ID(), 'DDR5', 4800, 4000), (LAST_INSERT_ID(), 'DDR4', 3200, 2933);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@cpu, '인텔 코어 i5-14400T (벌크)', '인텔', 215000, 20500, NULL);
INSERT INTO cpus (module_id, socket, cores, threads, has_graphics, clock_speed, tdp_watt, overclockable) VALUES (LAST_INSERT_ID(), 'LGA1700', 10, 16, 1, '1.5GHz', 35, 0);
INSERT INTO cpu_memory_clocks (cpu_id, memory_spec, max_clock_2dimm, max_clock_4dimm) VALUES (LAST_INSERT_ID(), 'DDR5', 4800, 4000), (LAST_INSERT_ID(), 'DDR4', 3200, 2933);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@cpu, '인텔 코어 i5-14400T (멀티팩)', '인텔', 214000, 20500, NULL);
INSERT INTO cpus (module_id, socket, cores, threads, has_graphics, clock_speed, tdp_watt, overclockable) VALUES (LAST_INSERT_ID(), 'LGA1700', 10, 16, 1, '1.5GHz', 35, 0);
INSERT INTO cpu_memory_clocks (cpu_id, memory_spec, max_clock_2dimm, max_clock_4dimm) VALUES (LAST_INSERT_ID(), 'DDR5', 4800, 4000), (LAST_INSERT_ID(), 'DDR4', 3200, 2933);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@cpu, '인텔 코어 i5-14400T (병행수입)', '인텔', 208000, 20500, NULL);
INSERT INTO cpus (module_id, socket, cores, threads, has_graphics, clock_speed, tdp_watt, overclockable) VALUES (LAST_INSERT_ID(), 'LGA1700', 10, 16, 1, '1.5GHz', 35, 0);
INSERT INTO cpu_memory_clocks (cpu_id, memory_spec, max_clock_2dimm, max_clock_4dimm) VALUES (LAST_INSERT_ID(), 'DDR5', 4800, 4000), (LAST_INSERT_ID(), 'DDR4', 3200, 2933);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@cpu, '인텔 코어 i5-14500T (벌크)', '인텔', 270000, 26500, NULL);
INSERT INTO cpus (module_id, socket, cores, threads, has_graphics, clock_speed, tdp_watt, overclockable) VALUES (LAST_INSERT_ID(), 'LGA1700', 14, 20, 1, '1.7GHz', 35, 0);
INSERT INTO cpu_memory_clocks (cpu_id, memory_spec, max_clock_2dimm, max_clock_4dimm) VALUES (LAST_INSERT_ID(), 'DDR5', 4800, 4000), (LAST_INSERT_ID(), 'DDR4', 3200, 2933);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@cpu, '인텔 코어 i5-14500T (멀티팩)', '인텔', 278000, 26500, NULL);
INSERT INTO cpus (module_id, socket, cores, threads, has_graphics, clock_speed, tdp_watt, overclockable) VALUES (LAST_INSERT_ID(), 'LGA1700', 14, 20, 1, '1.7GHz', 35, 0);
INSERT INTO cpu_memory_clocks (cpu_id, memory_spec, max_clock_2dimm, max_clock_4dimm) VALUES (LAST_INSERT_ID(), 'DDR5', 4800, 4000), (LAST_INSERT_ID(), 'DDR4', 3200, 2933);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@cpu, '인텔 코어 i5-14500T (병행수입)', '인텔', 268000, 26500, NULL);
INSERT INTO cpus (module_id, socket, cores, threads, has_graphics, clock_speed, tdp_watt, overclockable) VALUES (LAST_INSERT_ID(), 'LGA1700', 14, 20, 1, '1.7GHz', 35, 0);
INSERT INTO cpu_memory_clocks (cpu_id, memory_spec, max_clock_2dimm, max_clock_4dimm) VALUES (LAST_INSERT_ID(), 'DDR5', 4800, 4000), (LAST_INSERT_ID(), 'DDR4', 3200, 2933);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@cpu, '인텔 코어 i5-14600T (벌크)', '인텔', 279000, 28000, NULL);
INSERT INTO cpus (module_id, socket, cores, threads, has_graphics, clock_speed, tdp_watt, overclockable) VALUES (LAST_INSERT_ID(), 'LGA1700', 14, 20, 1, '1.8GHz', 35, 0);
INSERT INTO cpu_memory_clocks (cpu_id, memory_spec, max_clock_2dimm, max_clock_4dimm) VALUES (LAST_INSERT_ID(), 'DDR5', 4800, 4000), (LAST_INSERT_ID(), 'DDR4', 3200, 2933);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@cpu, '인텔 코어 i5-14600T (멀티팩)', '인텔', 291000, 28000, NULL);
INSERT INTO cpus (module_id, socket, cores, threads, has_graphics, clock_speed, tdp_watt, overclockable) VALUES (LAST_INSERT_ID(), 'LGA1700', 14, 20, 1, '1.8GHz', 35, 0);
INSERT INTO cpu_memory_clocks (cpu_id, memory_spec, max_clock_2dimm, max_clock_4dimm) VALUES (LAST_INSERT_ID(), 'DDR5', 4800, 4000), (LAST_INSERT_ID(), 'DDR4', 3200, 2933);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@cpu, '인텔 코어 i7-14700T (벌크)', '인텔', 434000, 34000, NULL);
INSERT INTO cpus (module_id, socket, cores, threads, has_graphics, clock_speed, tdp_watt, overclockable) VALUES (LAST_INSERT_ID(), 'LGA1700', 20, 28, 1, '1.3GHz', 35, 0);
INSERT INTO cpu_memory_clocks (cpu_id, memory_spec, max_clock_2dimm, max_clock_4dimm) VALUES (LAST_INSERT_ID(), 'DDR5', 5600, 4400), (LAST_INSERT_ID(), 'DDR4', 3200, 2933);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@cpu, '인텔 코어 i7-14700T (병행수입)', '인텔', 417000, 34000, NULL);
INSERT INTO cpus (module_id, socket, cores, threads, has_graphics, clock_speed, tdp_watt, overclockable) VALUES (LAST_INSERT_ID(), 'LGA1700', 20, 28, 1, '1.3GHz', 35, 0);
INSERT INTO cpu_memory_clocks (cpu_id, memory_spec, max_clock_2dimm, max_clock_4dimm) VALUES (LAST_INSERT_ID(), 'DDR5', 5600, 4400), (LAST_INSERT_ID(), 'DDR4', 3200, 2933);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@cpu, '인텔 코어 i9-14900T (병행수입)', '인텔', 587000, 37000, NULL);
INSERT INTO cpus (module_id, socket, cores, threads, has_graphics, clock_speed, tdp_watt, overclockable) VALUES (LAST_INSERT_ID(), 'LGA1700', 24, 32, 1, '1.1GHz', 35, 0);
INSERT INTO cpu_memory_clocks (cpu_id, memory_spec, max_clock_2dimm, max_clock_4dimm) VALUES (LAST_INSERT_ID(), 'DDR5', 5600, 4400), (LAST_INSERT_ID(), 'DDR4', 3200, 2933);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@cpu, '인텔 펜티엄 골드 G7400 (병행수입)', '인텔', 82000, 6500, NULL);
INSERT INTO cpus (module_id, socket, cores, threads, has_graphics, clock_speed, tdp_watt, overclockable) VALUES (LAST_INSERT_ID(), 'LGA1700', 2, 4, 1, '3.7GHz', 46, 0);
INSERT INTO cpu_memory_clocks (cpu_id, memory_spec, max_clock_2dimm, max_clock_4dimm) VALUES (LAST_INSERT_ID(), 'DDR5', 4800, 4000), (LAST_INSERT_ID(), 'DDR4', 3200, 2933);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@cpu, '인텔 셀러론 G6900 (멀티팩)', '인텔', 66000, 3800, NULL);
INSERT INTO cpus (module_id, socket, cores, threads, has_graphics, clock_speed, tdp_watt, overclockable) VALUES (LAST_INSERT_ID(), 'LGA1700', 2, 2, 1, '3.4GHz', 46, 0);
INSERT INTO cpu_memory_clocks (cpu_id, memory_spec, max_clock_2dimm, max_clock_4dimm) VALUES (LAST_INSERT_ID(), 'DDR5', 4800, 4000), (LAST_INSERT_ID(), 'DDR4', 3200, 2933);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@cpu, '인텔 셀러론 G6900 (병행수입)', '인텔', 63000, 3800, NULL);
INSERT INTO cpus (module_id, socket, cores, threads, has_graphics, clock_speed, tdp_watt, overclockable) VALUES (LAST_INSERT_ID(), 'LGA1700', 2, 2, 1, '3.4GHz', 46, 0);
INSERT INTO cpu_memory_clocks (cpu_id, memory_spec, max_clock_2dimm, max_clock_4dimm) VALUES (LAST_INSERT_ID(), 'DDR5', 4800, 4000), (LAST_INSERT_ID(), 'DDR4', 3200, 2933);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@cpu, 'AMD 라이젠3 3100 (병행수입)', 'AMD', 72000, 11800, NULL);
INSERT INTO cpus (module_id, socket, cores, threads, has_graphics, clock_speed, tdp_watt, overclockable) VALUES (LAST_INSERT_ID(), 'AM4', 4, 8, 0, '3.6GHz', 65, 1);
INSERT INTO cpu_memory_clocks (cpu_id, memory_spec, max_clock_2dimm, max_clock_4dimm) VALUES (LAST_INSERT_ID(), 'DDR4', 3200, 2667);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@cpu, 'AMD 라이젠3 3300X (멀티팩)', 'AMD', 96000, 12800, NULL);
INSERT INTO cpus (module_id, socket, cores, threads, has_graphics, clock_speed, tdp_watt, overclockable) VALUES (LAST_INSERT_ID(), 'AM4', 4, 8, 0, '3.8GHz', 65, 1);
INSERT INTO cpu_memory_clocks (cpu_id, memory_spec, max_clock_2dimm, max_clock_4dimm) VALUES (LAST_INSERT_ID(), 'DDR4', 3200, 2667);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@cpu, 'AMD 라이젠3 3300X (병행수입)', 'AMD', 91000, 12800, NULL);
INSERT INTO cpus (module_id, socket, cores, threads, has_graphics, clock_speed, tdp_watt, overclockable) VALUES (LAST_INSERT_ID(), 'AM4', 4, 8, 0, '3.8GHz', 65, 1);
INSERT INTO cpu_memory_clocks (cpu_id, memory_spec, max_clock_2dimm, max_clock_4dimm) VALUES (LAST_INSERT_ID(), 'DDR4', 3200, 2667);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@cpu, 'AMD 라이젠3 3200G (멀티팩)', 'AMD', 76000, 7200, NULL);
INSERT INTO cpus (module_id, socket, cores, threads, has_graphics, clock_speed, tdp_watt, overclockable) VALUES (LAST_INSERT_ID(), 'AM4', 4, 4, 1, '3.6GHz', 65, 1);
INSERT INTO cpu_memory_clocks (cpu_id, memory_spec, max_clock_2dimm, max_clock_4dimm) VALUES (LAST_INSERT_ID(), 'DDR4', 3200, 2667);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@cpu, 'AMD 라이젠3 3200G (병행수입)', 'AMD', 71000, 7200, NULL);
INSERT INTO cpus (module_id, socket, cores, threads, has_graphics, clock_speed, tdp_watt, overclockable) VALUES (LAST_INSERT_ID(), 'AM4', 4, 4, 1, '3.6GHz', 65, 1);
INSERT INTO cpu_memory_clocks (cpu_id, memory_spec, max_clock_2dimm, max_clock_4dimm) VALUES (LAST_INSERT_ID(), 'DDR4', 3200, 2667);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@cpu, 'AMD 라이젠5 3400G (멀티팩)', 'AMD', 106000, 9300, NULL);
INSERT INTO cpus (module_id, socket, cores, threads, has_graphics, clock_speed, tdp_watt, overclockable) VALUES (LAST_INSERT_ID(), 'AM4', 4, 8, 1, '3.7GHz', 65, 1);
INSERT INTO cpu_memory_clocks (cpu_id, memory_spec, max_clock_2dimm, max_clock_4dimm) VALUES (LAST_INSERT_ID(), 'DDR4', 3200, 2667);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@cpu, 'AMD 라이젠3 4100 (벌크)', 'AMD', 63000, 11200, NULL);
INSERT INTO cpus (module_id, socket, cores, threads, has_graphics, clock_speed, tdp_watt, overclockable) VALUES (LAST_INSERT_ID(), 'AM4', 4, 8, 0, '3.8GHz', 65, 1);
INSERT INTO cpu_memory_clocks (cpu_id, memory_spec, max_clock_2dimm, max_clock_4dimm) VALUES (LAST_INSERT_ID(), 'DDR4', 3200, 2667);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@cpu, 'AMD 라이젠3 4100 (멀티팩)', 'AMD', 65000, 11200, NULL);
INSERT INTO cpus (module_id, socket, cores, threads, has_graphics, clock_speed, tdp_watt, overclockable) VALUES (LAST_INSERT_ID(), 'AM4', 4, 8, 0, '3.8GHz', 65, 1);
INSERT INTO cpu_memory_clocks (cpu_id, memory_spec, max_clock_2dimm, max_clock_4dimm) VALUES (LAST_INSERT_ID(), 'DDR4', 3200, 2667);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@cpu, 'AMD 라이젠5 3600 (벌크)', 'AMD', 100000, 17800, NULL);
INSERT INTO cpus (module_id, socket, cores, threads, has_graphics, clock_speed, tdp_watt, overclockable) VALUES (LAST_INSERT_ID(), 'AM4', 6, 12, 0, '3.6GHz', 65, 1);
INSERT INTO cpu_memory_clocks (cpu_id, memory_spec, max_clock_2dimm, max_clock_4dimm) VALUES (LAST_INSERT_ID(), 'DDR4', 3200, 2667);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@cpu, 'AMD 라이젠5 3600 (병행수입)', 'AMD', 98000, 17800, NULL);
INSERT INTO cpus (module_id, socket, cores, threads, has_graphics, clock_speed, tdp_watt, overclockable) VALUES (LAST_INSERT_ID(), 'AM4', 6, 12, 0, '3.6GHz', 65, 1);
INSERT INTO cpu_memory_clocks (cpu_id, memory_spec, max_clock_2dimm, max_clock_4dimm) VALUES (LAST_INSERT_ID(), 'DDR4', 3200, 2667);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@cpu, 'AMD 라이젠5 3600X (벌크)', 'AMD', 119000, 18300, NULL);
INSERT INTO cpus (module_id, socket, cores, threads, has_graphics, clock_speed, tdp_watt, overclockable) VALUES (LAST_INSERT_ID(), 'AM4', 6, 12, 0, '3.8GHz', 95, 1);
INSERT INTO cpu_memory_clocks (cpu_id, memory_spec, max_clock_2dimm, max_clock_4dimm) VALUES (LAST_INSERT_ID(), 'DDR4', 3200, 2667);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@cpu, 'AMD 라이젠5 3600X (병행수입)', 'AMD', 115000, 18300, NULL);
INSERT INTO cpus (module_id, socket, cores, threads, has_graphics, clock_speed, tdp_watt, overclockable) VALUES (LAST_INSERT_ID(), 'AM4', 6, 12, 0, '3.8GHz', 95, 1);
INSERT INTO cpu_memory_clocks (cpu_id, memory_spec, max_clock_2dimm, max_clock_4dimm) VALUES (LAST_INSERT_ID(), 'DDR4', 3200, 2667);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@cpu, 'AMD 라이젠5 3600XT (멀티팩)', 'AMD', 131000, 18800, NULL);
INSERT INTO cpus (module_id, socket, cores, threads, has_graphics, clock_speed, tdp_watt, overclockable) VALUES (LAST_INSERT_ID(), 'AM4', 6, 12, 0, '3.8GHz', 95, 1);
INSERT INTO cpu_memory_clocks (cpu_id, memory_spec, max_clock_2dimm, max_clock_4dimm) VALUES (LAST_INSERT_ID(), 'DDR4', 3200, 2667);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@cpu, 'AMD 라이젠5 4500 (멀티팩)', 'AMD', 86000, 16300, NULL);
INSERT INTO cpus (module_id, socket, cores, threads, has_graphics, clock_speed, tdp_watt, overclockable) VALUES (LAST_INSERT_ID(), 'AM4', 6, 12, 0, '3.6GHz', 65, 1);
INSERT INTO cpu_memory_clocks (cpu_id, memory_spec, max_clock_2dimm, max_clock_4dimm) VALUES (LAST_INSERT_ID(), 'DDR4', 3200, 2667);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@cpu, 'AMD 라이젠5 4500 (병행수입)', 'AMD', 78000, 16300, NULL);
INSERT INTO cpus (module_id, socket, cores, threads, has_graphics, clock_speed, tdp_watt, overclockable) VALUES (LAST_INSERT_ID(), 'AM4', 6, 12, 0, '3.6GHz', 65, 1);
INSERT INTO cpu_memory_clocks (cpu_id, memory_spec, max_clock_2dimm, max_clock_4dimm) VALUES (LAST_INSERT_ID(), 'DDR4', 3200, 2667);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@cpu, 'AMD 라이젠5 4600G (벌크)', 'AMD', 100000, 16400, NULL);
INSERT INTO cpus (module_id, socket, cores, threads, has_graphics, clock_speed, tdp_watt, overclockable) VALUES (LAST_INSERT_ID(), 'AM4', 6, 12, 1, '3.7GHz', 65, 1);
INSERT INTO cpu_memory_clocks (cpu_id, memory_spec, max_clock_2dimm, max_clock_4dimm) VALUES (LAST_INSERT_ID(), 'DDR4', 3200, 2667);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@cpu, 'AMD 라이젠5 4600G (병행수입)', 'AMD', 98000, 16400, NULL);
INSERT INTO cpus (module_id, socket, cores, threads, has_graphics, clock_speed, tdp_watt, overclockable) VALUES (LAST_INSERT_ID(), 'AM4', 6, 12, 1, '3.7GHz', 65, 1);
INSERT INTO cpu_memory_clocks (cpu_id, memory_spec, max_clock_2dimm, max_clock_4dimm) VALUES (LAST_INSERT_ID(), 'DDR4', 3200, 2667);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@cpu, 'AMD 라이젠5 5500 (멀티팩)', 'AMD', 93000, 19500, NULL);
INSERT INTO cpus (module_id, socket, cores, threads, has_graphics, clock_speed, tdp_watt, overclockable) VALUES (LAST_INSERT_ID(), 'AM4', 6, 12, 0, '3.6GHz', 65, 1);
INSERT INTO cpu_memory_clocks (cpu_id, memory_spec, max_clock_2dimm, max_clock_4dimm) VALUES (LAST_INSERT_ID(), 'DDR4', 3200, 2667);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@cpu, 'AMD 라이젠5 5500GT (벌크)', 'AMD', 108000, 19800, NULL);
INSERT INTO cpus (module_id, socket, cores, threads, has_graphics, clock_speed, tdp_watt, overclockable) VALUES (LAST_INSERT_ID(), 'AM4', 6, 12, 1, '3.6GHz', 65, 1);
INSERT INTO cpu_memory_clocks (cpu_id, memory_spec, max_clock_2dimm, max_clock_4dimm) VALUES (LAST_INSERT_ID(), 'DDR4', 3200, 2667);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@cpu, 'AMD 라이젠5 5600 (벌크)', 'AMD', 127000, 21517, NULL);
INSERT INTO cpus (module_id, socket, cores, threads, has_graphics, clock_speed, tdp_watt, overclockable) VALUES (LAST_INSERT_ID(), 'AM4', 6, 12, 0, '3.5GHz', 65, 1);
INSERT INTO cpu_memory_clocks (cpu_id, memory_spec, max_clock_2dimm, max_clock_4dimm) VALUES (LAST_INSERT_ID(), 'DDR4', 3200, 2667);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@cpu, 'AMD 라이젠5 5600 (병행수입)', 'AMD', 120000, 21517, NULL);
INSERT INTO cpus (module_id, socket, cores, threads, has_graphics, clock_speed, tdp_watt, overclockable) VALUES (LAST_INSERT_ID(), 'AM4', 6, 12, 0, '3.5GHz', 65, 1);
INSERT INTO cpu_memory_clocks (cpu_id, memory_spec, max_clock_2dimm, max_clock_4dimm) VALUES (LAST_INSERT_ID(), 'DDR4', 3200, 2667);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@cpu, 'AMD 라이젠5 5600X (병행수입)', 'AMD', 147000, 22000, NULL);
INSERT INTO cpus (module_id, socket, cores, threads, has_graphics, clock_speed, tdp_watt, overclockable) VALUES (LAST_INSERT_ID(), 'AM4', 6, 12, 0, '3.7GHz', 65, 1);
INSERT INTO cpu_memory_clocks (cpu_id, memory_spec, max_clock_2dimm, max_clock_4dimm) VALUES (LAST_INSERT_ID(), 'DDR4', 3200, 2667);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@cpu, 'AMD 라이젠5 5600G (벌크)', 'AMD', 125000, 19900, NULL);
INSERT INTO cpus (module_id, socket, cores, threads, has_graphics, clock_speed, tdp_watt, overclockable) VALUES (LAST_INSERT_ID(), 'AM4', 6, 12, 1, '3.9GHz', 65, 1);
INSERT INTO cpu_memory_clocks (cpu_id, memory_spec, max_clock_2dimm, max_clock_4dimm) VALUES (LAST_INSERT_ID(), 'DDR4', 3200, 2667);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@cpu, 'AMD 라이젠5 5600G (병행수입)', 'AMD', 129000, 19900, NULL);
INSERT INTO cpus (module_id, socket, cores, threads, has_graphics, clock_speed, tdp_watt, overclockable) VALUES (LAST_INSERT_ID(), 'AM4', 6, 12, 1, '3.9GHz', 65, 1);
INSERT INTO cpu_memory_clocks (cpu_id, memory_spec, max_clock_2dimm, max_clock_4dimm) VALUES (LAST_INSERT_ID(), 'DDR4', 3200, 2667);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@cpu, 'AMD 라이젠5 5600GT (벌크)', 'AMD', 122000, 20100, NULL);
INSERT INTO cpus (module_id, socket, cores, threads, has_graphics, clock_speed, tdp_watt, overclockable) VALUES (LAST_INSERT_ID(), 'AM4', 6, 12, 1, '3.6GHz', 65, 1);
INSERT INTO cpu_memory_clocks (cpu_id, memory_spec, max_clock_2dimm, max_clock_4dimm) VALUES (LAST_INSERT_ID(), 'DDR4', 3200, 2667);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@cpu, 'AMD 라이젠5 5600GT (멀티팩)', 'AMD', 123000, 20100, NULL);
INSERT INTO cpus (module_id, socket, cores, threads, has_graphics, clock_speed, tdp_watt, overclockable) VALUES (LAST_INSERT_ID(), 'AM4', 6, 12, 1, '3.6GHz', 65, 1);
INSERT INTO cpu_memory_clocks (cpu_id, memory_spec, max_clock_2dimm, max_clock_4dimm) VALUES (LAST_INSERT_ID(), 'DDR4', 3200, 2667);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@cpu, 'AMD 라이젠5 5600T (벌크)', 'AMD', 116000, 21300, NULL);
INSERT INTO cpus (module_id, socket, cores, threads, has_graphics, clock_speed, tdp_watt, overclockable) VALUES (LAST_INSERT_ID(), 'AM4', 6, 12, 0, '3.5GHz', 65, 1);
INSERT INTO cpu_memory_clocks (cpu_id, memory_spec, max_clock_2dimm, max_clock_4dimm) VALUES (LAST_INSERT_ID(), 'DDR4', 3200, 2667);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@cpu, 'AMD 라이젠5 5600T (멀티팩)', 'AMD', 117000, 21300, NULL);
INSERT INTO cpus (module_id, socket, cores, threads, has_graphics, clock_speed, tdp_watt, overclockable) VALUES (LAST_INSERT_ID(), 'AM4', 6, 12, 0, '3.5GHz', 65, 1);
INSERT INTO cpu_memory_clocks (cpu_id, memory_spec, max_clock_2dimm, max_clock_4dimm) VALUES (LAST_INSERT_ID(), 'DDR4', 3200, 2667);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@cpu, 'AMD 라이젠5 5600T (병행수입)', 'AMD', 113000, 21300, NULL);
INSERT INTO cpus (module_id, socket, cores, threads, has_graphics, clock_speed, tdp_watt, overclockable) VALUES (LAST_INSERT_ID(), 'AM4', 6, 12, 0, '3.5GHz', 65, 1);
INSERT INTO cpu_memory_clocks (cpu_id, memory_spec, max_clock_2dimm, max_clock_4dimm) VALUES (LAST_INSERT_ID(), 'DDR4', 3200, 2667);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@cpu, 'AMD 라이젠5 5600XT (멀티팩)', 'AMD', 141000, 22300, NULL);
INSERT INTO cpus (module_id, socket, cores, threads, has_graphics, clock_speed, tdp_watt, overclockable) VALUES (LAST_INSERT_ID(), 'AM4', 6, 12, 0, '3.7GHz', 65, 1);
INSERT INTO cpu_memory_clocks (cpu_id, memory_spec, max_clock_2dimm, max_clock_4dimm) VALUES (LAST_INSERT_ID(), 'DDR4', 3200, 2667);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@cpu, 'AMD 라이젠5 5600X3D (벌크)', 'AMD', 239000, 22000, NULL);
INSERT INTO cpus (module_id, socket, cores, threads, has_graphics, clock_speed, tdp_watt, overclockable) VALUES (LAST_INSERT_ID(), 'AM4', 6, 12, 0, '3.3GHz', 105, 0);
INSERT INTO cpu_memory_clocks (cpu_id, memory_spec, max_clock_2dimm, max_clock_4dimm) VALUES (LAST_INSERT_ID(), 'DDR4', 3200, 2667);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@cpu, 'AMD 라이젠5 5600X3D (병행수입)', 'AMD', 234000, 22000, NULL);
INSERT INTO cpus (module_id, socket, cores, threads, has_graphics, clock_speed, tdp_watt, overclockable) VALUES (LAST_INSERT_ID(), 'AM4', 6, 12, 0, '3.3GHz', 105, 0);
INSERT INTO cpu_memory_clocks (cpu_id, memory_spec, max_clock_2dimm, max_clock_4dimm) VALUES (LAST_INSERT_ID(), 'DDR4', 3200, 2667);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@cpu, 'AMD 라이젠7 3700X (병행수입)', 'AMD', 167000, 22700, NULL);
INSERT INTO cpus (module_id, socket, cores, threads, has_graphics, clock_speed, tdp_watt, overclockable) VALUES (LAST_INSERT_ID(), 'AM4', 8, 16, 0, '3.6GHz', 65, 1);
INSERT INTO cpu_memory_clocks (cpu_id, memory_spec, max_clock_2dimm, max_clock_4dimm) VALUES (LAST_INSERT_ID(), 'DDR4', 3200, 2667);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@cpu, 'AMD 라이젠7 3800X (병행수입)', 'AMD', 197000, 23500, NULL);
INSERT INTO cpus (module_id, socket, cores, threads, has_graphics, clock_speed, tdp_watt, overclockable) VALUES (LAST_INSERT_ID(), 'AM4', 8, 16, 0, '3.9GHz', 105, 1);
INSERT INTO cpu_memory_clocks (cpu_id, memory_spec, max_clock_2dimm, max_clock_4dimm) VALUES (LAST_INSERT_ID(), 'DDR4', 3200, 2667);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@cpu, 'AMD 라이젠7 3800XT (병행수입)', 'AMD', 208000, 24000, NULL);
INSERT INTO cpus (module_id, socket, cores, threads, has_graphics, clock_speed, tdp_watt, overclockable) VALUES (LAST_INSERT_ID(), 'AM4', 8, 16, 0, '3.9GHz', 105, 1);
INSERT INTO cpu_memory_clocks (cpu_id, memory_spec, max_clock_2dimm, max_clock_4dimm) VALUES (LAST_INSERT_ID(), 'DDR4', 3200, 2667);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@cpu, 'AMD 라이젠7 5700 (벌크)', 'AMD', 166000, 24000, NULL);
INSERT INTO cpus (module_id, socket, cores, threads, has_graphics, clock_speed, tdp_watt, overclockable) VALUES (LAST_INSERT_ID(), 'AM4', 8, 16, 0, '3.7GHz', 65, 1);
INSERT INTO cpu_memory_clocks (cpu_id, memory_spec, max_clock_2dimm, max_clock_4dimm) VALUES (LAST_INSERT_ID(), 'DDR4', 3200, 2667);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@cpu, 'AMD 라이젠7 5700 (병행수입)', 'AMD', 166000, 24000, NULL);
INSERT INTO cpus (module_id, socket, cores, threads, has_graphics, clock_speed, tdp_watt, overclockable) VALUES (LAST_INSERT_ID(), 'AM4', 8, 16, 0, '3.7GHz', 65, 1);
INSERT INTO cpu_memory_clocks (cpu_id, memory_spec, max_clock_2dimm, max_clock_4dimm) VALUES (LAST_INSERT_ID(), 'DDR4', 3200, 2667);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@cpu, 'AMD 라이젠7 5700X (벌크)', 'AMD', 185000, 26700, NULL);
INSERT INTO cpus (module_id, socket, cores, threads, has_graphics, clock_speed, tdp_watt, overclockable) VALUES (LAST_INSERT_ID(), 'AM4', 8, 16, 0, '3.4GHz', 65, 1);
INSERT INTO cpu_memory_clocks (cpu_id, memory_spec, max_clock_2dimm, max_clock_4dimm) VALUES (LAST_INSERT_ID(), 'DDR4', 3200, 2667);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@cpu, 'AMD 라이젠7 5700G (벌크)', 'AMD', 200000, 24500, NULL);
INSERT INTO cpus (module_id, socket, cores, threads, has_graphics, clock_speed, tdp_watt, overclockable) VALUES (LAST_INSERT_ID(), 'AM4', 8, 16, 1, '3.8GHz', 65, 1);
INSERT INTO cpu_memory_clocks (cpu_id, memory_spec, max_clock_2dimm, max_clock_4dimm) VALUES (LAST_INSERT_ID(), 'DDR4', 3200, 2667);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@cpu, 'AMD 라이젠7 5700G (멀티팩)', 'AMD', 205000, 24500, NULL);
INSERT INTO cpus (module_id, socket, cores, threads, has_graphics, clock_speed, tdp_watt, overclockable) VALUES (LAST_INSERT_ID(), 'AM4', 8, 16, 1, '3.8GHz', 65, 1);
INSERT INTO cpu_memory_clocks (cpu_id, memory_spec, max_clock_2dimm, max_clock_4dimm) VALUES (LAST_INSERT_ID(), 'DDR4', 3200, 2667);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@cpu, 'AMD 라이젠7 5700G (병행수입)', 'AMD', 199000, 24500, NULL);
INSERT INTO cpus (module_id, socket, cores, threads, has_graphics, clock_speed, tdp_watt, overclockable) VALUES (LAST_INSERT_ID(), 'AM4', 8, 16, 1, '3.8GHz', 65, 1);
INSERT INTO cpu_memory_clocks (cpu_id, memory_spec, max_clock_2dimm, max_clock_4dimm) VALUES (LAST_INSERT_ID(), 'DDR4', 3200, 2667);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@cpu, 'AMD 라이젠7 5700X3D (멀티팩)', 'AMD', 271000, 26500, NULL);
INSERT INTO cpus (module_id, socket, cores, threads, has_graphics, clock_speed, tdp_watt, overclockable) VALUES (LAST_INSERT_ID(), 'AM4', 8, 16, 0, '3.0GHz', 105, 0);
INSERT INTO cpu_memory_clocks (cpu_id, memory_spec, max_clock_2dimm, max_clock_4dimm) VALUES (LAST_INSERT_ID(), 'DDR4', 3200, 2667);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@cpu, 'AMD 라이젠7 5700X3D (병행수입)', 'AMD', 267000, 26500, NULL);
INSERT INTO cpus (module_id, socket, cores, threads, has_graphics, clock_speed, tdp_watt, overclockable) VALUES (LAST_INSERT_ID(), 'AM4', 8, 16, 0, '3.0GHz', 105, 0);
INSERT INTO cpu_memory_clocks (cpu_id, memory_spec, max_clock_2dimm, max_clock_4dimm) VALUES (LAST_INSERT_ID(), 'DDR4', 3200, 2667);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@cpu, 'AMD 라이젠7 5800X (멀티팩)', 'AMD', 224000, 28000, NULL);
INSERT INTO cpus (module_id, socket, cores, threads, has_graphics, clock_speed, tdp_watt, overclockable) VALUES (LAST_INSERT_ID(), 'AM4', 8, 16, 0, '3.8GHz', 105, 1);
INSERT INTO cpu_memory_clocks (cpu_id, memory_spec, max_clock_2dimm, max_clock_4dimm) VALUES (LAST_INSERT_ID(), 'DDR4', 3200, 2667);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@cpu, 'AMD 라이젠7 5800X3D (벌크)', 'AMD', 378000, 28000, NULL);
INSERT INTO cpus (module_id, socket, cores, threads, has_graphics, clock_speed, tdp_watt, overclockable) VALUES (LAST_INSERT_ID(), 'AM4', 8, 16, 0, '3.4GHz', 105, 0);
INSERT INTO cpu_memory_clocks (cpu_id, memory_spec, max_clock_2dimm, max_clock_4dimm) VALUES (LAST_INSERT_ID(), 'DDR4', 3200, 2667);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@cpu, 'AMD 라이젠7 5800X3D (멀티팩)', 'AMD', 375000, 28000, NULL);
INSERT INTO cpus (module_id, socket, cores, threads, has_graphics, clock_speed, tdp_watt, overclockable) VALUES (LAST_INSERT_ID(), 'AM4', 8, 16, 0, '3.4GHz', 105, 0);
INSERT INTO cpu_memory_clocks (cpu_id, memory_spec, max_clock_2dimm, max_clock_4dimm) VALUES (LAST_INSERT_ID(), 'DDR4', 3200, 2667);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@cpu, 'AMD 라이젠7 5800XT (벌크)', 'AMD', 242000, 28500, NULL);
INSERT INTO cpus (module_id, socket, cores, threads, has_graphics, clock_speed, tdp_watt, overclockable) VALUES (LAST_INSERT_ID(), 'AM4', 8, 16, 0, '3.8GHz', 105, 1);
INSERT INTO cpu_memory_clocks (cpu_id, memory_spec, max_clock_2dimm, max_clock_4dimm) VALUES (LAST_INSERT_ID(), 'DDR4', 3200, 2667);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@cpu, 'AMD 라이젠7 5800XT (멀티팩)', 'AMD', 242000, 28500, NULL);
INSERT INTO cpus (module_id, socket, cores, threads, has_graphics, clock_speed, tdp_watt, overclockable) VALUES (LAST_INSERT_ID(), 'AM4', 8, 16, 0, '3.8GHz', 105, 1);
INSERT INTO cpu_memory_clocks (cpu_id, memory_spec, max_clock_2dimm, max_clock_4dimm) VALUES (LAST_INSERT_ID(), 'DDR4', 3200, 2667);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@cpu, 'AMD 라이젠9 3900X (멀티팩)', 'AMD', 325000, 32800, NULL);
INSERT INTO cpus (module_id, socket, cores, threads, has_graphics, clock_speed, tdp_watt, overclockable) VALUES (LAST_INSERT_ID(), 'AM4', 12, 24, 0, '3.8GHz', 105, 1);
INSERT INTO cpu_memory_clocks (cpu_id, memory_spec, max_clock_2dimm, max_clock_4dimm) VALUES (LAST_INSERT_ID(), 'DDR4', 3200, 2667);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@cpu, 'AMD 라이젠9 3950X (벌크)', 'AMD', 469000, 39000, NULL);
INSERT INTO cpus (module_id, socket, cores, threads, has_graphics, clock_speed, tdp_watt, overclockable) VALUES (LAST_INSERT_ID(), 'AM4', 16, 32, 0, '3.5GHz', 105, 1);
INSERT INTO cpu_memory_clocks (cpu_id, memory_spec, max_clock_2dimm, max_clock_4dimm) VALUES (LAST_INSERT_ID(), 'DDR4', 3200, 2667);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@cpu, 'AMD 라이젠9 3950X (멀티팩)', 'AMD', 472000, 39000, NULL);
INSERT INTO cpus (module_id, socket, cores, threads, has_graphics, clock_speed, tdp_watt, overclockable) VALUES (LAST_INSERT_ID(), 'AM4', 16, 32, 0, '3.5GHz', 105, 1);
INSERT INTO cpu_memory_clocks (cpu_id, memory_spec, max_clock_2dimm, max_clock_4dimm) VALUES (LAST_INSERT_ID(), 'DDR4', 3200, 2667);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@cpu, 'AMD 라이젠9 5900X (벌크)', 'AMD', 352000, 39200, NULL);
INSERT INTO cpus (module_id, socket, cores, threads, has_graphics, clock_speed, tdp_watt, overclockable) VALUES (LAST_INSERT_ID(), 'AM4', 12, 24, 0, '3.7GHz', 105, 1);
INSERT INTO cpu_memory_clocks (cpu_id, memory_spec, max_clock_2dimm, max_clock_4dimm) VALUES (LAST_INSERT_ID(), 'DDR4', 3200, 2667);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@cpu, 'AMD 라이젠9 5900X (멀티팩)', 'AMD', 362000, 39200, NULL);
INSERT INTO cpus (module_id, socket, cores, threads, has_graphics, clock_speed, tdp_watt, overclockable) VALUES (LAST_INSERT_ID(), 'AM4', 12, 24, 0, '3.7GHz', 105, 1);
INSERT INTO cpu_memory_clocks (cpu_id, memory_spec, max_clock_2dimm, max_clock_4dimm) VALUES (LAST_INSERT_ID(), 'DDR4', 3200, 2667);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@cpu, 'AMD 라이젠9 5900XT (벌크)', 'AMD', 403000, 45000, NULL);
INSERT INTO cpus (module_id, socket, cores, threads, has_graphics, clock_speed, tdp_watt, overclockable) VALUES (LAST_INSERT_ID(), 'AM4', 16, 32, 0, '3.3GHz', 105, 1);
INSERT INTO cpu_memory_clocks (cpu_id, memory_spec, max_clock_2dimm, max_clock_4dimm) VALUES (LAST_INSERT_ID(), 'DDR4', 3200, 2667);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@cpu, 'AMD 라이젠9 5900XT (멀티팩)', 'AMD', 416000, 45000, NULL);
INSERT INTO cpus (module_id, socket, cores, threads, has_graphics, clock_speed, tdp_watt, overclockable) VALUES (LAST_INSERT_ID(), 'AM4', 16, 32, 0, '3.3GHz', 105, 1);
INSERT INTO cpu_memory_clocks (cpu_id, memory_spec, max_clock_2dimm, max_clock_4dimm) VALUES (LAST_INSERT_ID(), 'DDR4', 3200, 2667);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@cpu, 'AMD 라이젠9 5900XT (병행수입)', 'AMD', 395000, 45000, NULL);
INSERT INTO cpus (module_id, socket, cores, threads, has_graphics, clock_speed, tdp_watt, overclockable) VALUES (LAST_INSERT_ID(), 'AM4', 16, 32, 0, '3.3GHz', 105, 1);
INSERT INTO cpu_memory_clocks (cpu_id, memory_spec, max_clock_2dimm, max_clock_4dimm) VALUES (LAST_INSERT_ID(), 'DDR4', 3200, 2667);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@cpu, 'AMD 라이젠9 5950X (병행수입)', 'AMD', 495000, 45900, NULL);
INSERT INTO cpus (module_id, socket, cores, threads, has_graphics, clock_speed, tdp_watt, overclockable) VALUES (LAST_INSERT_ID(), 'AM4', 16, 32, 0, '3.4GHz', 105, 1);
INSERT INTO cpu_memory_clocks (cpu_id, memory_spec, max_clock_2dimm, max_clock_4dimm) VALUES (LAST_INSERT_ID(), 'DDR4', 3200, 2667);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@cpu, 'AMD 라이젠5 7400F (멀티팩)', 'AMD', 181000, 26000, NULL);
INSERT INTO cpus (module_id, socket, cores, threads, has_graphics, clock_speed, tdp_watt, overclockable) VALUES (LAST_INSERT_ID(), 'AM5', 6, 12, 0, '3.7GHz', 65, 1);
INSERT INTO cpu_memory_clocks (cpu_id, memory_spec, max_clock_2dimm, max_clock_4dimm) VALUES (LAST_INSERT_ID(), 'DDR5', 5200, 3600);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@cpu, 'AMD 라이젠5 7400F (병행수입)', 'AMD', 175000, 26000, NULL);
INSERT INTO cpus (module_id, socket, cores, threads, has_graphics, clock_speed, tdp_watt, overclockable) VALUES (LAST_INSERT_ID(), 'AM5', 6, 12, 0, '3.7GHz', 65, 1);
INSERT INTO cpu_memory_clocks (cpu_id, memory_spec, max_clock_2dimm, max_clock_4dimm) VALUES (LAST_INSERT_ID(), 'DDR5', 5200, 3600);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@cpu, 'AMD 라이젠5 7500F (벌크)', 'AMD', 197000, 26544, NULL);
INSERT INTO cpus (module_id, socket, cores, threads, has_graphics, clock_speed, tdp_watt, overclockable) VALUES (LAST_INSERT_ID(), 'AM5', 6, 12, 0, '3.7GHz', 65, 1);
INSERT INTO cpu_memory_clocks (cpu_id, memory_spec, max_clock_2dimm, max_clock_4dimm) VALUES (LAST_INSERT_ID(), 'DDR5', 5200, 3600);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@cpu, 'AMD 라이젠5 7500F (병행수입)', 'AMD', 193000, 26544, NULL);
INSERT INTO cpus (module_id, socket, cores, threads, has_graphics, clock_speed, tdp_watt, overclockable) VALUES (LAST_INSERT_ID(), 'AM5', 6, 12, 0, '3.7GHz', 65, 1);
INSERT INTO cpu_memory_clocks (cpu_id, memory_spec, max_clock_2dimm, max_clock_4dimm) VALUES (LAST_INSERT_ID(), 'DDR5', 5200, 3600);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@cpu, 'AMD 라이젠5 7600 (벌크)', 'AMD', 228000, 27000, NULL);
INSERT INTO cpus (module_id, socket, cores, threads, has_graphics, clock_speed, tdp_watt, overclockable) VALUES (LAST_INSERT_ID(), 'AM5', 6, 12, 1, '3.8GHz', 65, 1);
INSERT INTO cpu_memory_clocks (cpu_id, memory_spec, max_clock_2dimm, max_clock_4dimm) VALUES (LAST_INSERT_ID(), 'DDR5', 5200, 3600);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@cpu, 'AMD 라이젠5 7600 (병행수입)', 'AMD', 219000, 27000, NULL);
INSERT INTO cpus (module_id, socket, cores, threads, has_graphics, clock_speed, tdp_watt, overclockable) VALUES (LAST_INSERT_ID(), 'AM5', 6, 12, 1, '3.8GHz', 65, 1);
INSERT INTO cpu_memory_clocks (cpu_id, memory_spec, max_clock_2dimm, max_clock_4dimm) VALUES (LAST_INSERT_ID(), 'DDR5', 5200, 3600);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@cpu, 'AMD 라이젠5 7600X (벌크)', 'AMD', 262000, 28800, NULL);
INSERT INTO cpus (module_id, socket, cores, threads, has_graphics, clock_speed, tdp_watt, overclockable) VALUES (LAST_INSERT_ID(), 'AM5', 6, 12, 1, '4.7GHz', 105, 1);
INSERT INTO cpu_memory_clocks (cpu_id, memory_spec, max_clock_2dimm, max_clock_4dimm) VALUES (LAST_INSERT_ID(), 'DDR5', 5200, 3600);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@cpu, 'AMD 라이젠5 7600X (병행수입)', 'AMD', 259000, 28800, NULL);
INSERT INTO cpus (module_id, socket, cores, threads, has_graphics, clock_speed, tdp_watt, overclockable) VALUES (LAST_INSERT_ID(), 'AM5', 6, 12, 1, '4.7GHz', 105, 1);
INSERT INTO cpu_memory_clocks (cpu_id, memory_spec, max_clock_2dimm, max_clock_4dimm) VALUES (LAST_INSERT_ID(), 'DDR5', 5200, 3600);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@cpu, 'AMD 라이젠5 7600X3D (벌크)', 'AMD', 362000, 27500, NULL);
INSERT INTO cpus (module_id, socket, cores, threads, has_graphics, clock_speed, tdp_watt, overclockable) VALUES (LAST_INSERT_ID(), 'AM5', 6, 12, 1, '4.1GHz', 65, 0);
INSERT INTO cpu_memory_clocks (cpu_id, memory_spec, max_clock_2dimm, max_clock_4dimm) VALUES (LAST_INSERT_ID(), 'DDR5', 5200, 3600);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@cpu, 'AMD 라이젠5 7600X3D (멀티팩)', 'AMD', 386000, 27500, NULL);
INSERT INTO cpus (module_id, socket, cores, threads, has_graphics, clock_speed, tdp_watt, overclockable) VALUES (LAST_INSERT_ID(), 'AM5', 6, 12, 1, '4.1GHz', 65, 0);
INSERT INTO cpu_memory_clocks (cpu_id, memory_spec, max_clock_2dimm, max_clock_4dimm) VALUES (LAST_INSERT_ID(), 'DDR5', 5200, 3600);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@cpu, 'AMD 라이젠7 7700 (멀티팩)', 'AMD', 372000, 34400, NULL);
INSERT INTO cpus (module_id, socket, cores, threads, has_graphics, clock_speed, tdp_watt, overclockable) VALUES (LAST_INSERT_ID(), 'AM5', 8, 16, 1, '3.8GHz', 65, 1);
INSERT INTO cpu_memory_clocks (cpu_id, memory_spec, max_clock_2dimm, max_clock_4dimm) VALUES (LAST_INSERT_ID(), 'DDR5', 5200, 3600);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@cpu, 'AMD 라이젠7 7700X (멀티팩)', 'AMD', 386000, 36000, NULL);
INSERT INTO cpus (module_id, socket, cores, threads, has_graphics, clock_speed, tdp_watt, overclockable) VALUES (LAST_INSERT_ID(), 'AM5', 8, 16, 1, '4.5GHz', 105, 1);
INSERT INTO cpu_memory_clocks (cpu_id, memory_spec, max_clock_2dimm, max_clock_4dimm) VALUES (LAST_INSERT_ID(), 'DDR5', 5200, 3600);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@cpu, 'AMD 라이젠9 7900 (벌크)', 'AMD', 515000, 48500, NULL);
INSERT INTO cpus (module_id, socket, cores, threads, has_graphics, clock_speed, tdp_watt, overclockable) VALUES (LAST_INSERT_ID(), 'AM5', 12, 24, 1, '3.7GHz', 65, 1);
INSERT INTO cpu_memory_clocks (cpu_id, memory_spec, max_clock_2dimm, max_clock_4dimm) VALUES (LAST_INSERT_ID(), 'DDR5', 5200, 3600);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@cpu, 'AMD 라이젠9 7900 (병행수입)', 'AMD', 515000, 48500, NULL);
INSERT INTO cpus (module_id, socket, cores, threads, has_graphics, clock_speed, tdp_watt, overclockable) VALUES (LAST_INSERT_ID(), 'AM5', 12, 24, 1, '3.7GHz', 65, 1);
INSERT INTO cpu_memory_clocks (cpu_id, memory_spec, max_clock_2dimm, max_clock_4dimm) VALUES (LAST_INSERT_ID(), 'DDR5', 5200, 3600);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@cpu, 'AMD 라이젠9 7900X (벌크)', 'AMD', 557000, 51500, NULL);
INSERT INTO cpus (module_id, socket, cores, threads, has_graphics, clock_speed, tdp_watt, overclockable) VALUES (LAST_INSERT_ID(), 'AM5', 12, 24, 1, '4.7GHz', 170, 1);
INSERT INTO cpu_memory_clocks (cpu_id, memory_spec, max_clock_2dimm, max_clock_4dimm) VALUES (LAST_INSERT_ID(), 'DDR5', 5200, 3600);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@cpu, 'AMD 라이젠9 7900X (병행수입)', 'AMD', 540000, 51500, NULL);
INSERT INTO cpus (module_id, socket, cores, threads, has_graphics, clock_speed, tdp_watt, overclockable) VALUES (LAST_INSERT_ID(), 'AM5', 12, 24, 1, '4.7GHz', 170, 1);
INSERT INTO cpu_memory_clocks (cpu_id, memory_spec, max_clock_2dimm, max_clock_4dimm) VALUES (LAST_INSERT_ID(), 'DDR5', 5200, 3600);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@cpu, 'AMD 라이젠9 7900X3D (멀티팩)', 'AMD', 645000, 50500, NULL);
INSERT INTO cpus (module_id, socket, cores, threads, has_graphics, clock_speed, tdp_watt, overclockable) VALUES (LAST_INSERT_ID(), 'AM5', 12, 24, 1, '4.4GHz', 120, 0);
INSERT INTO cpu_memory_clocks (cpu_id, memory_spec, max_clock_2dimm, max_clock_4dimm) VALUES (LAST_INSERT_ID(), 'DDR5', 5200, 3600);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@cpu, 'AMD 라이젠9 7900X3D (병행수입)', 'AMD', 594000, 50500, NULL);
INSERT INTO cpus (module_id, socket, cores, threads, has_graphics, clock_speed, tdp_watt, overclockable) VALUES (LAST_INSERT_ID(), 'AM5', 12, 24, 1, '4.4GHz', 120, 0);
INSERT INTO cpu_memory_clocks (cpu_id, memory_spec, max_clock_2dimm, max_clock_4dimm) VALUES (LAST_INSERT_ID(), 'DDR5', 5200, 3600);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@cpu, 'AMD 라이젠9 7950X (병행수입)', 'AMD', 730000, 62500, NULL);
INSERT INTO cpus (module_id, socket, cores, threads, has_graphics, clock_speed, tdp_watt, overclockable) VALUES (LAST_INSERT_ID(), 'AM5', 16, 32, 1, '4.5GHz', 170, 1);
INSERT INTO cpu_memory_clocks (cpu_id, memory_spec, max_clock_2dimm, max_clock_4dimm) VALUES (LAST_INSERT_ID(), 'DDR5', 5200, 3600);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@cpu, 'AMD 라이젠9 7950X3D (벌크)', 'AMD', 846000, 62500, NULL);
INSERT INTO cpus (module_id, socket, cores, threads, has_graphics, clock_speed, tdp_watt, overclockable) VALUES (LAST_INSERT_ID(), 'AM5', 16, 32, 1, '4.2GHz', 120, 0);
INSERT INTO cpu_memory_clocks (cpu_id, memory_spec, max_clock_2dimm, max_clock_4dimm) VALUES (LAST_INSERT_ID(), 'DDR5', 5200, 3600);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@cpu, 'AMD 라이젠9 7950X3D (멀티팩)', 'AMD', 840000, 62500, NULL);
INSERT INTO cpus (module_id, socket, cores, threads, has_graphics, clock_speed, tdp_watt, overclockable) VALUES (LAST_INSERT_ID(), 'AM5', 16, 32, 1, '4.2GHz', 120, 0);
INSERT INTO cpu_memory_clocks (cpu_id, memory_spec, max_clock_2dimm, max_clock_4dimm) VALUES (LAST_INSERT_ID(), 'DDR5', 5200, 3600);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@cpu, 'AMD 라이젠5 8400F (벌크)', 'AMD', 162000, 21500, NULL);
INSERT INTO cpus (module_id, socket, cores, threads, has_graphics, clock_speed, tdp_watt, overclockable) VALUES (LAST_INSERT_ID(), 'AM5', 6, 12, 0, '4.2GHz', 65, 1);
INSERT INTO cpu_memory_clocks (cpu_id, memory_spec, max_clock_2dimm, max_clock_4dimm) VALUES (LAST_INSERT_ID(), 'DDR5', 5200, 3600);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@cpu, 'AMD 라이젠5 8500G (벌크)', 'AMD', 214000, 20500, NULL);
INSERT INTO cpus (module_id, socket, cores, threads, has_graphics, clock_speed, tdp_watt, overclockable) VALUES (LAST_INSERT_ID(), 'AM5', 6, 12, 1, '3.5GHz', 65, 1);
INSERT INTO cpu_memory_clocks (cpu_id, memory_spec, max_clock_2dimm, max_clock_4dimm) VALUES (LAST_INSERT_ID(), 'DDR5', 5200, 3600);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@cpu, 'AMD 라이젠5 8500G (병행수입)', 'AMD', 209000, 20500, NULL);
INSERT INTO cpus (module_id, socket, cores, threads, has_graphics, clock_speed, tdp_watt, overclockable) VALUES (LAST_INSERT_ID(), 'AM5', 6, 12, 1, '3.5GHz', 65, 1);
INSERT INTO cpu_memory_clocks (cpu_id, memory_spec, max_clock_2dimm, max_clock_4dimm) VALUES (LAST_INSERT_ID(), 'DDR5', 5200, 3600);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@cpu, 'AMD 라이젠5 8600G (벌크)', 'AMD', 267000, 23800, NULL);
INSERT INTO cpus (module_id, socket, cores, threads, has_graphics, clock_speed, tdp_watt, overclockable) VALUES (LAST_INSERT_ID(), 'AM5', 6, 12, 1, '4.3GHz', 65, 1);
INSERT INTO cpu_memory_clocks (cpu_id, memory_spec, max_clock_2dimm, max_clock_4dimm) VALUES (LAST_INSERT_ID(), 'DDR5', 5200, 3600);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@cpu, 'AMD 라이젠7 8700F (멀티팩)', 'AMD', 269000, 28500, NULL);
INSERT INTO cpus (module_id, socket, cores, threads, has_graphics, clock_speed, tdp_watt, overclockable) VALUES (LAST_INSERT_ID(), 'AM5', 8, 16, 0, '4.1GHz', 65, 1);
INSERT INTO cpu_memory_clocks (cpu_id, memory_spec, max_clock_2dimm, max_clock_4dimm) VALUES (LAST_INSERT_ID(), 'DDR5', 5200, 3600);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@cpu, 'AMD 라이젠7 8700G (벌크)', 'AMD', 371000, 30500, NULL);
INSERT INTO cpus (module_id, socket, cores, threads, has_graphics, clock_speed, tdp_watt, overclockable) VALUES (LAST_INSERT_ID(), 'AM5', 8, 16, 1, '4.2GHz', 65, 1);
INSERT INTO cpu_memory_clocks (cpu_id, memory_spec, max_clock_2dimm, max_clock_4dimm) VALUES (LAST_INSERT_ID(), 'DDR5', 5200, 3600);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@cpu, 'AMD 라이젠7 8700G (멀티팩)', 'AMD', 392000, 30500, NULL);
INSERT INTO cpus (module_id, socket, cores, threads, has_graphics, clock_speed, tdp_watt, overclockable) VALUES (LAST_INSERT_ID(), 'AM5', 8, 16, 1, '4.2GHz', 65, 1);
INSERT INTO cpu_memory_clocks (cpu_id, memory_spec, max_clock_2dimm, max_clock_4dimm) VALUES (LAST_INSERT_ID(), 'DDR5', 5200, 3600);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@cpu, 'AMD 라이젠5 9600 (병행수입)', 'AMD', 290000, 29300, NULL);
INSERT INTO cpus (module_id, socket, cores, threads, has_graphics, clock_speed, tdp_watt, overclockable) VALUES (LAST_INSERT_ID(), 'AM5', 6, 12, 1, '3.8GHz', 65, 1);
INSERT INTO cpu_memory_clocks (cpu_id, memory_spec, max_clock_2dimm, max_clock_4dimm) VALUES (LAST_INSERT_ID(), 'DDR5', 5600, 3600);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@cpu, 'AMD 라이젠5 9600X (벌크)', 'AMD', 327000, 30200, NULL);
INSERT INTO cpus (module_id, socket, cores, threads, has_graphics, clock_speed, tdp_watt, overclockable) VALUES (LAST_INSERT_ID(), 'AM5', 6, 12, 1, '3.9GHz', 65, 1);
INSERT INTO cpu_memory_clocks (cpu_id, memory_spec, max_clock_2dimm, max_clock_4dimm) VALUES (LAST_INSERT_ID(), 'DDR5', 5600, 3600);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@cpu, 'AMD 라이젠5 9600X (멀티팩)', 'AMD', 332000, 30200, NULL);
INSERT INTO cpus (module_id, socket, cores, threads, has_graphics, clock_speed, tdp_watt, overclockable) VALUES (LAST_INSERT_ID(), 'AM5', 6, 12, 1, '3.9GHz', 65, 1);
INSERT INTO cpu_memory_clocks (cpu_id, memory_spec, max_clock_2dimm, max_clock_4dimm) VALUES (LAST_INSERT_ID(), 'DDR5', 5600, 3600);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@cpu, 'AMD 라이젠5 9600X (병행수입)', 'AMD', 311000, 30200, NULL);
INSERT INTO cpus (module_id, socket, cores, threads, has_graphics, clock_speed, tdp_watt, overclockable) VALUES (LAST_INSERT_ID(), 'AM5', 6, 12, 1, '3.9GHz', 65, 1);
INSERT INTO cpu_memory_clocks (cpu_id, memory_spec, max_clock_2dimm, max_clock_4dimm) VALUES (LAST_INSERT_ID(), 'DDR5', 5600, 3600);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@cpu, 'AMD 라이젠7 9700X (멀티팩)', 'AMD', 454000, 37000, NULL);
INSERT INTO cpus (module_id, socket, cores, threads, has_graphics, clock_speed, tdp_watt, overclockable) VALUES (LAST_INSERT_ID(), 'AM5', 8, 16, 1, '3.8GHz', 65, 1);
INSERT INTO cpu_memory_clocks (cpu_id, memory_spec, max_clock_2dimm, max_clock_4dimm) VALUES (LAST_INSERT_ID(), 'DDR5', 5600, 3600);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@cpu, 'AMD 라이젠7 9800X3D (멀티팩)', 'AMD', 666000, 40200, NULL);
INSERT INTO cpus (module_id, socket, cores, threads, has_graphics, clock_speed, tdp_watt, overclockable) VALUES (LAST_INSERT_ID(), 'AM5', 8, 16, 1, '4.7GHz', 120, 1);
INSERT INTO cpu_memory_clocks (cpu_id, memory_spec, max_clock_2dimm, max_clock_4dimm) VALUES (LAST_INSERT_ID(), 'DDR5', 5600, 3600);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@cpu, 'AMD 라이젠9 9900X (벌크)', 'AMD', 579000, 54500, NULL);
INSERT INTO cpus (module_id, socket, cores, threads, has_graphics, clock_speed, tdp_watt, overclockable) VALUES (LAST_INSERT_ID(), 'AM5', 12, 24, 1, '4.4GHz', 120, 1);
INSERT INTO cpu_memory_clocks (cpu_id, memory_spec, max_clock_2dimm, max_clock_4dimm) VALUES (LAST_INSERT_ID(), 'DDR5', 5600, 3600);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@cpu, 'AMD 라이젠9 9900X (병행수입)', 'AMD', 557000, 54500, NULL);
INSERT INTO cpus (module_id, socket, cores, threads, has_graphics, clock_speed, tdp_watt, overclockable) VALUES (LAST_INSERT_ID(), 'AM5', 12, 24, 1, '4.4GHz', 120, 1);
INSERT INTO cpu_memory_clocks (cpu_id, memory_spec, max_clock_2dimm, max_clock_4dimm) VALUES (LAST_INSERT_ID(), 'DDR5', 5600, 3600);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@cpu, 'AMD 라이젠9 9900X3D (벌크)', 'AMD', 738000, 54000, NULL);
INSERT INTO cpus (module_id, socket, cores, threads, has_graphics, clock_speed, tdp_watt, overclockable) VALUES (LAST_INSERT_ID(), 'AM5', 12, 24, 1, '4.4GHz', 120, 1);
INSERT INTO cpu_memory_clocks (cpu_id, memory_spec, max_clock_2dimm, max_clock_4dimm) VALUES (LAST_INSERT_ID(), 'DDR5', 5600, 3600);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@cpu, 'AMD 라이젠9 9950X (벌크)', 'AMD', 823000, 66500, NULL);
INSERT INTO cpus (module_id, socket, cores, threads, has_graphics, clock_speed, tdp_watt, overclockable) VALUES (LAST_INSERT_ID(), 'AM5', 16, 32, 1, '4.3GHz', 170, 1);
INSERT INTO cpu_memory_clocks (cpu_id, memory_spec, max_clock_2dimm, max_clock_4dimm) VALUES (LAST_INSERT_ID(), 'DDR5', 5600, 3600);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@cpu, 'AMD 라이젠9 9950X (멀티팩)', 'AMD', 862000, 66500, NULL);
INSERT INTO cpus (module_id, socket, cores, threads, has_graphics, clock_speed, tdp_watt, overclockable) VALUES (LAST_INSERT_ID(), 'AM5', 16, 32, 1, '4.3GHz', 170, 1);
INSERT INTO cpu_memory_clocks (cpu_id, memory_spec, max_clock_2dimm, max_clock_4dimm) VALUES (LAST_INSERT_ID(), 'DDR5', 5600, 3600);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@cpu, 'AMD 라이젠9 9950X3D (벌크)', 'AMD', 968000, 69500, NULL);
INSERT INTO cpus (module_id, socket, cores, threads, has_graphics, clock_speed, tdp_watt, overclockable) VALUES (LAST_INSERT_ID(), 'AM5', 16, 32, 1, '4.3GHz', 170, 1);
INSERT INTO cpu_memory_clocks (cpu_id, memory_spec, max_clock_2dimm, max_clock_4dimm) VALUES (LAST_INSERT_ID(), 'DDR5', 5600, 3600);


-- MAINBOARD (max_memory_gb 단위: GB) — 판매 변형
INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@mainboard, 'MSI MAG B760M 박격포 II 화이트', 'MSI', 229000, NULL, NULL);
INSERT INTO main_boards (module_id, socket, form_factor, memory_spec, memory_slots, max_memory_gb, has_video_output, chipset) VALUES (LAST_INSERT_ID(), 'LGA1700', 'M-ATX', 'DDR5', 4, 192, 1, 'B760');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@mainboard, 'GIGABYTE Z790 AORUS ELITE AX (병행수입)', 'GIGABYTE', 373000, NULL, NULL);
INSERT INTO main_boards (module_id, socket, form_factor, memory_spec, memory_slots, max_memory_gb, has_video_output, chipset) VALUES (LAST_INSERT_ID(), 'LGA1700', 'ATX', 'DDR5', 4, 192, 1, 'Z790');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@mainboard, 'ASRock B650M Pro RS WiFi', 'ASRock', 204000, NULL, NULL);
INSERT INTO main_boards (module_id, socket, form_factor, memory_spec, memory_slots, max_memory_gb, has_video_output, chipset) VALUES (LAST_INSERT_ID(), 'AM5', 'M-ATX', 'DDR5', 4, 192, 1, 'B650');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@mainboard, 'ASRock B650M Pro RS 화이트', 'ASRock', 186000, NULL, NULL);
INSERT INTO main_boards (module_id, socket, form_factor, memory_spec, memory_slots, max_memory_gb, has_video_output, chipset) VALUES (LAST_INSERT_ID(), 'AM5', 'M-ATX', 'DDR5', 4, 192, 1, 'B650');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@mainboard, 'ASRock B650M Pro RS (병행수입)', 'ASRock', 168000, NULL, NULL);
INSERT INTO main_boards (module_id, socket, form_factor, memory_spec, memory_slots, max_memory_gb, has_video_output, chipset) VALUES (LAST_INSERT_ID(), 'AM5', 'M-ATX', 'DDR5', 4, 192, 1, 'B650');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@mainboard, 'MSI MAG B650 토마호크 WIFI 화이트', 'MSI', 299000, NULL, NULL);
INSERT INTO main_boards (module_id, socket, form_factor, memory_spec, memory_slots, max_memory_gb, has_video_output, chipset) VALUES (LAST_INSERT_ID(), 'AM5', 'ATX', 'DDR5', 4, 192, 1, 'B650');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@mainboard, 'GIGABYTE A620I AX 화이트', 'GIGABYTE', 205000, NULL, NULL);
INSERT INTO main_boards (module_id, socket, form_factor, memory_spec, memory_slots, max_memory_gb, has_video_output, chipset) VALUES (LAST_INSERT_ID(), 'AM5', 'Mini-ITX', 'DDR5', 2, 96, 1, 'A620');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@mainboard, 'ASUS TUF Gaming B550M-PLUS WIFI', 'ASUS', 174000, NULL, NULL);
INSERT INTO main_boards (module_id, socket, form_factor, memory_spec, memory_slots, max_memory_gb, has_video_output, chipset) VALUES (LAST_INSERT_ID(), 'AM4', 'M-ATX', 'DDR4', 4, 128, 1, 'B550');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@mainboard, 'ASUS TUF Gaming B550M-PLUS 화이트', 'ASUS', 146000, NULL, NULL);
INSERT INTO main_boards (module_id, socket, form_factor, memory_spec, memory_slots, max_memory_gb, has_video_output, chipset) VALUES (LAST_INSERT_ID(), 'AM4', 'M-ATX', 'DDR4', 4, 128, 1, 'B550');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@mainboard, 'ASUS TUF Gaming B550M-PLUS (병행수입)', 'ASUS', 132000, NULL, NULL);
INSERT INTO main_boards (module_id, socket, form_factor, memory_spec, memory_slots, max_memory_gb, has_video_output, chipset) VALUES (LAST_INSERT_ID(), 'AM4', 'M-ATX', 'DDR4', 4, 128, 1, 'B550');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@mainboard, 'ASUS ROG MAXIMUS Z790 HERO WIFI', 'ASUS', 939000, NULL, NULL);
INSERT INTO main_boards (module_id, socket, form_factor, memory_spec, memory_slots, max_memory_gb, has_video_output, chipset) VALUES (LAST_INSERT_ID(), 'LGA1700', 'ATX', 'DDR5', 4, 192, 1, 'Z790');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@mainboard, 'ASUS ROG MAXIMUS Z790 HERO 화이트', 'ASUS', 937000, NULL, NULL);
INSERT INTO main_boards (module_id, socket, form_factor, memory_spec, memory_slots, max_memory_gb, has_video_output, chipset) VALUES (LAST_INSERT_ID(), 'LGA1700', 'ATX', 'DDR5', 4, 192, 1, 'Z790');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@mainboard, 'ASUS ROG MAXIMUS Z790 HERO (병행수입)', 'ASUS', 863000, NULL, NULL);
INSERT INTO main_boards (module_id, socket, form_factor, memory_spec, memory_slots, max_memory_gb, has_video_output, chipset) VALUES (LAST_INSERT_ID(), 'LGA1700', 'ATX', 'DDR5', 4, 192, 1, 'Z790');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@mainboard, 'ASUS ROG STRIX Z790-E GAMING WIFI II 화이트', 'ASUS', 695000, NULL, NULL);
INSERT INTO main_boards (module_id, socket, form_factor, memory_spec, memory_slots, max_memory_gb, has_video_output, chipset) VALUES (LAST_INSERT_ID(), 'LGA1700', 'ATX', 'DDR5', 4, 192, 1, 'Z790');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@mainboard, 'ASUS ROG STRIX Z790-F GAMING WIFI II (병행수입)', 'ASUS', 536000, NULL, NULL);
INSERT INTO main_boards (module_id, socket, form_factor, memory_spec, memory_slots, max_memory_gb, has_video_output, chipset) VALUES (LAST_INSERT_ID(), 'LGA1700', 'ATX', 'DDR5', 4, 192, 1, 'Z790');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@mainboard, 'ASUS ROG STRIX Z790-A GAMING WIFI II 화이트', 'ASUS', 548000, NULL, NULL);
INSERT INTO main_boards (module_id, socket, form_factor, memory_spec, memory_slots, max_memory_gb, has_video_output, chipset) VALUES (LAST_INSERT_ID(), 'LGA1700', 'ATX', 'DDR5', 4, 192, 1, 'Z790');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@mainboard, 'ASUS ROG STRIX Z790-I GAMING WIFI 화이트', 'ASUS', 621000, NULL, NULL);
INSERT INTO main_boards (module_id, socket, form_factor, memory_spec, memory_slots, max_memory_gb, has_video_output, chipset) VALUES (LAST_INSERT_ID(), 'LGA1700', 'Mini-ITX', 'DDR5', 2, 96, 1, 'Z790');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@mainboard, 'ASUS ROG STRIX Z790-I GAMING WIFI (병행수입)', 'ASUS', 551000, NULL, NULL);
INSERT INTO main_boards (module_id, socket, form_factor, memory_spec, memory_slots, max_memory_gb, has_video_output, chipset) VALUES (LAST_INSERT_ID(), 'LGA1700', 'Mini-ITX', 'DDR5', 2, 96, 1, 'Z790');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@mainboard, 'ASUS TUF GAMING Z790-PLUS WIFI (병행수입)', 'ASUS', 372000, NULL, NULL);
INSERT INTO main_boards (module_id, socket, form_factor, memory_spec, memory_slots, max_memory_gb, has_video_output, chipset) VALUES (LAST_INSERT_ID(), 'LGA1700', 'ATX', 'DDR5', 4, 192, 1, 'Z790');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@mainboard, 'ASUS PRIME Z790-P WIFI 화이트', 'ASUS', 348000, NULL, NULL);
INSERT INTO main_boards (module_id, socket, form_factor, memory_spec, memory_slots, max_memory_gb, has_video_output, chipset) VALUES (LAST_INSERT_ID(), 'LGA1700', 'ATX', 'DDR5', 4, 192, 1, 'Z790');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@mainboard, 'ASUS PRIME Z790-P WIFI (병행수입)', 'ASUS', 315000, NULL, NULL);
INSERT INTO main_boards (module_id, socket, form_factor, memory_spec, memory_slots, max_memory_gb, has_video_output, chipset) VALUES (LAST_INSERT_ID(), 'LGA1700', 'ATX', 'DDR5', 4, 192, 1, 'Z790');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@mainboard, 'ASUS PRIME Z790-P WIFI D4 화이트', 'ASUS', 309000, NULL, NULL);
INSERT INTO main_boards (module_id, socket, form_factor, memory_spec, memory_slots, max_memory_gb, has_video_output, chipset) VALUES (LAST_INSERT_ID(), 'LGA1700', 'ATX', 'DDR4', 4, 128, 1, 'Z790');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@mainboard, 'MSI MEG Z790 ACE MAX WIFI', 'MSI', 929000, NULL, NULL);
INSERT INTO main_boards (module_id, socket, form_factor, memory_spec, memory_slots, max_memory_gb, has_video_output, chipset) VALUES (LAST_INSERT_ID(), 'LGA1700', 'E-ATX', 'DDR5', 4, 192, 0, 'Z790');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@mainboard, 'MSI MEG Z790 ACE MAX (병행수입)', 'MSI', 852000, NULL, NULL);
INSERT INTO main_boards (module_id, socket, form_factor, memory_spec, memory_slots, max_memory_gb, has_video_output, chipset) VALUES (LAST_INSERT_ID(), 'LGA1700', 'E-ATX', 'DDR5', 4, 192, 0, 'Z790');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@mainboard, 'MSI MPG Z790 CARBON WIFI II 화이트', 'MSI', 610000, NULL, NULL);
INSERT INTO main_boards (module_id, socket, form_factor, memory_spec, memory_slots, max_memory_gb, has_video_output, chipset) VALUES (LAST_INSERT_ID(), 'LGA1700', 'ATX', 'DDR5', 4, 192, 1, 'Z790');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@mainboard, 'MSI MPG Z790 CARBON WIFI II (병행수입)', 'MSI', 563000, NULL, NULL);
INSERT INTO main_boards (module_id, socket, form_factor, memory_spec, memory_slots, max_memory_gb, has_video_output, chipset) VALUES (LAST_INSERT_ID(), 'LGA1700', 'ATX', 'DDR5', 4, 192, 1, 'Z790');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@mainboard, 'MSI MAG Z790 토마호크 MAX WIFI 화이트', 'MSI', 413000, NULL, NULL);
INSERT INTO main_boards (module_id, socket, form_factor, memory_spec, memory_slots, max_memory_gb, has_video_output, chipset) VALUES (LAST_INSERT_ID(), 'LGA1700', 'ATX', 'DDR5', 4, 192, 1, 'Z790');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@mainboard, 'MSI MAG Z790 토마호크 MAX WIFI (병행수입)', 'MSI', 377000, NULL, NULL);
INSERT INTO main_boards (module_id, socket, form_factor, memory_spec, memory_slots, max_memory_gb, has_video_output, chipset) VALUES (LAST_INSERT_ID(), 'LGA1700', 'ATX', 'DDR5', 4, 192, 1, 'Z790');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@mainboard, 'MSI PRO Z790-A MAX WIFI 화이트', 'MSI', 353000, NULL, NULL);
INSERT INTO main_boards (module_id, socket, form_factor, memory_spec, memory_slots, max_memory_gb, has_video_output, chipset) VALUES (LAST_INSERT_ID(), 'LGA1700', 'ATX', 'DDR5', 4, 192, 1, 'Z790');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@mainboard, 'MSI PRO Z790-P WIFI DDR4 화이트', 'MSI', 295000, NULL, NULL);
INSERT INTO main_boards (module_id, socket, form_factor, memory_spec, memory_slots, max_memory_gb, has_video_output, chipset) VALUES (LAST_INSERT_ID(), 'LGA1700', 'ATX', 'DDR4', 4, 128, 1, 'Z790');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@mainboard, 'GIGABYTE Z790 AORUS MASTER X (병행수입)', 'GIGABYTE', 751000, NULL, NULL);
INSERT INTO main_boards (module_id, socket, form_factor, memory_spec, memory_slots, max_memory_gb, has_video_output, chipset) VALUES (LAST_INSERT_ID(), 'LGA1700', 'E-ATX', 'DDR5', 4, 192, 0, 'Z790');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@mainboard, 'GIGABYTE Z790 AORUS ELITE X AX (병행수입)', 'GIGABYTE', 401000, NULL, NULL);
INSERT INTO main_boards (module_id, socket, form_factor, memory_spec, memory_slots, max_memory_gb, has_video_output, chipset) VALUES (LAST_INSERT_ID(), 'LGA1700', 'ATX', 'DDR5', 4, 192, 1, 'Z790');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@mainboard, 'GIGABYTE Z790 UD AX 화이트', 'GIGABYTE', 316000, NULL, NULL);
INSERT INTO main_boards (module_id, socket, form_factor, memory_spec, memory_slots, max_memory_gb, has_video_output, chipset) VALUES (LAST_INSERT_ID(), 'LGA1700', 'ATX', 'DDR5', 4, 192, 1, 'Z790');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@mainboard, 'ASRock Z790 Taichi Lite WiFi', 'ASRock', 589000, NULL, NULL);
INSERT INTO main_boards (module_id, socket, form_factor, memory_spec, memory_slots, max_memory_gb, has_video_output, chipset) VALUES (LAST_INSERT_ID(), 'LGA1700', 'E-ATX', 'DDR5', 4, 192, 0, 'Z790');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@mainboard, 'ASRock Z790 Taichi Lite (병행수입)', 'ASRock', 533000, NULL, NULL);
INSERT INTO main_boards (module_id, socket, form_factor, memory_spec, memory_slots, max_memory_gb, has_video_output, chipset) VALUES (LAST_INSERT_ID(), 'LGA1700', 'E-ATX', 'DDR5', 4, 192, 0, 'Z790');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@mainboard, 'ASRock Z790 Steel Legend WiFi 화이트', 'ASRock', 378000, NULL, NULL);
INSERT INTO main_boards (module_id, socket, form_factor, memory_spec, memory_slots, max_memory_gb, has_video_output, chipset) VALUES (LAST_INSERT_ID(), 'LGA1700', 'ATX', 'DDR5', 4, 192, 1, 'Z790');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@mainboard, 'ASRock Z790 Steel Legend WiFi (병행수입)', 'ASRock', 337000, NULL, NULL);
INSERT INTO main_boards (module_id, socket, form_factor, memory_spec, memory_slots, max_memory_gb, has_video_output, chipset) VALUES (LAST_INSERT_ID(), 'LGA1700', 'ATX', 'DDR5', 4, 192, 1, 'Z790');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@mainboard, 'ASRock Z790 Pro RS WiFi', 'ASRock', 329000, NULL, NULL);
INSERT INTO main_boards (module_id, socket, form_factor, memory_spec, memory_slots, max_memory_gb, has_video_output, chipset) VALUES (LAST_INSERT_ID(), 'LGA1700', 'ATX', 'DDR5', 4, 192, 1, 'Z790');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@mainboard, 'ASRock Z790 Pro RS 화이트', 'ASRock', 298000, NULL, NULL);
INSERT INTO main_boards (module_id, socket, form_factor, memory_spec, memory_slots, max_memory_gb, has_video_output, chipset) VALUES (LAST_INSERT_ID(), 'LGA1700', 'ATX', 'DDR5', 4, 192, 1, 'Z790');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@mainboard, 'ASRock Z790 Pro RS (병행수입)', 'ASRock', 273000, NULL, NULL);
INSERT INTO main_boards (module_id, socket, form_factor, memory_spec, memory_slots, max_memory_gb, has_video_output, chipset) VALUES (LAST_INSERT_ID(), 'LGA1700', 'ATX', 'DDR5', 4, 192, 1, 'Z790');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@mainboard, 'ASRock Z790M PG Lightning WiFi/D4', 'ASRock', 259000, NULL, NULL);
INSERT INTO main_boards (module_id, socket, form_factor, memory_spec, memory_slots, max_memory_gb, has_video_output, chipset) VALUES (LAST_INSERT_ID(), 'LGA1700', 'M-ATX', 'DDR4', 4, 128, 1, 'Z790');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@mainboard, 'ASRock Z790M PG Lightning/D4 화이트', 'ASRock', 239000, NULL, NULL);
INSERT INTO main_boards (module_id, socket, form_factor, memory_spec, memory_slots, max_memory_gb, has_video_output, chipset) VALUES (LAST_INSERT_ID(), 'LGA1700', 'M-ATX', 'DDR4', 4, 128, 1, 'Z790');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@mainboard, 'ASRock Z790M PG Lightning/D4 (병행수입)', 'ASRock', 214000, NULL, NULL);
INSERT INTO main_boards (module_id, socket, form_factor, memory_spec, memory_slots, max_memory_gb, has_video_output, chipset) VALUES (LAST_INSERT_ID(), 'LGA1700', 'M-ATX', 'DDR4', 4, 128, 1, 'Z790');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@mainboard, 'ASUS PRIME Z690-P D4 (병행수입)', 'ASUS', 229000, NULL, NULL);
INSERT INTO main_boards (module_id, socket, form_factor, memory_spec, memory_slots, max_memory_gb, has_video_output, chipset) VALUES (LAST_INSERT_ID(), 'LGA1700', 'ATX', 'DDR4', 4, 128, 1, 'Z690');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@mainboard, 'ASUS TUF GAMING Z690-PLUS WIFI 화이트', 'ASUS', 309000, NULL, NULL);
INSERT INTO main_boards (module_id, socket, form_factor, memory_spec, memory_slots, max_memory_gb, has_video_output, chipset) VALUES (LAST_INSERT_ID(), 'LGA1700', 'ATX', 'DDR5', 4, 128, 1, 'Z690');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@mainboard, 'MSI PRO Z690-A WIFI DDR4', 'MSI', 284000, NULL, NULL);
INSERT INTO main_boards (module_id, socket, form_factor, memory_spec, memory_slots, max_memory_gb, has_video_output, chipset) VALUES (LAST_INSERT_ID(), 'LGA1700', 'ATX', 'DDR4', 4, 128, 1, 'Z690');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@mainboard, 'MSI MAG Z690 토마호크 WIFI (병행수입)', 'MSI', 304000, NULL, NULL);
INSERT INTO main_boards (module_id, socket, form_factor, memory_spec, memory_slots, max_memory_gb, has_video_output, chipset) VALUES (LAST_INSERT_ID(), 'LGA1700', 'ATX', 'DDR5', 4, 128, 1, 'Z690');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@mainboard, 'GIGABYTE Z690 UD AX DDR4', 'GIGABYTE', 244000, NULL, NULL);
INSERT INTO main_boards (module_id, socket, form_factor, memory_spec, memory_slots, max_memory_gb, has_video_output, chipset) VALUES (LAST_INSERT_ID(), 'LGA1700', 'ATX', 'DDR4', 4, 128, 1, 'Z690');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@mainboard, 'GIGABYTE Z690 UD DDR4 (병행수입)', 'GIGABYTE', 206000, NULL, NULL);
INSERT INTO main_boards (module_id, socket, form_factor, memory_spec, memory_slots, max_memory_gb, has_video_output, chipset) VALUES (LAST_INSERT_ID(), 'LGA1700', 'ATX', 'DDR4', 4, 128, 1, 'Z690');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@mainboard, 'ASRock Z690 Steel Legend WiFi 6E 화이트', 'ASRock', 304000, NULL, NULL);
INSERT INTO main_boards (module_id, socket, form_factor, memory_spec, memory_slots, max_memory_gb, has_video_output, chipset) VALUES (LAST_INSERT_ID(), 'LGA1700', 'ATX', 'DDR5', 4, 128, 1, 'Z690');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@mainboard, 'ASUS PRIME H770-PLUS WIFI D4', 'ASUS', 249000, NULL, NULL);
INSERT INTO main_boards (module_id, socket, form_factor, memory_spec, memory_slots, max_memory_gb, has_video_output, chipset) VALUES (LAST_INSERT_ID(), 'LGA1700', 'ATX', 'DDR4', 4, 128, 1, 'H770');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@mainboard, 'MSI PRO H770-P WIFI 화이트', 'MSI', 237000, NULL, NULL);
INSERT INTO main_boards (module_id, socket, form_factor, memory_spec, memory_slots, max_memory_gb, has_video_output, chipset) VALUES (LAST_INSERT_ID(), 'LGA1700', 'ATX', 'DDR5', 4, 192, 1, 'H770');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@mainboard, 'GIGABYTE H770 GAMING X AX (병행수입)', 'GIGABYTE', 227000, NULL, NULL);
INSERT INTO main_boards (module_id, socket, form_factor, memory_spec, memory_slots, max_memory_gb, has_video_output, chipset) VALUES (LAST_INSERT_ID(), 'LGA1700', 'ATX', 'DDR5', 4, 192, 1, 'H770');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@mainboard, 'ASUS PRIME H670-PLUS D4 (병행수입)', 'ASUS', 200000, NULL, NULL);
INSERT INTO main_boards (module_id, socket, form_factor, memory_spec, memory_slots, max_memory_gb, has_video_output, chipset) VALUES (LAST_INSERT_ID(), 'LGA1700', 'ATX', 'DDR4', 4, 128, 1, 'H670');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@mainboard, 'MSI PRO H670-P DDR4 (병행수입)', 'MSI', 186000, NULL, NULL);
INSERT INTO main_boards (module_id, socket, form_factor, memory_spec, memory_slots, max_memory_gb, has_video_output, chipset) VALUES (LAST_INSERT_ID(), 'LGA1700', 'ATX', 'DDR4', 4, 128, 1, 'H670');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@mainboard, 'ASUS PRIME B760M-A WIFI', 'ASUS', 219000, NULL, NULL);
INSERT INTO main_boards (module_id, socket, form_factor, memory_spec, memory_slots, max_memory_gb, has_video_output, chipset) VALUES (LAST_INSERT_ID(), 'LGA1700', 'M-ATX', 'DDR5', 4, 192, 1, 'B760');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@mainboard, 'ASUS PRIME B760M-A 화이트', 'ASUS', 186000, NULL, NULL);
INSERT INTO main_boards (module_id, socket, form_factor, memory_spec, memory_slots, max_memory_gb, has_video_output, chipset) VALUES (LAST_INSERT_ID(), 'LGA1700', 'M-ATX', 'DDR5', 4, 192, 1, 'B760');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@mainboard, 'ASUS PRIME B760M-A (병행수입)', 'ASUS', 170000, NULL, NULL);
INSERT INTO main_boards (module_id, socket, form_factor, memory_spec, memory_slots, max_memory_gb, has_video_output, chipset) VALUES (LAST_INSERT_ID(), 'LGA1700', 'M-ATX', 'DDR5', 4, 192, 1, 'B760');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@mainboard, 'ASUS PRIME B760M-A D4 화이트', 'ASUS', 164000, NULL, NULL);
INSERT INTO main_boards (module_id, socket, form_factor, memory_spec, memory_slots, max_memory_gb, has_video_output, chipset) VALUES (LAST_INSERT_ID(), 'LGA1700', 'M-ATX', 'DDR4', 4, 128, 1, 'B760');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@mainboard, 'ASUS PRIME B760M-K D4 화이트', 'ASUS', 136000, NULL, NULL);
INSERT INTO main_boards (module_id, socket, form_factor, memory_spec, memory_slots, max_memory_gb, has_video_output, chipset) VALUES (LAST_INSERT_ID(), 'LGA1700', 'M-ATX', 'DDR4', 2, 64, 1, 'B760');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@mainboard, 'ASUS TUF GAMING B760M-PLUS WIFI 화이트', 'ASUS', 239000, NULL, NULL);
INSERT INTO main_boards (module_id, socket, form_factor, memory_spec, memory_slots, max_memory_gb, has_video_output, chipset) VALUES (LAST_INSERT_ID(), 'LGA1700', 'M-ATX', 'DDR5', 4, 192, 1, 'B760');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@mainboard, 'ASUS TUF GAMING B760M-PLUS WIFI D4 (병행수입)', 'ASUS', 200000, NULL, NULL);
INSERT INTO main_boards (module_id, socket, form_factor, memory_spec, memory_slots, max_memory_gb, has_video_output, chipset) VALUES (LAST_INSERT_ID(), 'LGA1700', 'M-ATX', 'DDR4', 4, 128, 1, 'B760');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@mainboard, 'ASUS TUF GAMING B760-PLUS WIFI (병행수입)', 'ASUS', 237000, NULL, NULL);
INSERT INTO main_boards (module_id, socket, form_factor, memory_spec, memory_slots, max_memory_gb, has_video_output, chipset) VALUES (LAST_INSERT_ID(), 'LGA1700', 'ATX', 'DDR5', 4, 192, 1, 'B760');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@mainboard, 'ASUS ROG STRIX B760-G GAMING WIFI 화이트', 'ASUS', 302000, NULL, NULL);
INSERT INTO main_boards (module_id, socket, form_factor, memory_spec, memory_slots, max_memory_gb, has_video_output, chipset) VALUES (LAST_INSERT_ID(), 'LGA1700', 'M-ATX', 'DDR5', 4, 192, 1, 'B760');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@mainboard, 'ASUS ROG STRIX B760-G GAMING WIFI (병행수입)', 'ASUS', 267000, NULL, NULL);
INSERT INTO main_boards (module_id, socket, form_factor, memory_spec, memory_slots, max_memory_gb, has_video_output, chipset) VALUES (LAST_INSERT_ID(), 'LGA1700', 'M-ATX', 'DDR5', 4, 192, 1, 'B760');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@mainboard, 'ASUS ROG STRIX B760-F GAMING WIFI (병행수입)', 'ASUS', 298000, NULL, NULL);
INSERT INTO main_boards (module_id, socket, form_factor, memory_spec, memory_slots, max_memory_gb, has_video_output, chipset) VALUES (LAST_INSERT_ID(), 'LGA1700', 'ATX', 'DDR5', 4, 192, 1, 'B760');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@mainboard, 'ASUS ROG STRIX B760-I GAMING WIFI (병행수입)', 'ASUS', 290000, NULL, NULL);
INSERT INTO main_boards (module_id, socket, form_factor, memory_spec, memory_slots, max_memory_gb, has_video_output, chipset) VALUES (LAST_INSERT_ID(), 'LGA1700', 'Mini-ITX', 'DDR5', 2, 96, 1, 'B760');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@mainboard, 'MSI MAG B760M 박격포 WIFI II (병행수입)', 'MSI', 226000, NULL, NULL);
INSERT INTO main_boards (module_id, socket, form_factor, memory_spec, memory_slots, max_memory_gb, has_video_output, chipset) VALUES (LAST_INSERT_ID(), 'LGA1700', 'M-ATX', 'DDR5', 4, 192, 1, 'B760');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@mainboard, 'MSI MAG B760 토마호크 WIFI (병행수입)', 'MSI', 254000, NULL, NULL);
INSERT INTO main_boards (module_id, socket, form_factor, memory_spec, memory_slots, max_memory_gb, has_video_output, chipset) VALUES (LAST_INSERT_ID(), 'LGA1700', 'ATX', 'DDR5', 4, 192, 1, 'B760');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@mainboard, 'MSI PRO B760M-A WIFI 화이트', 'MSI', 196000, NULL, NULL);
INSERT INTO main_boards (module_id, socket, form_factor, memory_spec, memory_slots, max_memory_gb, has_video_output, chipset) VALUES (LAST_INSERT_ID(), 'LGA1700', 'M-ATX', 'DDR5', 4, 192, 1, 'B760');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@mainboard, 'MSI PRO B760M-A WIFI (병행수입)', 'MSI', 178000, NULL, NULL);
INSERT INTO main_boards (module_id, socket, form_factor, memory_spec, memory_slots, max_memory_gb, has_video_output, chipset) VALUES (LAST_INSERT_ID(), 'LGA1700', 'M-ATX', 'DDR5', 4, 192, 1, 'B760');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@mainboard, 'MSI PRO B760M-A DDR4 II WIFI', 'MSI', 179000, NULL, NULL);
INSERT INTO main_boards (module_id, socket, form_factor, memory_spec, memory_slots, max_memory_gb, has_video_output, chipset) VALUES (LAST_INSERT_ID(), 'LGA1700', 'M-ATX', 'DDR4', 4, 128, 1, 'B760');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@mainboard, 'MSI PRO B760M-A DDR4 II 화이트', 'MSI', 167000, NULL, NULL);
INSERT INTO main_boards (module_id, socket, form_factor, memory_spec, memory_slots, max_memory_gb, has_video_output, chipset) VALUES (LAST_INSERT_ID(), 'LGA1700', 'M-ATX', 'DDR4', 4, 128, 1, 'B760');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@mainboard, 'MSI PRO B760M-A DDR4 II (병행수입)', 'MSI', 151000, NULL, NULL);
INSERT INTO main_boards (module_id, socket, form_factor, memory_spec, memory_slots, max_memory_gb, has_video_output, chipset) VALUES (LAST_INSERT_ID(), 'LGA1700', 'M-ATX', 'DDR4', 4, 128, 1, 'B760');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@mainboard, 'MSI PRO B760M-E WIFI DDR4', 'MSI', 144000, NULL, NULL);
INSERT INTO main_boards (module_id, socket, form_factor, memory_spec, memory_slots, max_memory_gb, has_video_output, chipset) VALUES (LAST_INSERT_ID(), 'LGA1700', 'M-ATX', 'DDR4', 2, 64, 1, 'B760');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@mainboard, 'MSI PRO B760M-E DDR4 화이트', 'MSI', 123000, NULL, NULL);
INSERT INTO main_boards (module_id, socket, form_factor, memory_spec, memory_slots, max_memory_gb, has_video_output, chipset) VALUES (LAST_INSERT_ID(), 'LGA1700', 'M-ATX', 'DDR4', 2, 64, 1, 'B760');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@mainboard, 'MSI PRO B760M-E DDR4 (병행수입)', 'MSI', 111000, NULL, NULL);
INSERT INTO main_boards (module_id, socket, form_factor, memory_spec, memory_slots, max_memory_gb, has_video_output, chipset) VALUES (LAST_INSERT_ID(), 'LGA1700', 'M-ATX', 'DDR4', 2, 64, 1, 'B760');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@mainboard, 'MSI PRO B760-P WIFI DDR4 화이트', 'MSI', 197000, NULL, NULL);
INSERT INTO main_boards (module_id, socket, form_factor, memory_spec, memory_slots, max_memory_gb, has_video_output, chipset) VALUES (LAST_INSERT_ID(), 'LGA1700', 'ATX', 'DDR4', 4, 128, 1, 'B760');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@mainboard, 'GIGABYTE B760M DS3H AX', 'GIGABYTE', 179000, NULL, NULL);
INSERT INTO main_boards (module_id, socket, form_factor, memory_spec, memory_slots, max_memory_gb, has_video_output, chipset) VALUES (LAST_INSERT_ID(), 'LGA1700', 'M-ATX', 'DDR5', 4, 192, 1, 'B760');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@mainboard, 'GIGABYTE B760M DS3H 화이트', 'GIGABYTE', 158000, NULL, NULL);
INSERT INTO main_boards (module_id, socket, form_factor, memory_spec, memory_slots, max_memory_gb, has_video_output, chipset) VALUES (LAST_INSERT_ID(), 'LGA1700', 'M-ATX', 'DDR5', 4, 192, 1, 'B760');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@mainboard, 'GIGABYTE B760M DS3H DDR4 화이트', 'GIGABYTE', 147000, NULL, NULL);
INSERT INTO main_boards (module_id, socket, form_factor, memory_spec, memory_slots, max_memory_gb, has_video_output, chipset) VALUES (LAST_INSERT_ID(), 'LGA1700', 'M-ATX', 'DDR4', 4, 128, 1, 'B760');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@mainboard, 'GIGABYTE B760M DS3H DDR4 (병행수입)', 'GIGABYTE', 132000, NULL, NULL);
INSERT INTO main_boards (module_id, socket, form_factor, memory_spec, memory_slots, max_memory_gb, has_video_output, chipset) VALUES (LAST_INSERT_ID(), 'LGA1700', 'M-ATX', 'DDR4', 4, 128, 1, 'B760');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@mainboard, 'GIGABYTE B760M GAMING X AX 화이트', 'GIGABYTE', 198000, NULL, NULL);
INSERT INTO main_boards (module_id, socket, form_factor, memory_spec, memory_slots, max_memory_gb, has_video_output, chipset) VALUES (LAST_INSERT_ID(), 'LGA1700', 'M-ATX', 'DDR5', 4, 192, 1, 'B760');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@mainboard, 'GIGABYTE B760M GAMING X AX (병행수입)', 'GIGABYTE', 181000, NULL, NULL);
INSERT INTO main_boards (module_id, socket, form_factor, memory_spec, memory_slots, max_memory_gb, has_video_output, chipset) VALUES (LAST_INSERT_ID(), 'LGA1700', 'M-ATX', 'DDR5', 4, 192, 1, 'B760');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@mainboard, 'GIGABYTE B760M AORUS ELITE AX 화이트', 'GIGABYTE', 238000, NULL, NULL);
INSERT INTO main_boards (module_id, socket, form_factor, memory_spec, memory_slots, max_memory_gb, has_video_output, chipset) VALUES (LAST_INSERT_ID(), 'LGA1700', 'M-ATX', 'DDR5', 4, 192, 1, 'B760');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@mainboard, 'GIGABYTE B760M AORUS ELITE AX (병행수입)', 'GIGABYTE', 216000, NULL, NULL);
INSERT INTO main_boards (module_id, socket, form_factor, memory_spec, memory_slots, max_memory_gb, has_video_output, chipset) VALUES (LAST_INSERT_ID(), 'LGA1700', 'M-ATX', 'DDR5', 4, 192, 1, 'B760');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@mainboard, 'GIGABYTE B760 AORUS ELITE AX (병행수입)', 'GIGABYTE', 240000, NULL, NULL);
INSERT INTO main_boards (module_id, socket, form_factor, memory_spec, memory_slots, max_memory_gb, has_video_output, chipset) VALUES (LAST_INSERT_ID(), 'LGA1700', 'ATX', 'DDR5', 4, 192, 1, 'B760');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@mainboard, 'GIGABYTE B760I AORUS PRO AX DDR4', 'GIGABYTE', 284000, NULL, NULL);
INSERT INTO main_boards (module_id, socket, form_factor, memory_spec, memory_slots, max_memory_gb, has_video_output, chipset) VALUES (LAST_INSERT_ID(), 'LGA1700', 'Mini-ITX', 'DDR4', 2, 64, 1, 'B760');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@mainboard, 'GIGABYTE B760I AORUS PRO DDR4 화이트', 'GIGABYTE', 262000, NULL, NULL);
INSERT INTO main_boards (module_id, socket, form_factor, memory_spec, memory_slots, max_memory_gb, has_video_output, chipset) VALUES (LAST_INSERT_ID(), 'LGA1700', 'Mini-ITX', 'DDR4', 2, 64, 1, 'B760');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@mainboard, 'GIGABYTE B760I AORUS PRO DDR4 (병행수입)', 'GIGABYTE', 232000, NULL, NULL);
INSERT INTO main_boards (module_id, socket, form_factor, memory_spec, memory_slots, max_memory_gb, has_video_output, chipset) VALUES (LAST_INSERT_ID(), 'LGA1700', 'Mini-ITX', 'DDR4', 2, 64, 1, 'B760');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@mainboard, 'ASRock B760M Pro RS WiFi', 'ASRock', 199000, NULL, NULL);
INSERT INTO main_boards (module_id, socket, form_factor, memory_spec, memory_slots, max_memory_gb, has_video_output, chipset) VALUES (LAST_INSERT_ID(), 'LGA1700', 'M-ATX', 'DDR5', 4, 192, 1, 'B760');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@mainboard, 'ASRock B760M Pro RS 화이트', 'ASRock', 168000, NULL, NULL);
INSERT INTO main_boards (module_id, socket, form_factor, memory_spec, memory_slots, max_memory_gb, has_video_output, chipset) VALUES (LAST_INSERT_ID(), 'LGA1700', 'M-ATX', 'DDR5', 4, 192, 1, 'B760');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@mainboard, 'ASRock B760M Pro RS WiFi/D4', 'ASRock', 179000, NULL, NULL);
INSERT INTO main_boards (module_id, socket, form_factor, memory_spec, memory_slots, max_memory_gb, has_video_output, chipset) VALUES (LAST_INSERT_ID(), 'LGA1700', 'M-ATX', 'DDR4', 4, 128, 1, 'B760');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@mainboard, 'ASRock B760M Pro RS/D4 화이트', 'ASRock', 156000, NULL, NULL);
INSERT INTO main_boards (module_id, socket, form_factor, memory_spec, memory_slots, max_memory_gb, has_video_output, chipset) VALUES (LAST_INSERT_ID(), 'LGA1700', 'M-ATX', 'DDR4', 4, 128, 1, 'B760');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@mainboard, 'ASRock B760M Pro RS/D4 (병행수입)', 'ASRock', 142000, NULL, NULL);
INSERT INTO main_boards (module_id, socket, form_factor, memory_spec, memory_slots, max_memory_gb, has_video_output, chipset) VALUES (LAST_INSERT_ID(), 'LGA1700', 'M-ATX', 'DDR4', 4, 128, 1, 'B760');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@mainboard, 'ASRock B760M-HDV/M.2 D4 화이트', 'ASRock', 126000, NULL, NULL);
INSERT INTO main_boards (module_id, socket, form_factor, memory_spec, memory_slots, max_memory_gb, has_video_output, chipset) VALUES (LAST_INSERT_ID(), 'LGA1700', 'M-ATX', 'DDR4', 2, 64, 1, 'B760');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@mainboard, 'ASRock B760M Steel Legend WiFi (병행수입)', 'ASRock', 208000, NULL, NULL);
INSERT INTO main_boards (module_id, socket, form_factor, memory_spec, memory_slots, max_memory_gb, has_video_output, chipset) VALUES (LAST_INSERT_ID(), 'LGA1700', 'M-ATX', 'DDR5', 4, 192, 1, 'B760');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@mainboard, 'ASRock B760M-ITX/D4 WiFi 화이트', 'ASRock', 198000, NULL, NULL);
INSERT INTO main_boards (module_id, socket, form_factor, memory_spec, memory_slots, max_memory_gb, has_video_output, chipset) VALUES (LAST_INSERT_ID(), 'LGA1700', 'Mini-ITX', 'DDR4', 2, 64, 1, 'B760');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@mainboard, 'ASUS PRIME B660M-A WIFI D4', 'ASUS', 184000, NULL, NULL);
INSERT INTO main_boards (module_id, socket, form_factor, memory_spec, memory_slots, max_memory_gb, has_video_output, chipset) VALUES (LAST_INSERT_ID(), 'LGA1700', 'M-ATX', 'DDR4', 4, 128, 1, 'B660');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@mainboard, 'ASUS PRIME B660M-A D4 화이트', 'ASUS', 156000, NULL, NULL);
INSERT INTO main_boards (module_id, socket, form_factor, memory_spec, memory_slots, max_memory_gb, has_video_output, chipset) VALUES (LAST_INSERT_ID(), 'LGA1700', 'M-ATX', 'DDR4', 4, 128, 1, 'B660');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@mainboard, 'ASUS PRIME B660M-A D4 (병행수입)', 'ASUS', 140000, NULL, NULL);
INSERT INTO main_boards (module_id, socket, form_factor, memory_spec, memory_slots, max_memory_gb, has_video_output, chipset) VALUES (LAST_INSERT_ID(), 'LGA1700', 'M-ATX', 'DDR4', 4, 128, 1, 'B660');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@mainboard, 'MSI PRO B660M-A WIFI DDR4', 'MSI', 179000, NULL, NULL);
INSERT INTO main_boards (module_id, socket, form_factor, memory_spec, memory_slots, max_memory_gb, has_video_output, chipset) VALUES (LAST_INSERT_ID(), 'LGA1700', 'M-ATX', 'DDR4', 4, 128, 1, 'B660');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@mainboard, 'GIGABYTE B660M DS3H AX DDR4', 'GIGABYTE', 154000, NULL, NULL);
INSERT INTO main_boards (module_id, socket, form_factor, memory_spec, memory_slots, max_memory_gb, has_video_output, chipset) VALUES (LAST_INSERT_ID(), 'LGA1700', 'M-ATX', 'DDR4', 4, 128, 1, 'B660');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@mainboard, 'GIGABYTE B660M DS3H DDR4 (병행수입)', 'GIGABYTE', 121000, NULL, NULL);
INSERT INTO main_boards (module_id, socket, form_factor, memory_spec, memory_slots, max_memory_gb, has_video_output, chipset) VALUES (LAST_INSERT_ID(), 'LGA1700', 'M-ATX', 'DDR4', 4, 128, 1, 'B660');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@mainboard, 'ASRock B660M Pro RS WiFi', 'ASRock', 159000, NULL, NULL);
INSERT INTO main_boards (module_id, socket, form_factor, memory_spec, memory_slots, max_memory_gb, has_video_output, chipset) VALUES (LAST_INSERT_ID(), 'LGA1700', 'M-ATX', 'DDR4', 4, 128, 1, 'B660');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@mainboard, 'ASRock B660M Pro RS (병행수입)', 'ASRock', 131000, NULL, NULL);
INSERT INTO main_boards (module_id, socket, form_factor, memory_spec, memory_slots, max_memory_gb, has_video_output, chipset) VALUES (LAST_INSERT_ID(), 'LGA1700', 'M-ATX', 'DDR4', 4, 128, 1, 'B660');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@mainboard, 'MSI MAG B660M 박격포 WIFI 화이트', 'MSI', 228000, NULL, NULL);
INSERT INTO main_boards (module_id, socket, form_factor, memory_spec, memory_slots, max_memory_gb, has_video_output, chipset) VALUES (LAST_INSERT_ID(), 'LGA1700', 'M-ATX', 'DDR5', 4, 128, 1, 'B660');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@mainboard, 'GIGABYTE B660M AORUS PRO AX 화이트', 'GIGABYTE', 239000, NULL, NULL);
INSERT INTO main_boards (module_id, socket, form_factor, memory_spec, memory_slots, max_memory_gb, has_video_output, chipset) VALUES (LAST_INSERT_ID(), 'LGA1700', 'M-ATX', 'DDR5', 4, 128, 1, 'B660');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@mainboard, 'GIGABYTE B660M AORUS PRO AX (병행수입)', 'GIGABYTE', 211000, NULL, NULL);
INSERT INTO main_boards (module_id, socket, form_factor, memory_spec, memory_slots, max_memory_gb, has_video_output, chipset) VALUES (LAST_INSERT_ID(), 'LGA1700', 'M-ATX', 'DDR5', 4, 128, 1, 'B660');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@mainboard, 'ASUS PRIME H610M-E WIFI D4', 'ASUS', 134000, NULL, NULL);
INSERT INTO main_boards (module_id, socket, form_factor, memory_spec, memory_slots, max_memory_gb, has_video_output, chipset) VALUES (LAST_INSERT_ID(), 'LGA1700', 'M-ATX', 'DDR4', 2, 64, 1, 'H610');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@mainboard, 'ASUS PRIME H610M-E D4 화이트', 'ASUS', 104000, NULL, NULL);
INSERT INTO main_boards (module_id, socket, form_factor, memory_spec, memory_slots, max_memory_gb, has_video_output, chipset) VALUES (LAST_INSERT_ID(), 'LGA1700', 'M-ATX', 'DDR4', 2, 64, 1, 'H610');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@mainboard, 'ASUS PRIME H610M-E D4 (병행수입)', 'ASUS', 94000, NULL, NULL);
INSERT INTO main_boards (module_id, socket, form_factor, memory_spec, memory_slots, max_memory_gb, has_video_output, chipset) VALUES (LAST_INSERT_ID(), 'LGA1700', 'M-ATX', 'DDR4', 2, 64, 1, 'H610');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@mainboard, 'ASUS PRIME H610M-A D4 화이트', 'ASUS', 114000, NULL, NULL);
INSERT INTO main_boards (module_id, socket, form_factor, memory_spec, memory_slots, max_memory_gb, has_video_output, chipset) VALUES (LAST_INSERT_ID(), 'LGA1700', 'M-ATX', 'DDR4', 2, 64, 1, 'H610');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@mainboard, 'ASUS PRIME H610M-E 화이트', 'ASUS', 123000, NULL, NULL);
INSERT INTO main_boards (module_id, socket, form_factor, memory_spec, memory_slots, max_memory_gb, has_video_output, chipset) VALUES (LAST_INSERT_ID(), 'LGA1700', 'M-ATX', 'DDR5', 2, 64, 1, 'H610');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@mainboard, 'MSI PRO H610M-E WIFI DDR4', 'MSI', 135000, NULL, NULL);
INSERT INTO main_boards (module_id, socket, form_factor, memory_spec, memory_slots, max_memory_gb, has_video_output, chipset) VALUES (LAST_INSERT_ID(), 'LGA1700', 'M-ATX', 'DDR4', 2, 64, 1, 'H610');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@mainboard, 'MSI PRO H610M-E DDR4 화이트', 'MSI', 100000, NULL, NULL);
INSERT INTO main_boards (module_id, socket, form_factor, memory_spec, memory_slots, max_memory_gb, has_video_output, chipset) VALUES (LAST_INSERT_ID(), 'LGA1700', 'M-ATX', 'DDR4', 2, 64, 1, 'H610');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@mainboard, 'MSI PRO H610M-E DDR4 (병행수입)', 'MSI', 89000, NULL, NULL);
INSERT INTO main_boards (module_id, socket, form_factor, memory_spec, memory_slots, max_memory_gb, has_video_output, chipset) VALUES (LAST_INSERT_ID(), 'LGA1700', 'M-ATX', 'DDR4', 2, 64, 1, 'H610');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@mainboard, 'MSI PRO H610M-G DDR4 화이트', 'MSI', 104000, NULL, NULL);
INSERT INTO main_boards (module_id, socket, form_factor, memory_spec, memory_slots, max_memory_gb, has_video_output, chipset) VALUES (LAST_INSERT_ID(), 'LGA1700', 'M-ATX', 'DDR4', 2, 64, 1, 'H610');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@mainboard, 'GIGABYTE H610M S2H DDR4 (병행수입)', 'GIGABYTE', 93000, NULL, NULL);
INSERT INTO main_boards (module_id, socket, form_factor, memory_spec, memory_slots, max_memory_gb, has_video_output, chipset) VALUES (LAST_INSERT_ID(), 'LGA1700', 'M-ATX', 'DDR4', 2, 64, 1, 'H610');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@mainboard, 'GIGABYTE H610M H AX DDR4', 'GIGABYTE', 135000, NULL, NULL);
INSERT INTO main_boards (module_id, socket, form_factor, memory_spec, memory_slots, max_memory_gb, has_video_output, chipset) VALUES (LAST_INSERT_ID(), 'LGA1700', 'M-ATX', 'DDR4', 2, 64, 1, 'H610');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@mainboard, 'GIGABYTE H610M H DDR4 화이트', 'GIGABYTE', 99000, NULL, NULL);
INSERT INTO main_boards (module_id, socket, form_factor, memory_spec, memory_slots, max_memory_gb, has_video_output, chipset) VALUES (LAST_INSERT_ID(), 'LGA1700', 'M-ATX', 'DDR4', 2, 64, 1, 'H610');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@mainboard, 'ASRock H610M-HDV/M.2 R2.0 WiFi', 'ASRock', 119000, NULL, NULL);
INSERT INTO main_boards (module_id, socket, form_factor, memory_spec, memory_slots, max_memory_gb, has_video_output, chipset) VALUES (LAST_INSERT_ID(), 'LGA1700', 'M-ATX', 'DDR4', 2, 64, 1, 'H610');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@mainboard, 'ASRock H610M-HDV/M.2 R2.0 (병행수입)', 'ASRock', 93000, NULL, NULL);
INSERT INTO main_boards (module_id, socket, form_factor, memory_spec, memory_slots, max_memory_gb, has_video_output, chipset) VALUES (LAST_INSERT_ID(), 'LGA1700', 'M-ATX', 'DDR4', 2, 64, 1, 'H610');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@mainboard, 'ASRock H610M-HVS WiFi', 'ASRock', 114000, NULL, NULL);
INSERT INTO main_boards (module_id, socket, form_factor, memory_spec, memory_slots, max_memory_gb, has_video_output, chipset) VALUES (LAST_INSERT_ID(), 'LGA1700', 'M-ATX', 'DDR4', 2, 64, 1, 'H610');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@mainboard, 'ASRock H610M-HVS (병행수입)', 'ASRock', 83000, NULL, NULL);
INSERT INTO main_boards (module_id, socket, form_factor, memory_spec, memory_slots, max_memory_gb, has_video_output, chipset) VALUES (LAST_INSERT_ID(), 'LGA1700', 'M-ATX', 'DDR4', 2, 64, 1, 'H610');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@mainboard, 'ASUS ROG CROSSHAIR X870E HERO 화이트', 'ASUS', 1053000, NULL, NULL);
INSERT INTO main_boards (module_id, socket, form_factor, memory_spec, memory_slots, max_memory_gb, has_video_output, chipset) VALUES (LAST_INSERT_ID(), 'AM5', 'ATX', 'DDR5', 4, 256, 1, 'X870E');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@mainboard, 'ASUS ROG STRIX X870E-E GAMING WIFI (병행수입)', 'ASUS', 658000, NULL, NULL);
INSERT INTO main_boards (module_id, socket, form_factor, memory_spec, memory_slots, max_memory_gb, has_video_output, chipset) VALUES (LAST_INSERT_ID(), 'AM5', 'ATX', 'DDR5', 4, 256, 1, 'X870E');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@mainboard, 'MSI MPG X870E CARBON WIFI 화이트', 'MSI', 652000, NULL, NULL);
INSERT INTO main_boards (module_id, socket, form_factor, memory_spec, memory_slots, max_memory_gb, has_video_output, chipset) VALUES (LAST_INSERT_ID(), 'AM5', 'ATX', 'DDR5', 4, 256, 1, 'X870E');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@mainboard, 'GIGABYTE X870E AORUS MASTER AX', 'GIGABYTE', 784000, NULL, NULL);
INSERT INTO main_boards (module_id, socket, form_factor, memory_spec, memory_slots, max_memory_gb, has_video_output, chipset) VALUES (LAST_INSERT_ID(), 'AM5', 'E-ATX', 'DDR5', 4, 256, 1, 'X870E');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@mainboard, 'GIGABYTE X870E AORUS MASTER (병행수입)', 'GIGABYTE', 718000, NULL, NULL);
INSERT INTO main_boards (module_id, socket, form_factor, memory_spec, memory_slots, max_memory_gb, has_video_output, chipset) VALUES (LAST_INSERT_ID(), 'AM5', 'E-ATX', 'DDR5', 4, 256, 1, 'X870E');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@mainboard, 'ASUS TUF GAMING X870-PLUS WIFI (병행수입)', 'ASUS', 361000, NULL, NULL);
INSERT INTO main_boards (module_id, socket, form_factor, memory_spec, memory_slots, max_memory_gb, has_video_output, chipset) VALUES (LAST_INSERT_ID(), 'AM5', 'ATX', 'DDR5', 4, 256, 1, 'X870');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@mainboard, 'MSI MAG X870 토마호크 WIFI (병행수입)', 'MSI', 378000, NULL, NULL);
INSERT INTO main_boards (module_id, socket, form_factor, memory_spec, memory_slots, max_memory_gb, has_video_output, chipset) VALUES (LAST_INSERT_ID(), 'AM5', 'ATX', 'DDR5', 4, 256, 1, 'X870');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@mainboard, 'GIGABYTE X870 AORUS ELITE WIFI7 화이트', 'GIGABYTE', 401000, NULL, NULL);
INSERT INTO main_boards (module_id, socket, form_factor, memory_spec, memory_slots, max_memory_gb, has_video_output, chipset) VALUES (LAST_INSERT_ID(), 'AM5', 'ATX', 'DDR5', 4, 256, 1, 'X870');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@mainboard, 'ASRock X870 Steel Legend WiFi 화이트', 'ASRock', 366000, NULL, NULL);
INSERT INTO main_boards (module_id, socket, form_factor, memory_spec, memory_slots, max_memory_gb, has_video_output, chipset) VALUES (LAST_INSERT_ID(), 'AM5', 'ATX', 'DDR5', 4, 256, 1, 'X870');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@mainboard, 'ASUS TUF GAMING B850-PLUS WIFI (병행수입)', 'ASUS', 283000, NULL, NULL);
INSERT INTO main_boards (module_id, socket, form_factor, memory_spec, memory_slots, max_memory_gb, has_video_output, chipset) VALUES (LAST_INSERT_ID(), 'AM5', 'ATX', 'DDR5', 4, 256, 1, 'B850');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@mainboard, 'ASUS PRIME B850M-A WIFI (병행수입)', 'ASUS', 214000, NULL, NULL);
INSERT INTO main_boards (module_id, socket, form_factor, memory_spec, memory_slots, max_memory_gb, has_video_output, chipset) VALUES (LAST_INSERT_ID(), 'AM5', 'M-ATX', 'DDR5', 4, 256, 1, 'B850');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@mainboard, 'MSI MAG B850 토마호크 MAX WIFI 화이트', 'MSI', 323000, NULL, NULL);
INSERT INTO main_boards (module_id, socket, form_factor, memory_spec, memory_slots, max_memory_gb, has_video_output, chipset) VALUES (LAST_INSERT_ID(), 'AM5', 'ATX', 'DDR5', 4, 256, 1, 'B850');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@mainboard, 'MSI MAG B850 토마호크 MAX WIFI (병행수입)', 'MSI', 287000, NULL, NULL);
INSERT INTO main_boards (module_id, socket, form_factor, memory_spec, memory_slots, max_memory_gb, has_video_output, chipset) VALUES (LAST_INSERT_ID(), 'AM5', 'ATX', 'DDR5', 4, 256, 1, 'B850');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@mainboard, 'MSI PRO B850M-A WIFI (병행수입)', 'MSI', 204000, NULL, NULL);
INSERT INTO main_boards (module_id, socket, form_factor, memory_spec, memory_slots, max_memory_gb, has_video_output, chipset) VALUES (LAST_INSERT_ID(), 'AM5', 'M-ATX', 'DDR5', 4, 256, 1, 'B850');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@mainboard, 'GIGABYTE B850 AORUS ELITE WIFI7 화이트', 'GIGABYTE', 327000, NULL, NULL);
INSERT INTO main_boards (module_id, socket, form_factor, memory_spec, memory_slots, max_memory_gb, has_video_output, chipset) VALUES (LAST_INSERT_ID(), 'AM5', 'ATX', 'DDR5', 4, 256, 1, 'B850');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@mainboard, 'GIGABYTE B850 AORUS ELITE WIFI7 (병행수입)', 'GIGABYTE', 294000, NULL, NULL);
INSERT INTO main_boards (module_id, socket, form_factor, memory_spec, memory_slots, max_memory_gb, has_video_output, chipset) VALUES (LAST_INSERT_ID(), 'AM5', 'ATX', 'DDR5', 4, 256, 1, 'B850');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@mainboard, 'ASRock B850M Pro RS WiFi 화이트', 'ASRock', 208000, NULL, NULL);
INSERT INTO main_boards (module_id, socket, form_factor, memory_spec, memory_slots, max_memory_gb, has_video_output, chipset) VALUES (LAST_INSERT_ID(), 'AM5', 'M-ATX', 'DDR5', 4, 256, 1, 'B850');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@mainboard, 'ASUS PRIME B840M-A WIFI 화이트', 'ASUS', 179000, NULL, NULL);
INSERT INTO main_boards (module_id, socket, form_factor, memory_spec, memory_slots, max_memory_gb, has_video_output, chipset) VALUES (LAST_INSERT_ID(), 'AM5', 'M-ATX', 'DDR5', 4, 256, 1, 'B840');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@mainboard, 'ASUS PRIME B840M-A WIFI (병행수입)', 'ASUS', 162000, NULL, NULL);
INSERT INTO main_boards (module_id, socket, form_factor, memory_spec, memory_slots, max_memory_gb, has_video_output, chipset) VALUES (LAST_INSERT_ID(), 'AM5', 'M-ATX', 'DDR5', 4, 256, 1, 'B840');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@mainboard, 'GIGABYTE B840M DS3H (병행수입)', 'GIGABYTE', 137000, NULL, NULL);
INSERT INTO main_boards (module_id, socket, form_factor, memory_spec, memory_slots, max_memory_gb, has_video_output, chipset) VALUES (LAST_INSERT_ID(), 'AM5', 'M-ATX', 'DDR5', 4, 256, 1, 'B840');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@mainboard, 'ASRock B840M-HDV/M.2 WiFi', 'ASRock', 159000, NULL, NULL);
INSERT INTO main_boards (module_id, socket, form_factor, memory_spec, memory_slots, max_memory_gb, has_video_output, chipset) VALUES (LAST_INSERT_ID(), 'AM5', 'M-ATX', 'DDR5', 2, 128, 1, 'B840');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@mainboard, 'ASRock B840M-HDV/M.2 화이트', 'ASRock', 134000, NULL, NULL);
INSERT INTO main_boards (module_id, socket, form_factor, memory_spec, memory_slots, max_memory_gb, has_video_output, chipset) VALUES (LAST_INSERT_ID(), 'AM5', 'M-ATX', 'DDR5', 2, 128, 1, 'B840');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@mainboard, 'ASRock B840M-HDV/M.2 (병행수입)', 'ASRock', 123000, NULL, NULL);
INSERT INTO main_boards (module_id, socket, form_factor, memory_spec, memory_slots, max_memory_gb, has_video_output, chipset) VALUES (LAST_INSERT_ID(), 'AM5', 'M-ATX', 'DDR5', 2, 128, 1, 'B840');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@mainboard, 'ASUS ROG STRIX X670E-E GAMING WIFI 화이트', 'ASUS', 670000, NULL, NULL);
INSERT INTO main_boards (module_id, socket, form_factor, memory_spec, memory_slots, max_memory_gb, has_video_output, chipset) VALUES (LAST_INSERT_ID(), 'AM5', 'ATX', 'DDR5', 4, 192, 1, 'X670E');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@mainboard, 'ASUS ROG CROSSHAIR X670E HERO WIFI', 'ASUS', 934000, NULL, NULL);
INSERT INTO main_boards (module_id, socket, form_factor, memory_spec, memory_slots, max_memory_gb, has_video_output, chipset) VALUES (LAST_INSERT_ID(), 'AM5', 'ATX', 'DDR5', 4, 192, 1, 'X670E');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@mainboard, 'ASUS TUF GAMING X670E-PLUS WIFI (병행수입)', 'ASUS', 372000, NULL, NULL);
INSERT INTO main_boards (module_id, socket, form_factor, memory_spec, memory_slots, max_memory_gb, has_video_output, chipset) VALUES (LAST_INSERT_ID(), 'AM5', 'ATX', 'DDR5', 4, 192, 1, 'X670E');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@mainboard, 'MSI MPG X670E CARBON WIFI 화이트', 'MSI', 583000, NULL, NULL);
INSERT INTO main_boards (module_id, socket, form_factor, memory_spec, memory_slots, max_memory_gb, has_video_output, chipset) VALUES (LAST_INSERT_ID(), 'AM5', 'ATX', 'DDR5', 4, 192, 1, 'X670E');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@mainboard, 'MSI MPG X670E CARBON WIFI (병행수입)', 'MSI', 522000, NULL, NULL);
INSERT INTO main_boards (module_id, socket, form_factor, memory_spec, memory_slots, max_memory_gb, has_video_output, chipset) VALUES (LAST_INSERT_ID(), 'AM5', 'ATX', 'DDR5', 4, 192, 1, 'X670E');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@mainboard, 'GIGABYTE X670E AORUS MASTER AX', 'GIGABYTE', 729000, NULL, NULL);
INSERT INTO main_boards (module_id, socket, form_factor, memory_spec, memory_slots, max_memory_gb, has_video_output, chipset) VALUES (LAST_INSERT_ID(), 'AM5', 'E-ATX', 'DDR5', 4, 192, 1, 'X670E');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@mainboard, 'GIGABYTE X670E AORUS MASTER (병행수입)', 'GIGABYTE', 667000, NULL, NULL);
INSERT INTO main_boards (module_id, socket, form_factor, memory_spec, memory_slots, max_memory_gb, has_video_output, chipset) VALUES (LAST_INSERT_ID(), 'AM5', 'E-ATX', 'DDR5', 4, 192, 1, 'X670E');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@mainboard, 'ASRock X670E Taichi WiFi', 'ASRock', 729000, NULL, NULL);
INSERT INTO main_boards (module_id, socket, form_factor, memory_spec, memory_slots, max_memory_gb, has_video_output, chipset) VALUES (LAST_INSERT_ID(), 'AM5', 'E-ATX', 'DDR5', 4, 192, 0, 'X670E');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@mainboard, 'GIGABYTE X670 AORUS ELITE AX (병행수입)', 'GIGABYTE', 363000, NULL, NULL);
INSERT INTO main_boards (module_id, socket, form_factor, memory_spec, memory_slots, max_memory_gb, has_video_output, chipset) VALUES (LAST_INSERT_ID(), 'AM5', 'ATX', 'DDR5', 4, 192, 1, 'X670');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@mainboard, 'MSI PRO X670-P WIFI 화이트', 'MSI', 368000, NULL, NULL);
INSERT INTO main_boards (module_id, socket, form_factor, memory_spec, memory_slots, max_memory_gb, has_video_output, chipset) VALUES (LAST_INSERT_ID(), 'AM5', 'ATX', 'DDR5', 4, 192, 1, 'X670');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@mainboard, 'MSI PRO X670-P WIFI (병행수입)', 'MSI', 322000, NULL, NULL);
INSERT INTO main_boards (module_id, socket, form_factor, memory_spec, memory_slots, max_memory_gb, has_video_output, chipset) VALUES (LAST_INSERT_ID(), 'AM5', 'ATX', 'DDR5', 4, 192, 1, 'X670');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@mainboard, 'GIGABYTE X670 GAMING X AX V2 화이트', 'GIGABYTE', 342000, NULL, NULL);
INSERT INTO main_boards (module_id, socket, form_factor, memory_spec, memory_slots, max_memory_gb, has_video_output, chipset) VALUES (LAST_INSERT_ID(), 'AM5', 'ATX', 'DDR5', 4, 192, 1, 'X670');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@mainboard, 'GIGABYTE X670 GAMING X AX V2 (병행수입)', 'GIGABYTE', 315000, NULL, NULL);
INSERT INTO main_boards (module_id, socket, form_factor, memory_spec, memory_slots, max_memory_gb, has_video_output, chipset) VALUES (LAST_INSERT_ID(), 'AM5', 'ATX', 'DDR5', 4, 192, 1, 'X670');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@mainboard, 'ASUS ROG STRIX B650E-F GAMING WIFI 화이트', 'ASUS', 407000, NULL, NULL);
INSERT INTO main_boards (module_id, socket, form_factor, memory_spec, memory_slots, max_memory_gb, has_video_output, chipset) VALUES (LAST_INSERT_ID(), 'AM5', 'ATX', 'DDR5', 4, 192, 1, 'B650E');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@mainboard, 'ASUS ROG STRIX B650E-I GAMING WIFI (병행수입)', 'ASUS', 405000, NULL, NULL);
INSERT INTO main_boards (module_id, socket, form_factor, memory_spec, memory_slots, max_memory_gb, has_video_output, chipset) VALUES (LAST_INSERT_ID(), 'AM5', 'Mini-ITX', 'DDR5', 2, 96, 1, 'B650E');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@mainboard, 'GIGABYTE B650E AORUS MASTER 화이트', 'GIGABYTE', 566000, NULL, NULL);
INSERT INTO main_boards (module_id, socket, form_factor, memory_spec, memory_slots, max_memory_gb, has_video_output, chipset) VALUES (LAST_INSERT_ID(), 'AM5', 'ATX', 'DDR5', 4, 192, 1, 'B650E');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@mainboard, 'ASRock B650E PG Riptide WiFi 화이트', 'ASRock', 315000, NULL, NULL);
INSERT INTO main_boards (module_id, socket, form_factor, memory_spec, memory_slots, max_memory_gb, has_video_output, chipset) VALUES (LAST_INSERT_ID(), 'AM5', 'ATX', 'DDR5', 4, 192, 1, 'B650E');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@mainboard, 'ASRock B650E PG Riptide WiFi (병행수입)', 'ASRock', 276000, NULL, NULL);
INSERT INTO main_boards (module_id, socket, form_factor, memory_spec, memory_slots, max_memory_gb, has_video_output, chipset) VALUES (LAST_INSERT_ID(), 'AM5', 'ATX', 'DDR5', 4, 192, 1, 'B650E');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@mainboard, 'ASUS PRIME B650M-A II (병행수입)', 'ASUS', 185000, NULL, NULL);
INSERT INTO main_boards (module_id, socket, form_factor, memory_spec, memory_slots, max_memory_gb, has_video_output, chipset) VALUES (LAST_INSERT_ID(), 'AM5', 'M-ATX', 'DDR5', 4, 192, 1, 'B650');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@mainboard, 'ASUS PRIME B650M-A WIFI II (병행수입)', 'ASUS', 205000, NULL, NULL);
INSERT INTO main_boards (module_id, socket, form_factor, memory_spec, memory_slots, max_memory_gb, has_video_output, chipset) VALUES (LAST_INSERT_ID(), 'AM5', 'M-ATX', 'DDR5', 4, 192, 1, 'B650');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@mainboard, 'ASUS TUF GAMING B650M-PLUS WIFI 화이트', 'ASUS', 259000, NULL, NULL);
INSERT INTO main_boards (module_id, socket, form_factor, memory_spec, memory_slots, max_memory_gb, has_video_output, chipset) VALUES (LAST_INSERT_ID(), 'AM5', 'M-ATX', 'DDR5', 4, 192, 1, 'B650');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@mainboard, 'ASUS TUF GAMING B650M-PLUS WIFI (병행수입)', 'ASUS', 233000, NULL, NULL);
INSERT INTO main_boards (module_id, socket, form_factor, memory_spec, memory_slots, max_memory_gb, has_video_output, chipset) VALUES (LAST_INSERT_ID(), 'AM5', 'M-ATX', 'DDR5', 4, 192, 1, 'B650');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@mainboard, 'ASUS TUF GAMING B650-PLUS WIFI 화이트', 'ASUS', 291000, NULL, NULL);
INSERT INTO main_boards (module_id, socket, form_factor, memory_spec, memory_slots, max_memory_gb, has_video_output, chipset) VALUES (LAST_INSERT_ID(), 'AM5', 'ATX', 'DDR5', 4, 192, 1, 'B650');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@mainboard, 'ASUS ROG STRIX B650-A GAMING WIFI 화이트', 'ASUS', 351000, NULL, NULL);
INSERT INTO main_boards (module_id, socket, form_factor, memory_spec, memory_slots, max_memory_gb, has_video_output, chipset) VALUES (LAST_INSERT_ID(), 'AM5', 'ATX', 'DDR5', 4, 192, 1, 'B650');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@mainboard, 'MSI PRO B650M-A WIFI 화이트', 'MSI', 207000, NULL, NULL);
INSERT INTO main_boards (module_id, socket, form_factor, memory_spec, memory_slots, max_memory_gb, has_video_output, chipset) VALUES (LAST_INSERT_ID(), 'AM5', 'M-ATX', 'DDR5', 4, 192, 1, 'B650');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@mainboard, 'MSI PRO B650M-A WIFI (병행수입)', 'MSI', 188000, NULL, NULL);
INSERT INTO main_boards (module_id, socket, form_factor, memory_spec, memory_slots, max_memory_gb, has_video_output, chipset) VALUES (LAST_INSERT_ID(), 'AM5', 'M-ATX', 'DDR5', 4, 192, 1, 'B650');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@mainboard, 'MSI PRO B650M-P WIFI', 'MSI', 199000, NULL, NULL);
INSERT INTO main_boards (module_id, socket, form_factor, memory_spec, memory_slots, max_memory_gb, has_video_output, chipset) VALUES (LAST_INSERT_ID(), 'AM5', 'M-ATX', 'DDR5', 4, 192, 1, 'B650');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@mainboard, 'MSI PRO B650M-P (병행수입)', 'MSI', 150000, NULL, NULL);
INSERT INTO main_boards (module_id, socket, form_factor, memory_spec, memory_slots, max_memory_gb, has_video_output, chipset) VALUES (LAST_INSERT_ID(), 'AM5', 'M-ATX', 'DDR5', 4, 192, 1, 'B650');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@mainboard, 'MSI MAG B650M 박격포 WIFI (병행수입)', 'MSI', 239000, NULL, NULL);
INSERT INTO main_boards (module_id, socket, form_factor, memory_spec, memory_slots, max_memory_gb, has_video_output, chipset) VALUES (LAST_INSERT_ID(), 'AM5', 'M-ATX', 'DDR5', 4, 192, 1, 'B650');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@mainboard, 'MSI MPG B650I EDGE WIFI 화이트', 'MSI', 360000, NULL, NULL);
INSERT INTO main_boards (module_id, socket, form_factor, memory_spec, memory_slots, max_memory_gb, has_video_output, chipset) VALUES (LAST_INSERT_ID(), 'AM5', 'Mini-ITX', 'DDR5', 2, 96, 1, 'B650');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@mainboard, 'GIGABYTE B650M DS3H AX', 'GIGABYTE', 189000, NULL, NULL);
INSERT INTO main_boards (module_id, socket, form_factor, memory_spec, memory_slots, max_memory_gb, has_video_output, chipset) VALUES (LAST_INSERT_ID(), 'AM5', 'M-ATX', 'DDR5', 4, 192, 1, 'B650');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@mainboard, 'GIGABYTE B650M DS3H 화이트', 'GIGABYTE', 175000, NULL, NULL);
INSERT INTO main_boards (module_id, socket, form_factor, memory_spec, memory_slots, max_memory_gb, has_video_output, chipset) VALUES (LAST_INSERT_ID(), 'AM5', 'M-ATX', 'DDR5', 4, 192, 1, 'B650');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@mainboard, 'GIGABYTE B650M GAMING X AX 화이트', 'GIGABYTE', 209000, NULL, NULL);
INSERT INTO main_boards (module_id, socket, form_factor, memory_spec, memory_slots, max_memory_gb, has_video_output, chipset) VALUES (LAST_INSERT_ID(), 'AM5', 'M-ATX', 'DDR5', 4, 192, 1, 'B650');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@mainboard, 'GIGABYTE B650M GAMING X AX (병행수입)', 'GIGABYTE', 189000, NULL, NULL);
INSERT INTO main_boards (module_id, socket, form_factor, memory_spec, memory_slots, max_memory_gb, has_video_output, chipset) VALUES (LAST_INSERT_ID(), 'AM5', 'M-ATX', 'DDR5', 4, 192, 1, 'B650');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@mainboard, 'GIGABYTE B650M AORUS ELITE AX 화이트', 'GIGABYTE', 246000, NULL, NULL);
INSERT INTO main_boards (module_id, socket, form_factor, memory_spec, memory_slots, max_memory_gb, has_video_output, chipset) VALUES (LAST_INSERT_ID(), 'AM5', 'M-ATX', 'DDR5', 4, 192, 1, 'B650');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@mainboard, 'GIGABYTE B650 AORUS ELITE AX V2 화이트', 'GIGABYTE', 269000, NULL, NULL);
INSERT INTO main_boards (module_id, socket, form_factor, memory_spec, memory_slots, max_memory_gb, has_video_output, chipset) VALUES (LAST_INSERT_ID(), 'AM5', 'ATX', 'DDR5', 4, 192, 1, 'B650');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@mainboard, 'GIGABYTE B650 EAGLE AX 화이트', 'GIGABYTE', 237000, NULL, NULL);
INSERT INTO main_boards (module_id, socket, form_factor, memory_spec, memory_slots, max_memory_gb, has_video_output, chipset) VALUES (LAST_INSERT_ID(), 'AM5', 'ATX', 'DDR5', 4, 192, 1, 'B650');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@mainboard, 'GIGABYTE B650 EAGLE AX (병행수입)', 'GIGABYTE', 212000, NULL, NULL);
INSERT INTO main_boards (module_id, socket, form_factor, memory_spec, memory_slots, max_memory_gb, has_video_output, chipset) VALUES (LAST_INSERT_ID(), 'AM5', 'ATX', 'DDR5', 4, 192, 1, 'B650');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@mainboard, 'ASRock B650M PG Lightning WiFi 화이트', 'ASRock', 185000, NULL, NULL);
INSERT INTO main_boards (module_id, socket, form_factor, memory_spec, memory_slots, max_memory_gb, has_video_output, chipset) VALUES (LAST_INSERT_ID(), 'AM5', 'M-ATX', 'DDR5', 4, 192, 1, 'B650');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@mainboard, 'ASRock B650M PG Lightning WiFi (병행수입)', 'ASRock', 170000, NULL, NULL);
INSERT INTO main_boards (module_id, socket, form_factor, memory_spec, memory_slots, max_memory_gb, has_video_output, chipset) VALUES (LAST_INSERT_ID(), 'AM5', 'M-ATX', 'DDR5', 4, 192, 1, 'B650');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@mainboard, 'ASRock B650M-HDV/M.2 화이트', 'ASRock', 156000, NULL, NULL);
INSERT INTO main_boards (module_id, socket, form_factor, memory_spec, memory_slots, max_memory_gb, has_video_output, chipset) VALUES (LAST_INSERT_ID(), 'AM5', 'M-ATX', 'DDR5', 2, 96, 1, 'B650');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@mainboard, 'ASRock B650M-HDV/M.2 (병행수입)', 'ASRock', 142000, NULL, NULL);
INSERT INTO main_boards (module_id, socket, form_factor, memory_spec, memory_slots, max_memory_gb, has_video_output, chipset) VALUES (LAST_INSERT_ID(), 'AM5', 'M-ATX', 'DDR5', 2, 96, 1, 'B650');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@mainboard, 'ASRock B650I Lightning WiFi (병행수입)', 'ASRock', 252000, NULL, NULL);
INSERT INTO main_boards (module_id, socket, form_factor, memory_spec, memory_slots, max_memory_gb, has_video_output, chipset) VALUES (LAST_INSERT_ID(), 'AM5', 'Mini-ITX', 'DDR5', 2, 96, 1, 'B650');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@mainboard, 'ASRock B650 Steel Legend WiFi 화이트', 'ASRock', 262000, NULL, NULL);
INSERT INTO main_boards (module_id, socket, form_factor, memory_spec, memory_slots, max_memory_gb, has_video_output, chipset) VALUES (LAST_INSERT_ID(), 'AM5', 'ATX', 'DDR5', 4, 192, 1, 'B650');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@mainboard, 'GIGABYTE A620M S2H AX', 'GIGABYTE', 149000, NULL, NULL);
INSERT INTO main_boards (module_id, socket, form_factor, memory_spec, memory_slots, max_memory_gb, has_video_output, chipset) VALUES (LAST_INSERT_ID(), 'AM5', 'M-ATX', 'DDR5', 2, 96, 1, 'A620');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@mainboard, 'GIGABYTE A620M S2H 화이트', 'GIGABYTE', 114000, NULL, NULL);
INSERT INTO main_boards (module_id, socket, form_factor, memory_spec, memory_slots, max_memory_gb, has_video_output, chipset) VALUES (LAST_INSERT_ID(), 'AM5', 'M-ATX', 'DDR5', 2, 96, 1, 'A620');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@mainboard, 'GIGABYTE A620M GAMING X AX (병행수입)', 'GIGABYTE', 130000, NULL, NULL);
INSERT INTO main_boards (module_id, socket, form_factor, memory_spec, memory_slots, max_memory_gb, has_video_output, chipset) VALUES (LAST_INSERT_ID(), 'AM5', 'M-ATX', 'DDR5', 4, 192, 1, 'A620');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@mainboard, 'ASUS PRIME A620M-A WIFI', 'ASUS', 159000, NULL, NULL);
INSERT INTO main_boards (module_id, socket, form_factor, memory_spec, memory_slots, max_memory_gb, has_video_output, chipset) VALUES (LAST_INSERT_ID(), 'AM5', 'M-ATX', 'DDR5', 4, 192, 1, 'A620');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@mainboard, 'ASUS PRIME A620M-E WIFI', 'ASUS', 144000, NULL, NULL);
INSERT INTO main_boards (module_id, socket, form_factor, memory_spec, memory_slots, max_memory_gb, has_video_output, chipset) VALUES (LAST_INSERT_ID(), 'AM5', 'M-ATX', 'DDR5', 2, 96, 1, 'A620');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@mainboard, 'ASUS PRIME A620M-E 화이트', 'ASUS', 124000, NULL, NULL);
INSERT INTO main_boards (module_id, socket, form_factor, memory_spec, memory_slots, max_memory_gb, has_video_output, chipset) VALUES (LAST_INSERT_ID(), 'AM5', 'M-ATX', 'DDR5', 2, 96, 1, 'A620');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@mainboard, 'MSI PRO A620M-E WIFI', 'MSI', 149000, NULL, NULL);
INSERT INTO main_boards (module_id, socket, form_factor, memory_spec, memory_slots, max_memory_gb, has_video_output, chipset) VALUES (LAST_INSERT_ID(), 'AM5', 'M-ATX', 'DDR5', 2, 96, 1, 'A620');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@mainboard, 'ASRock A620M-HDV/M.2+ WiFi', 'ASRock', 139000, NULL, NULL);
INSERT INTO main_boards (module_id, socket, form_factor, memory_spec, memory_slots, max_memory_gb, has_video_output, chipset) VALUES (LAST_INSERT_ID(), 'AM5', 'M-ATX', 'DDR5', 2, 96, 1, 'A620');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@mainboard, 'ASRock A620M-HDV/M.2+ (병행수입)', 'ASRock', 103000, NULL, NULL);
INSERT INTO main_boards (module_id, socket, form_factor, memory_spec, memory_slots, max_memory_gb, has_video_output, chipset) VALUES (LAST_INSERT_ID(), 'AM5', 'M-ATX', 'DDR5', 2, 96, 1, 'A620');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@mainboard, 'ASRock A620M Pro RS WiFi 화이트', 'ASRock', 146000, NULL, NULL);
INSERT INTO main_boards (module_id, socket, form_factor, memory_spec, memory_slots, max_memory_gb, has_video_output, chipset) VALUES (LAST_INSERT_ID(), 'AM5', 'M-ATX', 'DDR5', 4, 192, 1, 'A620');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@mainboard, 'ASRock A620I Lightning WiFi (병행수입)', 'ASRock', 167000, NULL, NULL);
INSERT INTO main_boards (module_id, socket, form_factor, memory_spec, memory_slots, max_memory_gb, has_video_output, chipset) VALUES (LAST_INSERT_ID(), 'AM5', 'Mini-ITX', 'DDR5', 2, 96, 1, 'A620');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@mainboard, 'ASUS ROG STRIX X570-E GAMING WIFI II (병행수입)', 'ASUS', 378000, NULL, NULL);
INSERT INTO main_boards (module_id, socket, form_factor, memory_spec, memory_slots, max_memory_gb, has_video_output, chipset) VALUES (LAST_INSERT_ID(), 'AM4', 'ATX', 'DDR4', 4, 128, 1, 'X570');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@mainboard, 'ASUS TUF GAMING X570-PLUS WIFI 화이트', 'ASUS', 264000, NULL, NULL);
INSERT INTO main_boards (module_id, socket, form_factor, memory_spec, memory_slots, max_memory_gb, has_video_output, chipset) VALUES (LAST_INSERT_ID(), 'AM4', 'ATX', 'DDR4', 4, 128, 1, 'X570');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@mainboard, 'ASUS TUF GAMING X570-PLUS WIFI (병행수입)', 'ASUS', 233000, NULL, NULL);
INSERT INTO main_boards (module_id, socket, form_factor, memory_spec, memory_slots, max_memory_gb, has_video_output, chipset) VALUES (LAST_INSERT_ID(), 'AM4', 'ATX', 'DDR4', 4, 128, 1, 'X570');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@mainboard, 'MSI MPG X570 GAMING PLUS (병행수입)', 'MSI', 190000, NULL, NULL);
INSERT INTO main_boards (module_id, socket, form_factor, memory_spec, memory_slots, max_memory_gb, has_video_output, chipset) VALUES (LAST_INSERT_ID(), 'AM4', 'ATX', 'DDR4', 4, 128, 0, 'X570');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@mainboard, 'GIGABYTE X570 AORUS ELITE AX', 'GIGABYTE', 269000, NULL, NULL);
INSERT INTO main_boards (module_id, socket, form_factor, memory_spec, memory_slots, max_memory_gb, has_video_output, chipset) VALUES (LAST_INSERT_ID(), 'AM4', 'ATX', 'DDR4', 4, 128, 1, 'X570');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@mainboard, 'ASUS TUF GAMING B550-PLUS WIFI II 화이트', 'ASUS', 211000, NULL, NULL);
INSERT INTO main_boards (module_id, socket, form_factor, memory_spec, memory_slots, max_memory_gb, has_video_output, chipset) VALUES (LAST_INSERT_ID(), 'AM4', 'ATX', 'DDR4', 4, 128, 1, 'B550');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@mainboard, 'ASUS ROG STRIX B550-F GAMING WIFI II (병행수입)', 'ASUS', 249000, NULL, NULL);
INSERT INTO main_boards (module_id, socket, form_factor, memory_spec, memory_slots, max_memory_gb, has_video_output, chipset) VALUES (LAST_INSERT_ID(), 'AM4', 'ATX', 'DDR4', 4, 128, 1, 'B550');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@mainboard, 'ASUS PRIME B550M-A WIFI II 화이트', 'ASUS', 156000, NULL, NULL);
INSERT INTO main_boards (module_id, socket, form_factor, memory_spec, memory_slots, max_memory_gb, has_video_output, chipset) VALUES (LAST_INSERT_ID(), 'AM4', 'M-ATX', 'DDR4', 4, 128, 1, 'B550');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@mainboard, 'MSI MAG B550M 박격포 WIFI 화이트', 'MSI', 189000, NULL, NULL);
INSERT INTO main_boards (module_id, socket, form_factor, memory_spec, memory_slots, max_memory_gb, has_video_output, chipset) VALUES (LAST_INSERT_ID(), 'AM4', 'M-ATX', 'DDR4', 4, 128, 1, 'B550');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@mainboard, 'MSI MAG B550M 박격포 WIFI (병행수입)', 'MSI', 170000, NULL, NULL);
INSERT INTO main_boards (module_id, socket, form_factor, memory_spec, memory_slots, max_memory_gb, has_video_output, chipset) VALUES (LAST_INSERT_ID(), 'AM4', 'M-ATX', 'DDR4', 4, 128, 1, 'B550');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@mainboard, 'MSI MAG B550 토마호크 화이트', 'MSI', 208000, NULL, NULL);
INSERT INTO main_boards (module_id, socket, form_factor, memory_spec, memory_slots, max_memory_gb, has_video_output, chipset) VALUES (LAST_INSERT_ID(), 'AM4', 'ATX', 'DDR4', 4, 128, 1, 'B550');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@mainboard, 'MSI MAG B550 토마호크 (병행수입)', 'MSI', 185000, NULL, NULL);
INSERT INTO main_boards (module_id, socket, form_factor, memory_spec, memory_slots, max_memory_gb, has_video_output, chipset) VALUES (LAST_INSERT_ID(), 'AM4', 'ATX', 'DDR4', 4, 128, 1, 'B550');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@mainboard, 'GIGABYTE B550M DS3H 화이트', 'GIGABYTE', 123000, NULL, NULL);
INSERT INTO main_boards (module_id, socket, form_factor, memory_spec, memory_slots, max_memory_gb, has_video_output, chipset) VALUES (LAST_INSERT_ID(), 'AM4', 'M-ATX', 'DDR4', 4, 128, 1, 'B550');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@mainboard, 'GIGABYTE B550M DS3H (병행수입)', 'GIGABYTE', 114000, NULL, NULL);
INSERT INTO main_boards (module_id, socket, form_factor, memory_spec, memory_slots, max_memory_gb, has_video_output, chipset) VALUES (LAST_INSERT_ID(), 'AM4', 'M-ATX', 'DDR4', 4, 128, 1, 'B550');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@mainboard, 'GIGABYTE B550 AORUS ELITE V2 화이트', 'GIGABYTE', 178000, NULL, NULL);
INSERT INTO main_boards (module_id, socket, form_factor, memory_spec, memory_slots, max_memory_gb, has_video_output, chipset) VALUES (LAST_INSERT_ID(), 'AM4', 'ATX', 'DDR4', 4, 128, 1, 'B550');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@mainboard, 'GIGABYTE B550 AORUS ELITE V2 (병행수입)', 'GIGABYTE', 158000, NULL, NULL);
INSERT INTO main_boards (module_id, socket, form_factor, memory_spec, memory_slots, max_memory_gb, has_video_output, chipset) VALUES (LAST_INSERT_ID(), 'AM4', 'ATX', 'DDR4', 4, 128, 1, 'B550');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@mainboard, 'ASRock B550M Pro4 (병행수입)', 'ASRock', 123000, NULL, NULL);
INSERT INTO main_boards (module_id, socket, form_factor, memory_spec, memory_slots, max_memory_gb, has_video_output, chipset) VALUES (LAST_INSERT_ID(), 'AM4', 'M-ATX', 'DDR4', 4, 128, 1, 'B550');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@mainboard, 'ASRock B550 Phantom Gaming-ITX/ax 화이트', 'ASRock', 248000, NULL, NULL);
INSERT INTO main_boards (module_id, socket, form_factor, memory_spec, memory_slots, max_memory_gb, has_video_output, chipset) VALUES (LAST_INSERT_ID(), 'AM4', 'Mini-ITX', 'DDR4', 2, 64, 1, 'B550');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@mainboard, 'MSI B450M 박격포 MAX WIFI', 'MSI', 124000, NULL, NULL);
INSERT INTO main_boards (module_id, socket, form_factor, memory_spec, memory_slots, max_memory_gb, has_video_output, chipset) VALUES (LAST_INSERT_ID(), 'AM4', 'M-ATX', 'DDR4', 4, 128, 1, 'B450');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@mainboard, 'GIGABYTE B450M DS3H V2 AX', 'GIGABYTE', 124000, NULL, NULL);
INSERT INTO main_boards (module_id, socket, form_factor, memory_spec, memory_slots, max_memory_gb, has_video_output, chipset) VALUES (LAST_INSERT_ID(), 'AM4', 'M-ATX', 'DDR4', 2, 64, 1, 'B450');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@mainboard, 'ASUS PRIME A520M-E WIFI', 'ASUS', 119000, NULL, NULL);
INSERT INTO main_boards (module_id, socket, form_factor, memory_spec, memory_slots, max_memory_gb, has_video_output, chipset) VALUES (LAST_INSERT_ID(), 'AM4', 'M-ATX', 'DDR4', 2, 64, 1, 'A520');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@mainboard, 'ASUS PRIME A520M-E (병행수입)', 'ASUS', 73000, NULL, NULL);
INSERT INTO main_boards (module_id, socket, form_factor, memory_spec, memory_slots, max_memory_gb, has_video_output, chipset) VALUES (LAST_INSERT_ID(), 'AM4', 'M-ATX', 'DDR4', 2, 64, 1, 'A520');


-- RAM (capacity 는 패키지 전체 용량 GB, clock 단위: MT/s) — 판매 변형
INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ram, '삼성전자 DDR4-3200 16GB (병행수입)', '삼성전자', 42000, 25600, NULL);
INSERT INTO rams (module_id, memory_spec, capacity, clock, package_count) VALUES (LAST_INSERT_ID(), 'DDR4', 16, 3200, 1);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ram, '삼성전자 DDR4-3200 16GB (벌크)', '삼성전자', 42000, 25600, NULL);
INSERT INTO rams (module_id, memory_spec, capacity, clock, package_count) VALUES (LAST_INSERT_ID(), 'DDR4', 16, 3200, 1);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ram, '삼성전자 DDR5-5600 16GB (병행수입)', '삼성전자', 59000, 44800, NULL);
INSERT INTO rams (module_id, memory_spec, capacity, clock, package_count) VALUES (LAST_INSERT_ID(), 'DDR5', 16, 5600, 1);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ram, 'SK하이닉스 DDR5-5600 32GB (병행수입)', 'SK하이닉스', 116000, 44800, NULL);
INSERT INTO rams (module_id, memory_spec, capacity, clock, package_count) VALUES (LAST_INSERT_ID(), 'DDR5', 32, 5600, 1);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ram, 'SK하이닉스 DDR5-5600 32GB (벌크)', 'SK하이닉스', 116000, 44800, NULL);
INSERT INTO rams (module_id, memory_spec, capacity, clock, package_count) VALUES (LAST_INSERT_ID(), 'DDR5', 32, 5600, 1);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ram, 'Corsair Vengeance LPX DDR4-3200 CL16 32GB(16Gx2) 화이트', 'Corsair', 99000, 51200, NULL);
INSERT INTO rams (module_id, memory_spec, capacity, clock, package_count) VALUES (LAST_INSERT_ID(), 'DDR4', 32, 3200, 2);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ram, 'Corsair Vengeance LPX DDR4-3200 CL16 32GB(16Gx2) (벌크)', 'Corsair', 86000, 51200, NULL);
INSERT INTO rams (module_id, memory_spec, capacity, clock, package_count) VALUES (LAST_INSERT_ID(), 'DDR4', 32, 3200, 2);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ram, 'TeamGroup T-Force Delta RGB DDR5-6000 CL30 32GB(16Gx2) (병행수입)', 'TeamGroup', 146000, 96000, NULL);
INSERT INTO rams (module_id, memory_spec, capacity, clock, package_count) VALUES (LAST_INSERT_ID(), 'DDR5', 32, 6000, 2);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ram, 'G.SKILL Trident Z5 Neo DDR5-6000 CL30 64GB(32Gx2) (병행수입)', 'G.SKILL', 292000, 96000, NULL);
INSERT INTO rams (module_id, memory_spec, capacity, clock, package_count) VALUES (LAST_INSERT_ID(), 'DDR5', 64, 6000, 2);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ram, 'G.SKILL Trident Z5 Neo DDR5-6000 CL30 64GB(32Gx2) (벌크)', 'G.SKILL', 294000, 96000, NULL);
INSERT INTO rams (module_id, memory_spec, capacity, clock, package_count) VALUES (LAST_INSERT_ID(), 'DDR5', 64, 6000, 2);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ram, '삼성전자 DDR4-3200 8GB (병행수입)', '삼성전자', 27000, 25600, NULL);
INSERT INTO rams (module_id, memory_spec, capacity, clock, package_count) VALUES (LAST_INSERT_ID(), 'DDR4', 8, 3200, 1);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ram, '삼성전자 DDR4-3200 32GB (병행수입)', '삼성전자', 86000, 25600, NULL);
INSERT INTO rams (module_id, memory_spec, capacity, clock, package_count) VALUES (LAST_INSERT_ID(), 'DDR4', 32, 3200, 1);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ram, '삼성전자 DDR5-5600 8GB (병행수입)', '삼성전자', 38000, 44800, NULL);
INSERT INTO rams (module_id, memory_spec, capacity, clock, package_count) VALUES (LAST_INSERT_ID(), 'DDR5', 8, 5600, 1);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ram, '삼성전자 DDR5-5600 32GB (벌크)', '삼성전자', 123000, 44800, NULL);
INSERT INTO rams (module_id, memory_spec, capacity, clock, package_count) VALUES (LAST_INSERT_ID(), 'DDR5', 32, 5600, 1);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ram, 'SK하이닉스 DDR5-5600 16GB (병행수입)', 'SK하이닉스', 64000, 44800, NULL);
INSERT INTO rams (module_id, memory_spec, capacity, clock, package_count) VALUES (LAST_INSERT_ID(), 'DDR5', 16, 5600, 1);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ram, 'SK하이닉스 DDR5-5600 16GB (벌크)', 'SK하이닉스', 64000, 44800, NULL);
INSERT INTO rams (module_id, memory_spec, capacity, clock, package_count) VALUES (LAST_INSERT_ID(), 'DDR5', 16, 5600, 1);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ram, 'SK하이닉스 DDR5-5600 8GB (벌크)', 'SK하이닉스', 36000, 44800, NULL);
INSERT INTO rams (module_id, memory_spec, capacity, clock, package_count) VALUES (LAST_INSERT_ID(), 'DDR5', 8, 5600, 1);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ram, 'Corsair Vengeance LPX DDR4-3200 CL16 16GB(8Gx2) 화이트', 'Corsair', 58000, 51200, NULL);
INSERT INTO rams (module_id, memory_spec, capacity, clock, package_count) VALUES (LAST_INSERT_ID(), 'DDR4', 16, 3200, 2);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ram, 'Corsair Vengeance LPX DDR4-3200 CL16 64GB(32Gx2) 화이트', 'Corsair', 208000, 51200, NULL);
INSERT INTO rams (module_id, memory_spec, capacity, clock, package_count) VALUES (LAST_INSERT_ID(), 'DDR4', 64, 3200, 2);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ram, 'Corsair Vengeance LPX DDR4-3200 CL16 64GB(16Gx4) 화이트', 'Corsair', 204000, 51200, NULL);
INSERT INTO rams (module_id, memory_spec, capacity, clock, package_count) VALUES (LAST_INSERT_ID(), 'DDR4', 64, 3200, 4);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ram, 'Corsair Vengeance LPX DDR4-3200 CL16 128GB(32Gx4) (벌크)', 'Corsair', 363000, 51200, NULL);
INSERT INTO rams (module_id, memory_spec, capacity, clock, package_count) VALUES (LAST_INSERT_ID(), 'DDR4', 128, 3200, 4);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ram, 'Corsair Vengeance LPX DDR4-3600 CL18 32GB(16Gx2) (벌크)', 'Corsair', 104000, 57600, NULL);
INSERT INTO rams (module_id, memory_spec, capacity, clock, package_count) VALUES (LAST_INSERT_ID(), 'DDR4', 32, 3600, 2);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ram, 'Corsair Vengeance LPX DDR4-3600 CL18 16GB(8Gx2) 화이트', 'Corsair', 63000, 57600, NULL);
INSERT INTO rams (module_id, memory_spec, capacity, clock, package_count) VALUES (LAST_INSERT_ID(), 'DDR4', 16, 3600, 2);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ram, 'Corsair Vengeance LPX DDR4-3600 CL18 16GB(8Gx2) (병행수입)', 'Corsair', 57000, 57600, NULL);
INSERT INTO rams (module_id, memory_spec, capacity, clock, package_count) VALUES (LAST_INSERT_ID(), 'DDR4', 16, 3600, 2);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ram, 'Corsair Vengeance LPX DDR4-3600 CL18 16GB(8Gx2) (벌크)', 'Corsair', 54000, 57600, NULL);
INSERT INTO rams (module_id, memory_spec, capacity, clock, package_count) VALUES (LAST_INSERT_ID(), 'DDR4', 16, 3600, 2);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ram, 'Corsair Vengeance LPX DDR4-3600 CL18 64GB(32Gx2) 화이트', 'Corsair', 227000, 57600, NULL);
INSERT INTO rams (module_id, memory_spec, capacity, clock, package_count) VALUES (LAST_INSERT_ID(), 'DDR4', 64, 3600, 2);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ram, 'Corsair Vengeance LPX DDR4-3600 CL18 64GB(32Gx2) (병행수입)', 'Corsair', 202000, 57600, NULL);
INSERT INTO rams (module_id, memory_spec, capacity, clock, package_count) VALUES (LAST_INSERT_ID(), 'DDR4', 64, 3600, 2);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ram, 'Corsair Vengeance LPX DDR4-3600 CL18 64GB(32Gx2) (벌크)', 'Corsair', 194000, 57600, NULL);
INSERT INTO rams (module_id, memory_spec, capacity, clock, package_count) VALUES (LAST_INSERT_ID(), 'DDR4', 64, 3600, 2);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ram, 'Corsair Vengeance LPX DDR4-3600 CL18 64GB(16Gx4) 화이트', 'Corsair', 228000, 57600, NULL);
INSERT INTO rams (module_id, memory_spec, capacity, clock, package_count) VALUES (LAST_INSERT_ID(), 'DDR4', 64, 3600, 4);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ram, 'Corsair Vengeance LPX DDR4-3600 CL18 64GB(16Gx4) (병행수입)', 'Corsair', 200000, 57600, NULL);
INSERT INTO rams (module_id, memory_spec, capacity, clock, package_count) VALUES (LAST_INSERT_ID(), 'DDR4', 64, 3600, 4);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ram, 'Corsair Vengeance LPX DDR4-3600 CL18 64GB(16Gx4) (벌크)', 'Corsair', 192000, 57600, NULL);
INSERT INTO rams (module_id, memory_spec, capacity, clock, package_count) VALUES (LAST_INSERT_ID(), 'DDR4', 64, 3600, 4);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ram, 'Corsair Vengeance LPX DDR4-3600 CL18 128GB(32Gx4) 화이트', 'Corsair', 440000, 57600, NULL);
INSERT INTO rams (module_id, memory_spec, capacity, clock, package_count) VALUES (LAST_INSERT_ID(), 'DDR4', 128, 3600, 4);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ram, 'TeamGroup T-Force Delta RGB DDR5-6000 CL30 64GB(32Gx2) 화이트', 'TeamGroup', 327000, 96000, NULL);
INSERT INTO rams (module_id, memory_spec, capacity, clock, package_count) VALUES (LAST_INSERT_ID(), 'DDR5', 64, 6000, 2);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ram, 'TeamGroup T-Force Delta RGB DDR5-6000 CL30 48GB(24Gx2) (병행수입)', 'TeamGroup', 220000, 96000, NULL);
INSERT INTO rams (module_id, memory_spec, capacity, clock, package_count) VALUES (LAST_INSERT_ID(), 'DDR5', 48, 6000, 2);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ram, 'TeamGroup T-Force Delta RGB DDR5-6400 CL32 32GB(16Gx2) 화이트', 'TeamGroup', 179000, 102400, NULL);
INSERT INTO rams (module_id, memory_spec, capacity, clock, package_count) VALUES (LAST_INSERT_ID(), 'DDR5', 32, 6400, 2);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ram, 'TeamGroup T-Force Delta RGB DDR5-6400 CL32 64GB(32Gx2) (병행수입)', 'TeamGroup', 302000, 102400, NULL);
INSERT INTO rams (module_id, memory_spec, capacity, clock, package_count) VALUES (LAST_INSERT_ID(), 'DDR5', 64, 6400, 2);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ram, 'TeamGroup T-Force Delta RGB DDR5-6400 CL32 64GB(32Gx2) (벌크)', 'TeamGroup', 304000, 102400, NULL);
INSERT INTO rams (module_id, memory_spec, capacity, clock, package_count) VALUES (LAST_INSERT_ID(), 'DDR5', 64, 6400, 2);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ram, 'TeamGroup T-Force Delta RGB DDR5-6400 CL32 48GB(24Gx2) 화이트', 'TeamGroup', 263000, 102400, NULL);
INSERT INTO rams (module_id, memory_spec, capacity, clock, package_count) VALUES (LAST_INSERT_ID(), 'DDR5', 48, 6400, 2);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ram, 'TeamGroup T-Force Delta RGB DDR5-6400 CL32 48GB(24Gx2) (병행수입)', 'TeamGroup', 237000, 102400, NULL);
INSERT INTO rams (module_id, memory_spec, capacity, clock, package_count) VALUES (LAST_INSERT_ID(), 'DDR5', 48, 6400, 2);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ram, 'G.SKILL Trident Z5 Neo DDR5-6000 CL30 32GB(16Gx2) 화이트', 'G.SKILL', 182000, 96000, NULL);
INSERT INTO rams (module_id, memory_spec, capacity, clock, package_count) VALUES (LAST_INSERT_ID(), 'DDR5', 32, 6000, 2);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ram, 'G.SKILL Trident Z5 Neo DDR5-6000 CL30 32GB(16Gx2) (병행수입)', 'G.SKILL', 159000, 96000, NULL);
INSERT INTO rams (module_id, memory_spec, capacity, clock, package_count) VALUES (LAST_INSERT_ID(), 'DDR5', 32, 6000, 2);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ram, 'G.SKILL Trident Z5 Neo DDR5-6000 CL30 32GB(16Gx2) (벌크)', 'G.SKILL', 162000, 96000, NULL);
INSERT INTO rams (module_id, memory_spec, capacity, clock, package_count) VALUES (LAST_INSERT_ID(), 'DDR5', 32, 6000, 2);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ram, 'G.SKILL Trident Z5 Neo DDR5-6000 CL30 96GB(48Gx2) 화이트', 'G.SKILL', 530000, 96000, NULL);
INSERT INTO rams (module_id, memory_spec, capacity, clock, package_count) VALUES (LAST_INSERT_ID(), 'DDR5', 96, 6000, 2);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ram, 'G.SKILL Trident Z5 Neo DDR5-6000 CL30 96GB(48Gx2) (벌크)', 'G.SKILL', 458000, 96000, NULL);
INSERT INTO rams (module_id, memory_spec, capacity, clock, package_count) VALUES (LAST_INSERT_ID(), 'DDR5', 96, 6000, 2);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ram, 'G.SKILL Trident Z5 Neo DDR5-6400 CL32 64GB(32Gx2) 화이트', 'G.SKILL', 377000, 102400, NULL);
INSERT INTO rams (module_id, memory_spec, capacity, clock, package_count) VALUES (LAST_INSERT_ID(), 'DDR5', 64, 6400, 2);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ram, 'G.SKILL Trident Z5 Neo DDR5-6400 CL32 64GB(32Gx2) (병행수입)', 'G.SKILL', 334000, 102400, NULL);
INSERT INTO rams (module_id, memory_spec, capacity, clock, package_count) VALUES (LAST_INSERT_ID(), 'DDR5', 64, 6400, 2);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ram, 'G.SKILL Trident Z5 Neo DDR5-6400 CL32 32GB(16Gx2) 화이트', 'G.SKILL', 191000, 102400, NULL);
INSERT INTO rams (module_id, memory_spec, capacity, clock, package_count) VALUES (LAST_INSERT_ID(), 'DDR5', 32, 6400, 2);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ram, 'G.SKILL Trident Z5 Neo DDR5-6400 CL32 32GB(16Gx2) (병행수입)', 'G.SKILL', 167000, 102400, NULL);
INSERT INTO rams (module_id, memory_spec, capacity, clock, package_count) VALUES (LAST_INSERT_ID(), 'DDR5', 32, 6400, 2);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ram, 'G.SKILL Trident Z5 Neo DDR5-6400 CL32 96GB(48Gx2) (병행수입)', 'G.SKILL', 487000, 102400, NULL);
INSERT INTO rams (module_id, memory_spec, capacity, clock, package_count) VALUES (LAST_INSERT_ID(), 'DDR5', 96, 6400, 2);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ram, '삼성전자 DDR5-4800 16GB (벌크)', '삼성전자', 56000, 38400, NULL);
INSERT INTO rams (module_id, memory_spec, capacity, clock, package_count) VALUES (LAST_INSERT_ID(), 'DDR5', 16, 4800, 1);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ram, '삼성전자 DDR5-4800 32GB (병행수입)', '삼성전자', 103000, 38400, NULL);
INSERT INTO rams (module_id, memory_spec, capacity, clock, package_count) VALUES (LAST_INSERT_ID(), 'DDR5', 32, 4800, 1);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ram, '삼성전자 DDR4-2666 8GB (벌크)', '삼성전자', 25000, 21328, NULL);
INSERT INTO rams (module_id, memory_spec, capacity, clock, package_count) VALUES (LAST_INSERT_ID(), 'DDR4', 8, 2666, 1);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ram, '삼성전자 DDR4-2666 16GB (벌크)', '삼성전자', 43000, 21328, NULL);
INSERT INTO rams (module_id, memory_spec, capacity, clock, package_count) VALUES (LAST_INSERT_ID(), 'DDR4', 16, 2666, 1);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ram, 'SK하이닉스 DDR4-3200 8GB (병행수입)', 'SK하이닉스', 27000, 25600, NULL);
INSERT INTO rams (module_id, memory_spec, capacity, clock, package_count) VALUES (LAST_INSERT_ID(), 'DDR4', 8, 3200, 1);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ram, 'SK하이닉스 DDR4-3200 8GB (벌크)', 'SK하이닉스', 26000, 25600, NULL);
INSERT INTO rams (module_id, memory_spec, capacity, clock, package_count) VALUES (LAST_INSERT_ID(), 'DDR4', 8, 3200, 1);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ram, 'SK하이닉스 DDR4-3200 16GB (병행수입)', 'SK하이닉스', 47000, 25600, NULL);
INSERT INTO rams (module_id, memory_spec, capacity, clock, package_count) VALUES (LAST_INSERT_ID(), 'DDR4', 16, 3200, 1);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ram, 'SK하이닉스 DDR4-3200 16GB (벌크)', 'SK하이닉스', 45000, 25600, NULL);
INSERT INTO rams (module_id, memory_spec, capacity, clock, package_count) VALUES (LAST_INSERT_ID(), 'DDR4', 16, 3200, 1);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ram, 'SK하이닉스 DDR4-3200 32GB (병행수입)', 'SK하이닉스', 84000, 25600, NULL);
INSERT INTO rams (module_id, memory_spec, capacity, clock, package_count) VALUES (LAST_INSERT_ID(), 'DDR4', 32, 3200, 1);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ram, '마이크론 Crucial DDR5-5600 16GB (벌크)', '마이크론', 66000, 44800, NULL);
INSERT INTO rams (module_id, memory_spec, capacity, clock, package_count) VALUES (LAST_INSERT_ID(), 'DDR5', 16, 5600, 1);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ram, '마이크론 Crucial DDR5-5600 32GB (병행수입)', '마이크론', 123000, 44800, NULL);
INSERT INTO rams (module_id, memory_spec, capacity, clock, package_count) VALUES (LAST_INSERT_ID(), 'DDR5', 32, 5600, 1);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ram, '마이크론 Crucial DDR5-5600 32GB (벌크)', '마이크론', 122000, 44800, NULL);
INSERT INTO rams (module_id, memory_spec, capacity, clock, package_count) VALUES (LAST_INSERT_ID(), 'DDR5', 32, 5600, 1);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ram, '마이크론 Crucial DDR5-5600 48GB (벌크)', '마이크론', 181000, 44800, NULL);
INSERT INTO rams (module_id, memory_spec, capacity, clock, package_count) VALUES (LAST_INSERT_ID(), 'DDR5', 48, 5600, 1);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ram, '마이크론 Crucial DDR5-4800 16GB (벌크)', '마이크론', 59000, 38400, NULL);
INSERT INTO rams (module_id, memory_spec, capacity, clock, package_count) VALUES (LAST_INSERT_ID(), 'DDR5', 16, 4800, 1);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ram, '마이크론 Crucial DDR5-4800 32GB (병행수입)', '마이크론', 109000, 38400, NULL);
INSERT INTO rams (module_id, memory_spec, capacity, clock, package_count) VALUES (LAST_INSERT_ID(), 'DDR5', 32, 4800, 1);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ram, '마이크론 Crucial DDR5-4800 32GB (벌크)', '마이크론', 111000, 38400, NULL);
INSERT INTO rams (module_id, memory_spec, capacity, clock, package_count) VALUES (LAST_INSERT_ID(), 'DDR5', 32, 4800, 1);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ram, '마이크론 Crucial DDR5-4800 48GB (벌크)', '마이크론', 160000, 38400, NULL);
INSERT INTO rams (module_id, memory_spec, capacity, clock, package_count) VALUES (LAST_INSERT_ID(), 'DDR5', 48, 4800, 1);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ram, '마이크론 Crucial DDR4-3200 8GB (병행수입)', '마이크론', 26000, 25600, NULL);
INSERT INTO rams (module_id, memory_spec, capacity, clock, package_count) VALUES (LAST_INSERT_ID(), 'DDR4', 8, 3200, 1);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ram, '마이크론 Crucial DDR4-3200 16GB (병행수입)', '마이크론', 47000, 25600, NULL);
INSERT INTO rams (module_id, memory_spec, capacity, clock, package_count) VALUES (LAST_INSERT_ID(), 'DDR4', 16, 3200, 1);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ram, '마이크론 Crucial DDR4-3200 16GB (벌크)', '마이크론', 46000, 25600, NULL);
INSERT INTO rams (module_id, memory_spec, capacity, clock, package_count) VALUES (LAST_INSERT_ID(), 'DDR4', 16, 3200, 1);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ram, '마이크론 Crucial DDR4-3200 32GB (병행수입)', '마이크론', 84000, 25600, NULL);
INSERT INTO rams (module_id, memory_spec, capacity, clock, package_count) VALUES (LAST_INSERT_ID(), 'DDR4', 32, 3200, 1);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ram, 'G.SKILL Trident Z5 RGB DDR5-6000 CL30 32GB(16Gx2) (병행수입)', 'G.SKILL', 166000, 96000, NULL);
INSERT INTO rams (module_id, memory_spec, capacity, clock, package_count) VALUES (LAST_INSERT_ID(), 'DDR5', 32, 6000, 2);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ram, 'G.SKILL Trident Z5 RGB DDR5-6000 CL30 48GB(24Gx2) (병행수입)', 'G.SKILL', 254000, 96000, NULL);
INSERT INTO rams (module_id, memory_spec, capacity, clock, package_count) VALUES (LAST_INSERT_ID(), 'DDR5', 48, 6000, 2);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ram, 'G.SKILL Trident Z5 RGB DDR5-6000 CL30 64GB(32Gx2) (벌크)', 'G.SKILL', 325000, 96000, NULL);
INSERT INTO rams (module_id, memory_spec, capacity, clock, package_count) VALUES (LAST_INSERT_ID(), 'DDR5', 64, 6000, 2);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ram, 'G.SKILL Trident Z5 RGB DDR5-6400 CL32 32GB(16Gx2) 화이트', 'G.SKILL', 200000, 102400, NULL);
INSERT INTO rams (module_id, memory_spec, capacity, clock, package_count) VALUES (LAST_INSERT_ID(), 'DDR5', 32, 6400, 2);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ram, 'G.SKILL Trident Z5 RGB DDR5-6400 CL32 32GB(16Gx2) (병행수입)', 'G.SKILL', 181000, 102400, NULL);
INSERT INTO rams (module_id, memory_spec, capacity, clock, package_count) VALUES (LAST_INSERT_ID(), 'DDR5', 32, 6400, 2);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ram, 'G.SKILL Trident Z5 RGB DDR5-6400 CL32 48GB(24Gx2) (병행수입)', 'G.SKILL', 258000, 102400, NULL);
INSERT INTO rams (module_id, memory_spec, capacity, clock, package_count) VALUES (LAST_INSERT_ID(), 'DDR5', 48, 6400, 2);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ram, 'G.SKILL Trident Z5 RGB DDR5-6400 CL32 64GB(32Gx2) 화이트', 'G.SKILL', 388000, 102400, NULL);
INSERT INTO rams (module_id, memory_spec, capacity, clock, package_count) VALUES (LAST_INSERT_ID(), 'DDR5', 64, 6400, 2);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ram, 'G.SKILL Trident Z5 RGB DDR5-6400 CL32 64GB(32Gx2) (병행수입)', 'G.SKILL', 346000, 102400, NULL);
INSERT INTO rams (module_id, memory_spec, capacity, clock, package_count) VALUES (LAST_INSERT_ID(), 'DDR5', 64, 6400, 2);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ram, 'G.SKILL Trident Z5 RGB DDR5-6400 CL32 64GB(32Gx2) (벌크)', 'G.SKILL', 339000, 102400, NULL);
INSERT INTO rams (module_id, memory_spec, capacity, clock, package_count) VALUES (LAST_INSERT_ID(), 'DDR5', 64, 6400, 2);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ram, 'G.SKILL Trident Z5 RGB DDR5-7200 CL34 32GB(16Gx2) (벌크)', 'G.SKILL', 187000, 115200, NULL);
INSERT INTO rams (module_id, memory_spec, capacity, clock, package_count) VALUES (LAST_INSERT_ID(), 'DDR5', 32, 7200, 2);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ram, 'G.SKILL Trident Z5 RGB DDR5-7200 CL34 48GB(24Gx2) (병행수입)', 'G.SKILL', 283000, 115200, NULL);
INSERT INTO rams (module_id, memory_spec, capacity, clock, package_count) VALUES (LAST_INSERT_ID(), 'DDR5', 48, 7200, 2);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ram, 'G.SKILL Trident Z5 RGB DDR5-7200 CL34 48GB(24Gx2) (벌크)', 'G.SKILL', 287000, 115200, NULL);
INSERT INTO rams (module_id, memory_spec, capacity, clock, package_count) VALUES (LAST_INSERT_ID(), 'DDR5', 48, 7200, 2);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ram, 'G.SKILL Trident Z5 RGB DDR5-7200 CL34 64GB(32Gx2) 화이트', 'G.SKILL', 428000, 115200, NULL);
INSERT INTO rams (module_id, memory_spec, capacity, clock, package_count) VALUES (LAST_INSERT_ID(), 'DDR5', 64, 7200, 2);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ram, 'G.SKILL Flare X5 DDR5-6000 CL30 32GB(16Gx2) (병행수입)', 'G.SKILL', 157000, 96000, NULL);
INSERT INTO rams (module_id, memory_spec, capacity, clock, package_count) VALUES (LAST_INSERT_ID(), 'DDR5', 32, 6000, 2);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ram, 'G.SKILL Flare X5 DDR5-6000 CL30 64GB(32Gx2) (병행수입)', 'G.SKILL', 304000, 96000, NULL);
INSERT INTO rams (module_id, memory_spec, capacity, clock, package_count) VALUES (LAST_INSERT_ID(), 'DDR5', 64, 6000, 2);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ram, 'G.SKILL Flare X5 DDR5-6000 CL30 64GB(32Gx2) (벌크)', 'G.SKILL', 298000, 96000, NULL);
INSERT INTO rams (module_id, memory_spec, capacity, clock, package_count) VALUES (LAST_INSERT_ID(), 'DDR5', 64, 6000, 2);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ram, 'G.SKILL Ripjaws S5 DDR5-5600 CL28 32GB(16Gx2) 화이트', 'G.SKILL', 158000, 89600, NULL);
INSERT INTO rams (module_id, memory_spec, capacity, clock, package_count) VALUES (LAST_INSERT_ID(), 'DDR5', 32, 5600, 2);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ram, 'G.SKILL Ripjaws S5 DDR5-5600 CL28 32GB(16Gx2) (병행수입)', 'G.SKILL', 146000, 89600, NULL);
INSERT INTO rams (module_id, memory_spec, capacity, clock, package_count) VALUES (LAST_INSERT_ID(), 'DDR5', 32, 5600, 2);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ram, 'G.SKILL Ripjaws S5 DDR5-5600 CL28 32GB(16Gx2) (벌크)', 'G.SKILL', 136000, 89600, NULL);
INSERT INTO rams (module_id, memory_spec, capacity, clock, package_count) VALUES (LAST_INSERT_ID(), 'DDR5', 32, 5600, 2);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ram, 'G.SKILL Ripjaws S5 DDR5-5600 CL28 64GB(32Gx2) (벌크)', 'G.SKILL', 272000, 89600, NULL);
INSERT INTO rams (module_id, memory_spec, capacity, clock, package_count) VALUES (LAST_INSERT_ID(), 'DDR5', 64, 5600, 2);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ram, 'G.SKILL Ripjaws S5 DDR5-5600 CL28 96GB(48Gx2) 화이트', 'G.SKILL', 462000, 89600, NULL);
INSERT INTO rams (module_id, memory_spec, capacity, clock, package_count) VALUES (LAST_INSERT_ID(), 'DDR5', 96, 5600, 2);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ram, 'G.SKILL Ripjaws S5 DDR5-5600 CL28 96GB(48Gx2) (병행수입)', 'G.SKILL', 416000, 89600, NULL);
INSERT INTO rams (module_id, memory_spec, capacity, clock, package_count) VALUES (LAST_INSERT_ID(), 'DDR5', 96, 5600, 2);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ram, 'G.SKILL Ripjaws S5 DDR5-5600 CL28 64GB(16Gx4) 화이트', 'G.SKILL', 315000, 89600, NULL);
INSERT INTO rams (module_id, memory_spec, capacity, clock, package_count) VALUES (LAST_INSERT_ID(), 'DDR5', 64, 5600, 4);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ram, 'G.SKILL Ripjaws S5 DDR5-5600 CL28 64GB(16Gx4) (병행수입)', 'G.SKILL', 284000, 89600, NULL);
INSERT INTO rams (module_id, memory_spec, capacity, clock, package_count) VALUES (LAST_INSERT_ID(), 'DDR5', 64, 5600, 4);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ram, 'G.SKILL Ripjaws S5 DDR5-5600 CL28 128GB(32Gx4) (병행수입)', 'G.SKILL', 552000, 89600, NULL);
INSERT INTO rams (module_id, memory_spec, capacity, clock, package_count) VALUES (LAST_INSERT_ID(), 'DDR5', 128, 5600, 4);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ram, 'G.SKILL Ripjaws S5 DDR5-6000 CL30 32GB(16Gx2) (벌크)', 'G.SKILL', 146000, 96000, NULL);
INSERT INTO rams (module_id, memory_spec, capacity, clock, package_count) VALUES (LAST_INSERT_ID(), 'DDR5', 32, 6000, 2);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ram, 'G.SKILL Ripjaws S5 DDR5-6000 CL30 64GB(32Gx2) 화이트', 'G.SKILL', 330000, 96000, NULL);
INSERT INTO rams (module_id, memory_spec, capacity, clock, package_count) VALUES (LAST_INSERT_ID(), 'DDR5', 64, 6000, 2);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ram, 'G.SKILL Ripjaws S5 DDR5-6000 CL30 96GB(48Gx2) 화이트', 'G.SKILL', 482000, 96000, NULL);
INSERT INTO rams (module_id, memory_spec, capacity, clock, package_count) VALUES (LAST_INSERT_ID(), 'DDR5', 96, 6000, 2);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ram, 'G.SKILL Ripjaws S5 DDR5-6000 CL30 96GB(48Gx2) (병행수입)', 'G.SKILL', 431000, 96000, NULL);
INSERT INTO rams (module_id, memory_spec, capacity, clock, package_count) VALUES (LAST_INSERT_ID(), 'DDR5', 96, 6000, 2);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ram, 'G.SKILL Ripjaws S5 DDR5-6000 CL30 96GB(48Gx2) (벌크)', 'G.SKILL', 420000, 96000, NULL);
INSERT INTO rams (module_id, memory_spec, capacity, clock, package_count) VALUES (LAST_INSERT_ID(), 'DDR5', 96, 6000, 2);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ram, 'G.SKILL Ripjaws S5 DDR5-6000 CL30 64GB(16Gx4) 화이트', 'G.SKILL', 329000, 96000, NULL);
INSERT INTO rams (module_id, memory_spec, capacity, clock, package_count) VALUES (LAST_INSERT_ID(), 'DDR5', 64, 6000, 4);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ram, 'G.SKILL Ripjaws S5 DDR5-6000 CL30 128GB(32Gx4) (벌크)', 'G.SKILL', 581000, 96000, NULL);
INSERT INTO rams (module_id, memory_spec, capacity, clock, package_count) VALUES (LAST_INSERT_ID(), 'DDR5', 128, 6000, 4);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ram, 'Corsair Vengeance DDR5-5600 CL36 32GB(16Gx2) (병행수입)', 'Corsair', 146000, 89600, NULL);
INSERT INTO rams (module_id, memory_spec, capacity, clock, package_count) VALUES (LAST_INSERT_ID(), 'DDR5', 32, 5600, 2);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ram, 'Corsair Vengeance DDR5-5600 CL36 32GB(16Gx2) (벌크)', 'Corsair', 142000, 89600, NULL);
INSERT INTO rams (module_id, memory_spec, capacity, clock, package_count) VALUES (LAST_INSERT_ID(), 'DDR5', 32, 5600, 2);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ram, 'Corsair Vengeance DDR5-5600 CL36 64GB(32Gx2) 화이트', 'Corsair', 323000, 89600, NULL);
INSERT INTO rams (module_id, memory_spec, capacity, clock, package_count) VALUES (LAST_INSERT_ID(), 'DDR5', 64, 5600, 2);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ram, 'Corsair Vengeance DDR5-5600 CL36 64GB(32Gx2) (병행수입)', 'Corsair', 288000, 89600, NULL);
INSERT INTO rams (module_id, memory_spec, capacity, clock, package_count) VALUES (LAST_INSERT_ID(), 'DDR5', 64, 5600, 2);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ram, 'Corsair Vengeance DDR5-5600 CL36 96GB(48Gx2) 화이트', 'Corsair', 483000, 89600, NULL);
INSERT INTO rams (module_id, memory_spec, capacity, clock, package_count) VALUES (LAST_INSERT_ID(), 'DDR5', 96, 5600, 2);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ram, 'Corsair Vengeance DDR5-5600 CL36 96GB(48Gx2) (벌크)', 'Corsair', 431000, 89600, NULL);
INSERT INTO rams (module_id, memory_spec, capacity, clock, package_count) VALUES (LAST_INSERT_ID(), 'DDR5', 96, 5600, 2);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ram, 'Corsair Vengeance DDR5-5600 CL36 64GB(16Gx4) 화이트', 'Corsair', 326000, 89600, NULL);
INSERT INTO rams (module_id, memory_spec, capacity, clock, package_count) VALUES (LAST_INSERT_ID(), 'DDR5', 64, 5600, 4);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ram, 'Corsair Vengeance DDR5-5600 CL36 128GB(32Gx4) (병행수입)', 'Corsair', 574000, 89600, NULL);
INSERT INTO rams (module_id, memory_spec, capacity, clock, package_count) VALUES (LAST_INSERT_ID(), 'DDR5', 128, 5600, 4);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ram, 'Corsair Vengeance DDR5-6000 CL30 32GB(16Gx2) 화이트', 'Corsair', 173000, 96000, NULL);
INSERT INTO rams (module_id, memory_spec, capacity, clock, package_count) VALUES (LAST_INSERT_ID(), 'DDR5', 32, 6000, 2);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ram, 'Corsair Vengeance DDR5-6000 CL30 64GB(32Gx2) 화이트', 'Corsair', 338000, 96000, NULL);
INSERT INTO rams (module_id, memory_spec, capacity, clock, package_count) VALUES (LAST_INSERT_ID(), 'DDR5', 64, 6000, 2);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ram, 'Corsair Vengeance DDR5-6000 CL30 96GB(48Gx2) 화이트', 'Corsair', 511000, 96000, NULL);
INSERT INTO rams (module_id, memory_spec, capacity, clock, package_count) VALUES (LAST_INSERT_ID(), 'DDR5', 96, 6000, 2);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ram, 'Corsair Vengeance DDR5-6000 CL30 96GB(48Gx2) (벌크)', 'Corsair', 450000, 96000, NULL);
INSERT INTO rams (module_id, memory_spec, capacity, clock, package_count) VALUES (LAST_INSERT_ID(), 'DDR5', 96, 6000, 2);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ram, 'Corsair Vengeance DDR5-6000 CL30 64GB(16Gx4) 화이트', 'Corsair', 341000, 96000, NULL);
INSERT INTO rams (module_id, memory_spec, capacity, clock, package_count) VALUES (LAST_INSERT_ID(), 'DDR5', 64, 6000, 4);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ram, 'Corsair Vengeance DDR5-6000 CL30 64GB(16Gx4) (벌크)', 'Corsair', 302000, 96000, NULL);
INSERT INTO rams (module_id, memory_spec, capacity, clock, package_count) VALUES (LAST_INSERT_ID(), 'DDR5', 64, 6000, 4);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ram, 'Corsair Vengeance DDR5-6000 CL30 128GB(32Gx4) 화이트', 'Corsair', 684000, 96000, NULL);
INSERT INTO rams (module_id, memory_spec, capacity, clock, package_count) VALUES (LAST_INSERT_ID(), 'DDR5', 128, 6000, 4);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ram, 'Corsair Vengeance DDR5-6000 CL30 128GB(32Gx4) (벌크)', 'Corsair', 600000, 96000, NULL);
INSERT INTO rams (module_id, memory_spec, capacity, clock, package_count) VALUES (LAST_INSERT_ID(), 'DDR5', 128, 6000, 4);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ram, 'Corsair Vengeance DDR5-6400 CL32 32GB(16Gx2) 화이트', 'Corsair', 184000, 102400, NULL);
INSERT INTO rams (module_id, memory_spec, capacity, clock, package_count) VALUES (LAST_INSERT_ID(), 'DDR5', 32, 6400, 2);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ram, 'Corsair Vengeance DDR5-6400 CL32 64GB(32Gx2) 화이트', 'Corsair', 365000, 102400, NULL);
INSERT INTO rams (module_id, memory_spec, capacity, clock, package_count) VALUES (LAST_INSERT_ID(), 'DDR5', 64, 6400, 2);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ram, 'Corsair Vengeance DDR5-6400 CL32 64GB(32Gx2) (병행수입)', 'Corsair', 323000, 102400, NULL);
INSERT INTO rams (module_id, memory_spec, capacity, clock, package_count) VALUES (LAST_INSERT_ID(), 'DDR5', 64, 6400, 2);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ram, 'Corsair Vengeance DDR5-6400 CL32 96GB(48Gx2) 화이트', 'Corsair', 543000, 102400, NULL);
INSERT INTO rams (module_id, memory_spec, capacity, clock, package_count) VALUES (LAST_INSERT_ID(), 'DDR5', 96, 6400, 2);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ram, 'Corsair Vengeance DDR5-6400 CL32 96GB(48Gx2) (병행수입)', 'Corsair', 491000, 102400, NULL);
INSERT INTO rams (module_id, memory_spec, capacity, clock, package_count) VALUES (LAST_INSERT_ID(), 'DDR5', 96, 6400, 2);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ram, 'Corsair Vengeance DDR5-6400 CL32 64GB(16Gx4) (병행수입)', 'Corsair', 329000, 102400, NULL);
INSERT INTO rams (module_id, memory_spec, capacity, clock, package_count) VALUES (LAST_INSERT_ID(), 'DDR5', 64, 6400, 4);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ram, 'Corsair Vengeance DDR5-6400 CL32 128GB(32Gx4) 화이트', 'Corsair', 704000, 102400, NULL);
INSERT INTO rams (module_id, memory_spec, capacity, clock, package_count) VALUES (LAST_INSERT_ID(), 'DDR5', 128, 6400, 4);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ram, 'Corsair Vengeance RGB DDR5-6000 CL30 32GB(16Gx2) 화이트', 'Corsair', 188000, 96000, NULL);
INSERT INTO rams (module_id, memory_spec, capacity, clock, package_count) VALUES (LAST_INSERT_ID(), 'DDR5', 32, 6000, 2);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ram, 'Corsair Vengeance RGB DDR5-6000 CL30 64GB(32Gx2) 화이트', 'Corsair', 373000, 96000, NULL);
INSERT INTO rams (module_id, memory_spec, capacity, clock, package_count) VALUES (LAST_INSERT_ID(), 'DDR5', 64, 6000, 2);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ram, 'TeamGroup T-Force Vulcan DDR5-5600 CL40 32GB(16Gx2) (병행수입)', 'TeamGroup', 130000, 89600, NULL);
INSERT INTO rams (module_id, memory_spec, capacity, clock, package_count) VALUES (LAST_INSERT_ID(), 'DDR5', 32, 5600, 2);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ram, 'TeamGroup T-Force Vulcan DDR5-5600 CL40 64GB(32Gx2) (벌크)', 'TeamGroup', 250000, 89600, NULL);
INSERT INTO rams (module_id, memory_spec, capacity, clock, package_count) VALUES (LAST_INSERT_ID(), 'DDR5', 64, 5600, 2);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ram, 'TeamGroup T-Force Vulcan DDR5-6000 CL30 32GB(16Gx2) (벌크)', 'TeamGroup', 132000, 96000, NULL);
INSERT INTO rams (module_id, memory_spec, capacity, clock, package_count) VALUES (LAST_INSERT_ID(), 'DDR5', 32, 6000, 2);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ram, 'TeamGroup T-Force Vulcan DDR5-6000 CL30 64GB(32Gx2) 화이트', 'TeamGroup', 296000, 96000, NULL);
INSERT INTO rams (module_id, memory_spec, capacity, clock, package_count) VALUES (LAST_INSERT_ID(), 'DDR5', 64, 6000, 2);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ram, 'TeamGroup T-Force Vulcan DDR5-6000 CL30 64GB(32Gx2) (병행수입)', 'TeamGroup', 263000, 96000, NULL);
INSERT INTO rams (module_id, memory_spec, capacity, clock, package_count) VALUES (LAST_INSERT_ID(), 'DDR5', 64, 6000, 2);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ram, 'Kingston FURY Beast DDR5-5600 CL36 32GB(16Gx2) 화이트', 'Kingston', 155000, 89600, NULL);
INSERT INTO rams (module_id, memory_spec, capacity, clock, package_count) VALUES (LAST_INSERT_ID(), 'DDR5', 32, 5600, 2);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ram, 'Kingston FURY Beast DDR5-5600 CL36 64GB(32Gx2) 화이트', 'Kingston', 296000, 89600, NULL);
INSERT INTO rams (module_id, memory_spec, capacity, clock, package_count) VALUES (LAST_INSERT_ID(), 'DDR5', 64, 5600, 2);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ram, 'Kingston FURY Beast DDR5-5600 CL36 16GB 화이트', 'Kingston', 80000, 44800, NULL);
INSERT INTO rams (module_id, memory_spec, capacity, clock, package_count) VALUES (LAST_INSERT_ID(), 'DDR5', 16, 5600, 1);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ram, 'Kingston FURY Beast DDR5-5600 CL36 16GB (벌크)', 'Kingston', 71000, 44800, NULL);
INSERT INTO rams (module_id, memory_spec, capacity, clock, package_count) VALUES (LAST_INSERT_ID(), 'DDR5', 16, 5600, 1);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ram, 'Kingston FURY Beast DDR5-5600 CL36 32GB 화이트', 'Kingston', 155000, 44800, NULL);
INSERT INTO rams (module_id, memory_spec, capacity, clock, package_count) VALUES (LAST_INSERT_ID(), 'DDR5', 32, 5600, 1);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ram, 'Kingston FURY Beast DDR5-6000 CL36 32GB(16Gx2) 화이트', 'Kingston', 160000, 96000, NULL);
INSERT INTO rams (module_id, memory_spec, capacity, clock, package_count) VALUES (LAST_INSERT_ID(), 'DDR5', 32, 6000, 2);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ram, 'Kingston FURY Beast DDR5-6000 CL36 32GB(16Gx2) (병행수입)', 'Kingston', 145000, 96000, NULL);
INSERT INTO rams (module_id, memory_spec, capacity, clock, package_count) VALUES (LAST_INSERT_ID(), 'DDR5', 32, 6000, 2);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ram, 'Kingston FURY Beast DDR5-6000 CL36 64GB(32Gx2) (벌크)', 'Kingston', 276000, 96000, NULL);
INSERT INTO rams (module_id, memory_spec, capacity, clock, package_count) VALUES (LAST_INSERT_ID(), 'DDR5', 64, 6000, 2);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ram, 'Kingston FURY Beast DDR5-6000 CL36 16GB 화이트', 'Kingston', 84000, 48000, NULL);
INSERT INTO rams (module_id, memory_spec, capacity, clock, package_count) VALUES (LAST_INSERT_ID(), 'DDR5', 16, 6000, 1);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ram, 'Kingston FURY Beast DDR5-6000 CL36 16GB (병행수입)', 'Kingston', 76000, 48000, NULL);
INSERT INTO rams (module_id, memory_spec, capacity, clock, package_count) VALUES (LAST_INSERT_ID(), 'DDR5', 16, 6000, 1);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ram, 'Kingston FURY Beast DDR5-6000 CL36 32GB (벌크)', 'Kingston', 142000, 48000, NULL);
INSERT INTO rams (module_id, memory_spec, capacity, clock, package_count) VALUES (LAST_INSERT_ID(), 'DDR5', 32, 6000, 1);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ram, 'Kingston FURY Renegade DDR5-6400 CL32 32GB(16Gx2) 화이트', 'Kingston', 197000, 102400, NULL);
INSERT INTO rams (module_id, memory_spec, capacity, clock, package_count) VALUES (LAST_INSERT_ID(), 'DDR5', 32, 6400, 2);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ram, 'Kingston FURY Renegade DDR5-6400 CL32 48GB(24Gx2) (벌크)', 'Kingston', 261000, 102400, NULL);
INSERT INTO rams (module_id, memory_spec, capacity, clock, package_count) VALUES (LAST_INSERT_ID(), 'DDR5', 48, 6400, 2);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ram, 'ESSENCORE KLEVV CRAS V RGB DDR5-6000 CL30 32GB(16Gx2) (벌크)', 'ESSENCORE', 144000, 96000, NULL);
INSERT INTO rams (module_id, memory_spec, capacity, clock, package_count) VALUES (LAST_INSERT_ID(), 'DDR5', 32, 6000, 2);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ram, 'ESSENCORE KLEVV CRAS V RGB DDR5-6000 CL30 64GB(32Gx2) (병행수입)', 'ESSENCORE', 275000, 96000, NULL);
INSERT INTO rams (module_id, memory_spec, capacity, clock, package_count) VALUES (LAST_INSERT_ID(), 'DDR5', 64, 6000, 2);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ram, 'ESSENCORE KLEVV CRAS V RGB DDR5-6000 CL30 64GB(32Gx2) (벌크)', 'ESSENCORE', 278000, 96000, NULL);
INSERT INTO rams (module_id, memory_spec, capacity, clock, package_count) VALUES (LAST_INSERT_ID(), 'DDR5', 64, 6000, 2);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ram, 'ADATA XPG Lancer RGB DDR5-6000 CL30 32GB(16Gx2) (벌크)', 'ADATA', 144000, 96000, NULL);
INSERT INTO rams (module_id, memory_spec, capacity, clock, package_count) VALUES (LAST_INSERT_ID(), 'DDR5', 32, 6000, 2);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ram, 'ADATA XPG Lancer RGB DDR5-6000 CL30 64GB(32Gx2) (병행수입)', 'ADATA', 300000, 96000, NULL);
INSERT INTO rams (module_id, memory_spec, capacity, clock, package_count) VALUES (LAST_INSERT_ID(), 'DDR5', 64, 6000, 2);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ram, 'G.SKILL Ripjaws V DDR4-3200 CL16 16GB(8Gx2) (벌크)', 'G.SKILL', 49000, 51200, NULL);
INSERT INTO rams (module_id, memory_spec, capacity, clock, package_count) VALUES (LAST_INSERT_ID(), 'DDR4', 16, 3200, 2);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ram, 'G.SKILL Ripjaws V DDR4-3200 CL16 32GB(16Gx2) 화이트', 'G.SKILL', 104000, 51200, NULL);
INSERT INTO rams (module_id, memory_spec, capacity, clock, package_count) VALUES (LAST_INSERT_ID(), 'DDR4', 32, 3200, 2);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ram, 'G.SKILL Ripjaws V DDR4-3200 CL16 32GB(16Gx2) (병행수입)', 'G.SKILL', 92000, 51200, NULL);
INSERT INTO rams (module_id, memory_spec, capacity, clock, package_count) VALUES (LAST_INSERT_ID(), 'DDR4', 32, 3200, 2);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ram, 'G.SKILL Ripjaws V DDR4-3200 CL16 32GB(16Gx2) (벌크)', 'G.SKILL', 92000, 51200, NULL);
INSERT INTO rams (module_id, memory_spec, capacity, clock, package_count) VALUES (LAST_INSERT_ID(), 'DDR4', 32, 3200, 2);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ram, 'G.SKILL Ripjaws V DDR4-3200 CL16 64GB(32Gx2) 화이트', 'G.SKILL', 195000, 51200, NULL);
INSERT INTO rams (module_id, memory_spec, capacity, clock, package_count) VALUES (LAST_INSERT_ID(), 'DDR4', 64, 3200, 2);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ram, 'G.SKILL Ripjaws V DDR4-3200 CL16 64GB(16Gx4) (병행수입)', 'G.SKILL', 174000, 51200, NULL);
INSERT INTO rams (module_id, memory_spec, capacity, clock, package_count) VALUES (LAST_INSERT_ID(), 'DDR4', 64, 3200, 4);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ram, 'G.SKILL Ripjaws V DDR4-3200 CL16 128GB(32Gx4) 화이트', 'G.SKILL', 383000, 51200, NULL);
INSERT INTO rams (module_id, memory_spec, capacity, clock, package_count) VALUES (LAST_INSERT_ID(), 'DDR4', 128, 3200, 4);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ram, 'G.SKILL Ripjaws V DDR4-3200 CL16 128GB(32Gx4) (병행수입)', 'G.SKILL', 346000, 51200, NULL);
INSERT INTO rams (module_id, memory_spec, capacity, clock, package_count) VALUES (LAST_INSERT_ID(), 'DDR4', 128, 3200, 4);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ram, 'G.SKILL Ripjaws V DDR4-3600 CL18 16GB(8Gx2) 화이트', 'G.SKILL', 60000, 57600, NULL);
INSERT INTO rams (module_id, memory_spec, capacity, clock, package_count) VALUES (LAST_INSERT_ID(), 'DDR4', 16, 3600, 2);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ram, 'G.SKILL Ripjaws V DDR4-3600 CL18 16GB(8Gx2) (병행수입)', 'G.SKILL', 54000, 57600, NULL);
INSERT INTO rams (module_id, memory_spec, capacity, clock, package_count) VALUES (LAST_INSERT_ID(), 'DDR4', 16, 3600, 2);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ram, 'G.SKILL Ripjaws V DDR4-3600 CL18 32GB(16Gx2) (병행수입)', 'G.SKILL', 99000, 57600, NULL);
INSERT INTO rams (module_id, memory_spec, capacity, clock, package_count) VALUES (LAST_INSERT_ID(), 'DDR4', 32, 3600, 2);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ram, 'G.SKILL Ripjaws V DDR4-3600 CL18 64GB(32Gx2) 화이트', 'G.SKILL', 217000, 57600, NULL);
INSERT INTO rams (module_id, memory_spec, capacity, clock, package_count) VALUES (LAST_INSERT_ID(), 'DDR4', 64, 3600, 2);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ram, 'G.SKILL Ripjaws V DDR4-3600 CL18 64GB(16Gx4) 화이트', 'G.SKILL', 214000, 57600, NULL);
INSERT INTO rams (module_id, memory_spec, capacity, clock, package_count) VALUES (LAST_INSERT_ID(), 'DDR4', 64, 3600, 4);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ram, 'G.SKILL Ripjaws V DDR4-3600 CL18 64GB(16Gx4) (병행수입)', 'G.SKILL', 193000, 57600, NULL);
INSERT INTO rams (module_id, memory_spec, capacity, clock, package_count) VALUES (LAST_INSERT_ID(), 'DDR4', 64, 3600, 4);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ram, 'G.SKILL Ripjaws V DDR4-3600 CL18 128GB(32Gx4) 화이트', 'G.SKILL', 430000, 57600, NULL);
INSERT INTO rams (module_id, memory_spec, capacity, clock, package_count) VALUES (LAST_INSERT_ID(), 'DDR4', 128, 3600, 4);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ram, 'G.SKILL Ripjaws V DDR4-3600 CL18 128GB(32Gx4) (벌크)', 'G.SKILL', 377000, 57600, NULL);
INSERT INTO rams (module_id, memory_spec, capacity, clock, package_count) VALUES (LAST_INSERT_ID(), 'DDR4', 128, 3600, 4);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ram, 'G.SKILL Trident Z RGB DDR4-3600 CL16 32GB(16Gx2) (병행수입)', 'G.SKILL', 118000, 57600, NULL);
INSERT INTO rams (module_id, memory_spec, capacity, clock, package_count) VALUES (LAST_INSERT_ID(), 'DDR4', 32, 3600, 2);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ram, 'G.SKILL Trident Z RGB DDR4-3600 CL16 64GB(32Gx2) 화이트', 'G.SKILL', 255000, 57600, NULL);
INSERT INTO rams (module_id, memory_spec, capacity, clock, package_count) VALUES (LAST_INSERT_ID(), 'DDR4', 64, 3600, 2);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ram, 'G.SKILL Trident Z RGB DDR4-3600 CL16 64GB(32Gx2) (병행수입)', 'G.SKILL', 222000, 57600, NULL);
INSERT INTO rams (module_id, memory_spec, capacity, clock, package_count) VALUES (LAST_INSERT_ID(), 'DDR4', 64, 3600, 2);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ram, 'G.SKILL Trident Z RGB DDR4-3200 CL16 32GB(16Gx2) (병행수입)', 'G.SKILL', 109000, 51200, NULL);
INSERT INTO rams (module_id, memory_spec, capacity, clock, package_count) VALUES (LAST_INSERT_ID(), 'DDR4', 32, 3200, 2);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ram, 'G.SKILL Trident Z RGB DDR4-3200 CL16 64GB(32Gx2) 화이트', 'G.SKILL', 234000, 51200, NULL);
INSERT INTO rams (module_id, memory_spec, capacity, clock, package_count) VALUES (LAST_INSERT_ID(), 'DDR4', 64, 3200, 2);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ram, 'G.SKILL Trident Z RGB DDR4-3200 CL16 64GB(32Gx2) (벌크)', 'G.SKILL', 202000, 51200, NULL);
INSERT INTO rams (module_id, memory_spec, capacity, clock, package_count) VALUES (LAST_INSERT_ID(), 'DDR4', 64, 3200, 2);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ram, 'G.SKILL Trident Z Neo DDR4-3600 CL16 32GB(16Gx2) (벌크)', 'G.SKILL', 116000, 57600, NULL);
INSERT INTO rams (module_id, memory_spec, capacity, clock, package_count) VALUES (LAST_INSERT_ID(), 'DDR4', 32, 3600, 2);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ram, 'G.SKILL Trident Z Neo DDR4-3600 CL16 64GB(32Gx2) 화이트', 'G.SKILL', 254000, 57600, NULL);
INSERT INTO rams (module_id, memory_spec, capacity, clock, package_count) VALUES (LAST_INSERT_ID(), 'DDR4', 64, 3600, 2);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ram, 'G.SKILL Trident Z Neo DDR4-3600 CL16 64GB(32Gx2) (병행수입)', 'G.SKILL', 233000, 57600, NULL);
INSERT INTO rams (module_id, memory_spec, capacity, clock, package_count) VALUES (LAST_INSERT_ID(), 'DDR4', 64, 3600, 2);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ram, 'G.SKILL Trident Z Neo DDR4-3600 CL16 64GB(32Gx2) (벌크)', 'G.SKILL', 223000, 57600, NULL);
INSERT INTO rams (module_id, memory_spec, capacity, clock, package_count) VALUES (LAST_INSERT_ID(), 'DDR4', 64, 3600, 2);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ram, 'Corsair Vengeance RGB Pro DDR4-3600 CL18 32GB(16Gx2) 화이트', 'Corsair', 125000, 57600, NULL);
INSERT INTO rams (module_id, memory_spec, capacity, clock, package_count) VALUES (LAST_INSERT_ID(), 'DDR4', 32, 3600, 2);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ram, 'Corsair Vengeance RGB Pro DDR4-3600 CL18 32GB(16Gx2) (병행수입)', 'Corsair', 110000, 57600, NULL);
INSERT INTO rams (module_id, memory_spec, capacity, clock, package_count) VALUES (LAST_INSERT_ID(), 'DDR4', 32, 3600, 2);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ram, 'Corsair Vengeance RGB Pro DDR4-3600 CL18 16GB(8Gx2) 화이트', 'Corsair', 68000, 57600, NULL);
INSERT INTO rams (module_id, memory_spec, capacity, clock, package_count) VALUES (LAST_INSERT_ID(), 'DDR4', 16, 3600, 2);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ram, 'Corsair Vengeance RGB Pro DDR4-3600 CL18 16GB(8Gx2) (병행수입)', 'Corsair', 60000, 57600, NULL);
INSERT INTO rams (module_id, memory_spec, capacity, clock, package_count) VALUES (LAST_INSERT_ID(), 'DDR4', 16, 3600, 2);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ram, 'Corsair Vengeance RGB Pro DDR4-3600 CL18 16GB(8Gx2) (벌크)', 'Corsair', 58000, 57600, NULL);
INSERT INTO rams (module_id, memory_spec, capacity, clock, package_count) VALUES (LAST_INSERT_ID(), 'DDR4', 16, 3600, 2);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ram, 'Corsair Vengeance RGB Pro DDR4-3200 CL16 32GB(16Gx2) 화이트', 'Corsair', 114000, 51200, NULL);
INSERT INTO rams (module_id, memory_spec, capacity, clock, package_count) VALUES (LAST_INSERT_ID(), 'DDR4', 32, 3200, 2);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ram, 'Corsair Vengeance RGB Pro DDR4-3200 CL16 32GB(16Gx2) (병행수입)', 'Corsair', 104000, 51200, NULL);
INSERT INTO rams (module_id, memory_spec, capacity, clock, package_count) VALUES (LAST_INSERT_ID(), 'DDR4', 32, 3200, 2);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ram, 'Corsair Vengeance RGB Pro DDR4-3200 CL16 16GB(8Gx2) (벌크)', 'Corsair', 54000, 51200, NULL);
INSERT INTO rams (module_id, memory_spec, capacity, clock, package_count) VALUES (LAST_INSERT_ID(), 'DDR4', 16, 3200, 2);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ram, 'TeamGroup T-Force Vulcan Z DDR4-3200 CL16 16GB(8Gx2) 화이트', 'TeamGroup', 51000, 51200, NULL);
INSERT INTO rams (module_id, memory_spec, capacity, clock, package_count) VALUES (LAST_INSERT_ID(), 'DDR4', 16, 3200, 2);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ram, 'TeamGroup T-Force Vulcan Z DDR4-3200 CL16 32GB(16Gx2) 화이트', 'TeamGroup', 94000, 51200, NULL);
INSERT INTO rams (module_id, memory_spec, capacity, clock, package_count) VALUES (LAST_INSERT_ID(), 'DDR4', 32, 3200, 2);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ram, 'TeamGroup T-Force Vulcan Z DDR4-3200 CL16 32GB(16Gx2) (벌크)', 'TeamGroup', 83000, 51200, NULL);
INSERT INTO rams (module_id, memory_spec, capacity, clock, package_count) VALUES (LAST_INSERT_ID(), 'DDR4', 32, 3200, 2);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ram, 'TeamGroup T-Force Vulcan Z DDR4-3600 CL18 16GB(8Gx2) 화이트', 'TeamGroup', 55000, 57600, NULL);
INSERT INTO rams (module_id, memory_spec, capacity, clock, package_count) VALUES (LAST_INSERT_ID(), 'DDR4', 16, 3600, 2);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ram, 'TeamGroup T-Force Vulcan Z DDR4-3600 CL18 16GB(8Gx2) (병행수입)', 'TeamGroup', 49000, 57600, NULL);
INSERT INTO rams (module_id, memory_spec, capacity, clock, package_count) VALUES (LAST_INSERT_ID(), 'DDR4', 16, 3600, 2);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ram, 'TeamGroup T-Force Vulcan Z DDR4-3600 CL18 32GB(16Gx2) 화이트', 'TeamGroup', 105000, 57600, NULL);
INSERT INTO rams (module_id, memory_spec, capacity, clock, package_count) VALUES (LAST_INSERT_ID(), 'DDR4', 32, 3600, 2);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ram, 'TeamGroup T-Force Vulcan Z DDR4-3600 CL18 32GB(16Gx2) (병행수입)', 'TeamGroup', 95000, 57600, NULL);
INSERT INTO rams (module_id, memory_spec, capacity, clock, package_count) VALUES (LAST_INSERT_ID(), 'DDR4', 32, 3600, 2);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ram, 'Kingston FURY Beast DDR4-3200 CL16 16GB(8Gx2) 화이트', 'Kingston', 54000, 51200, NULL);
INSERT INTO rams (module_id, memory_spec, capacity, clock, package_count) VALUES (LAST_INSERT_ID(), 'DDR4', 16, 3200, 2);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ram, 'Kingston FURY Beast DDR4-3200 CL16 16GB(8Gx2) (벌크)', 'Kingston', 48000, 51200, NULL);
INSERT INTO rams (module_id, memory_spec, capacity, clock, package_count) VALUES (LAST_INSERT_ID(), 'DDR4', 16, 3200, 2);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ram, 'Kingston FURY Beast DDR4-3200 CL16 32GB(16Gx2) (병행수입)', 'Kingston', 90000, 51200, NULL);
INSERT INTO rams (module_id, memory_spec, capacity, clock, package_count) VALUES (LAST_INSERT_ID(), 'DDR4', 32, 3200, 2);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ram, 'Kingston FURY Beast DDR4-3200 CL16 8GB 화이트', 'Kingston', 31000, 25600, NULL);
INSERT INTO rams (module_id, memory_spec, capacity, clock, package_count) VALUES (LAST_INSERT_ID(), 'DDR4', 8, 3200, 1);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ram, 'Kingston FURY Beast DDR4-3200 CL16 16GB 화이트', 'Kingston', 54000, 25600, NULL);
INSERT INTO rams (module_id, memory_spec, capacity, clock, package_count) VALUES (LAST_INSERT_ID(), 'DDR4', 16, 3200, 1);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ram, 'Kingston FURY Beast DDR4-3200 CL16 16GB (벌크)', 'Kingston', 47000, 25600, NULL);
INSERT INTO rams (module_id, memory_spec, capacity, clock, package_count) VALUES (LAST_INSERT_ID(), 'DDR4', 16, 3200, 1);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ram, 'Kingston FURY Beast DDR4-3600 CL18 16GB(8Gx2) (벌크)', 'Kingston', 51000, 57600, NULL);
INSERT INTO rams (module_id, memory_spec, capacity, clock, package_count) VALUES (LAST_INSERT_ID(), 'DDR4', 16, 3600, 2);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ram, 'Kingston FURY Beast DDR4-3600 CL18 32GB(16Gx2) 화이트', 'Kingston', 108000, 57600, NULL);
INSERT INTO rams (module_id, memory_spec, capacity, clock, package_count) VALUES (LAST_INSERT_ID(), 'DDR4', 32, 3600, 2);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ram, 'Kingston FURY Beast DDR4-3600 CL18 32GB(16Gx2) (병행수입)', 'Kingston', 96000, 57600, NULL);
INSERT INTO rams (module_id, memory_spec, capacity, clock, package_count) VALUES (LAST_INSERT_ID(), 'DDR4', 32, 3600, 2);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ram, 'Kingston FURY Beast DDR4-3600 CL18 32GB(16Gx2) (벌크)', 'Kingston', 97000, 57600, NULL);
INSERT INTO rams (module_id, memory_spec, capacity, clock, package_count) VALUES (LAST_INSERT_ID(), 'DDR4', 32, 3600, 2);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ram, 'Kingston FURY Beast DDR4-3600 CL18 8GB 화이트', 'Kingston', 33000, 28800, NULL);
INSERT INTO rams (module_id, memory_spec, capacity, clock, package_count) VALUES (LAST_INSERT_ID(), 'DDR4', 8, 3600, 1);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ram, 'Kingston FURY Beast DDR4-3600 CL18 8GB (병행수입)', 'Kingston', 30000, 28800, NULL);
INSERT INTO rams (module_id, memory_spec, capacity, clock, package_count) VALUES (LAST_INSERT_ID(), 'DDR4', 8, 3600, 1);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ram, 'Kingston FURY Beast DDR4-3600 CL18 16GB 화이트', 'Kingston', 58000, 28800, NULL);
INSERT INTO rams (module_id, memory_spec, capacity, clock, package_count) VALUES (LAST_INSERT_ID(), 'DDR4', 16, 3600, 1);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ram, 'Kingston FURY Beast DDR4-3600 CL18 16GB (병행수입)', 'Kingston', 51000, 28800, NULL);
INSERT INTO rams (module_id, memory_spec, capacity, clock, package_count) VALUES (LAST_INSERT_ID(), 'DDR4', 16, 3600, 1);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ram, 'ESSENCORE KLEVV BOLT X DDR4-3200 CL16 32GB(16Gx2) (병행수입)', 'ESSENCORE', 84000, 51200, NULL);
INSERT INTO rams (module_id, memory_spec, capacity, clock, package_count) VALUES (LAST_INSERT_ID(), 'DDR4', 32, 3200, 2);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ram, 'ESSENCORE KLEVV BOLT X DDR4-3200 CL16 16GB(8Gx2) (병행수입)', 'ESSENCORE', 45000, 51200, NULL);
INSERT INTO rams (module_id, memory_spec, capacity, clock, package_count) VALUES (LAST_INSERT_ID(), 'DDR4', 16, 3200, 2);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ram, 'Corsair Dominator Platinum RGB DDR5-6000 CL30 32GB(16Gx2) 화이트', 'Corsair', 232000, 96000, NULL);
INSERT INTO rams (module_id, memory_spec, capacity, clock, package_count) VALUES (LAST_INSERT_ID(), 'DDR5', 32, 6000, 2);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ram, 'Corsair Dominator Platinum RGB DDR5-6000 CL30 32GB(16Gx2) (병행수입)', 'Corsair', 210000, 96000, NULL);
INSERT INTO rams (module_id, memory_spec, capacity, clock, package_count) VALUES (LAST_INSERT_ID(), 'DDR5', 32, 6000, 2);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ram, 'Corsair Dominator Platinum RGB DDR5-6000 CL30 64GB(32Gx2) (벌크)', 'Corsair', 390000, 96000, NULL);
INSERT INTO rams (module_id, memory_spec, capacity, clock, package_count) VALUES (LAST_INSERT_ID(), 'DDR5', 64, 6000, 2);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ram, 'Corsair Dominator Platinum RGB DDR5-6400 CL32 32GB(16Gx2) (병행수입)', 'Corsair', 223000, 102400, NULL);
INSERT INTO rams (module_id, memory_spec, capacity, clock, package_count) VALUES (LAST_INSERT_ID(), 'DDR5', 32, 6400, 2);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ram, 'Corsair Dominator Platinum RGB DDR5-6400 CL32 64GB(32Gx2) 화이트', 'Corsair', 473000, 102400, NULL);
INSERT INTO rams (module_id, memory_spec, capacity, clock, package_count) VALUES (LAST_INSERT_ID(), 'DDR5', 64, 6400, 2);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ram, 'Corsair Dominator Platinum RGB DDR5-6400 CL32 64GB(32Gx2) (병행수입)', 'Corsair', 427000, 102400, NULL);
INSERT INTO rams (module_id, memory_spec, capacity, clock, package_count) VALUES (LAST_INSERT_ID(), 'DDR5', 64, 6400, 2);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ram, 'TeamGroup T-Force Delta RGB DDR4-3200 CL16 16GB(8Gx2) (벌크)', 'TeamGroup', 48000, 51200, NULL);
INSERT INTO rams (module_id, memory_spec, capacity, clock, package_count) VALUES (LAST_INSERT_ID(), 'DDR4', 16, 3200, 2);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ram, 'TeamGroup T-Force Delta RGB DDR4-3200 CL16 32GB(16Gx2) 화이트', 'TeamGroup', 98000, 51200, NULL);
INSERT INTO rams (module_id, memory_spec, capacity, clock, package_count) VALUES (LAST_INSERT_ID(), 'DDR4', 32, 3200, 2);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ram, 'TeamGroup T-Force Delta RGB DDR4-3600 CL18 16GB(8Gx2) (병행수입)', 'TeamGroup', 51000, 57600, NULL);
INSERT INTO rams (module_id, memory_spec, capacity, clock, package_count) VALUES (LAST_INSERT_ID(), 'DDR4', 16, 3600, 2);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ram, 'TeamGroup T-Force Delta RGB DDR4-3600 CL18 16GB(8Gx2) (벌크)', 'TeamGroup', 50000, 57600, NULL);
INSERT INTO rams (module_id, memory_spec, capacity, clock, package_count) VALUES (LAST_INSERT_ID(), 'DDR4', 16, 3600, 2);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ram, 'TeamGroup T-Force Delta RGB DDR4-3600 CL18 32GB(16Gx2) 화이트', 'TeamGroup', 107000, 57600, NULL);
INSERT INTO rams (module_id, memory_spec, capacity, clock, package_count) VALUES (LAST_INSERT_ID(), 'DDR4', 32, 3600, 2);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ram, 'TeamGroup T-Force Delta RGB DDR4-3600 CL18 32GB(16Gx2) (벌크)', 'TeamGroup', 92000, 57600, NULL);
INSERT INTO rams (module_id, memory_spec, capacity, clock, package_count) VALUES (LAST_INSERT_ID(), 'DDR4', 32, 3600, 2);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ram, 'Kingston FURY Beast RGB DDR5-6000 CL30 32GB(16Gx2) (벌크)', 'Kingston', 154000, 96000, NULL);
INSERT INTO rams (module_id, memory_spec, capacity, clock, package_count) VALUES (LAST_INSERT_ID(), 'DDR5', 32, 6000, 2);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ram, 'Kingston FURY Beast RGB DDR5-6000 CL30 64GB(32Gx2) (벌크)', 'Kingston', 307000, 96000, NULL);
INSERT INTO rams (module_id, memory_spec, capacity, clock, package_count) VALUES (LAST_INSERT_ID(), 'DDR5', 64, 6000, 2);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ram, 'ADATA XPG Lancer Blade DDR5-6000 CL30 32GB(16Gx2) 화이트', 'ADATA', 160000, 96000, NULL);
INSERT INTO rams (module_id, memory_spec, capacity, clock, package_count) VALUES (LAST_INSERT_ID(), 'DDR5', 32, 6000, 2);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ram, 'ADATA XPG Lancer Blade DDR5-6000 CL30 32GB(16Gx2) (벌크)', 'ADATA', 143000, 96000, NULL);
INSERT INTO rams (module_id, memory_spec, capacity, clock, package_count) VALUES (LAST_INSERT_ID(), 'DDR5', 32, 6000, 2);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ram, 'ADATA XPG Lancer Blade DDR5-6000 CL30 48GB(24Gx2) 화이트', 'ADATA', 239000, 96000, NULL);
INSERT INTO rams (module_id, memory_spec, capacity, clock, package_count) VALUES (LAST_INSERT_ID(), 'DDR5', 48, 6000, 2);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ram, '마이크론 Crucial Pro DDR5-5600 CL46 32GB(16Gx2) 화이트', '마이크론', 144000, 89600, NULL);
INSERT INTO rams (module_id, memory_spec, capacity, clock, package_count) VALUES (LAST_INSERT_ID(), 'DDR5', 32, 5600, 2);


-- GPU (pcie_8pin_count: 카드가 요구하는 8핀 개수. 16핀 카드는 동봉 어댑터 기준) — 판매 변형
INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@gpu, 'MSI 지포스 RTX 4060 벤투스 2X 블랙 OC 화이트 8GB', 'MSI', 438000, 19478, NULL);
INSERT INTO graphic_cards (module_id, chipset, memory_type, memory_capacity, length_mm, recommended_power, uses_16pin, pcie_8pin_count, ports) VALUES (LAST_INSERT_ID(), 'GeForce RTX 4060', 'GDDR6', 8, 199, 550, 0, 1, 'HDMI 2.1 x1, DP 1.4a x3');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@gpu, 'MSI 지포스 RTX 4060 벤투스 2X 블랙 OC 8GB (병행수입)', 'MSI', 400000, 19478, NULL);
INSERT INTO graphic_cards (module_id, chipset, memory_type, memory_capacity, length_mm, recommended_power, uses_16pin, pcie_8pin_count, ports) VALUES (LAST_INSERT_ID(), 'GeForce RTX 4060', 'GDDR6', 8, 199, 550, 0, 1, 'HDMI 2.1 x1, DP 1.4a x3');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@gpu, 'GIGABYTE 지포스 RTX 4060 Ti EAGLE OC 화이트 8GB', 'GIGABYTE', 590000, 22594, NULL);
INSERT INTO graphic_cards (module_id, chipset, memory_type, memory_capacity, length_mm, recommended_power, uses_16pin, pcie_8pin_count, ports) VALUES (LAST_INSERT_ID(), 'GeForce RTX 4060 Ti', 'GDDR6', 8, 272, 550, 0, 1, 'HDMI 2.1 x2, DP 1.4a x2');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@gpu, 'GIGABYTE 지포스 RTX 4060 Ti EAGLE OC 8GB (병행수입)', 'GIGABYTE', 533000, 22594, NULL);
INSERT INTO graphic_cards (module_id, chipset, memory_type, memory_capacity, length_mm, recommended_power, uses_16pin, pcie_8pin_count, ports) VALUES (LAST_INSERT_ID(), 'GeForce RTX 4060 Ti', 'GDDR6', 8, 272, 550, 0, 1, 'HDMI 2.1 x2, DP 1.4a x2');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@gpu, 'ASUS TUF Gaming 지포스 RTX 4070 SUPER OC 화이트 12GB', 'ASUS', 988000, 29934, NULL);
INSERT INTO graphic_cards (module_id, chipset, memory_type, memory_capacity, length_mm, recommended_power, uses_16pin, pcie_8pin_count, ports) VALUES (LAST_INSERT_ID(), 'GeForce RTX 4070 SUPER', 'GDDR6X', 12, 301, 650, 1, 2, 'HDMI 2.1 x2, DP 1.4a x3');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@gpu, 'ZOTAC GAMING 지포스 RTX 4080 SUPER Trinity 화이트 16GB', 'ZOTAC', 1647000, 34212, NULL);
INSERT INTO graphic_cards (module_id, chipset, memory_type, memory_capacity, length_mm, recommended_power, uses_16pin, pcie_8pin_count, ports) VALUES (LAST_INSERT_ID(), 'GeForce RTX 4080 SUPER', 'GDDR6X', 16, 307, 750, 1, 3, 'HDMI 2.1 x1, DP 1.4a x3');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@gpu, 'ZOTAC GAMING 지포스 RTX 4080 SUPER Trinity 16GB (병행수입)', 'ZOTAC', 1491000, 34212, NULL);
INSERT INTO graphic_cards (module_id, chipset, memory_type, memory_capacity, length_mm, recommended_power, uses_16pin, pcie_8pin_count, ports) VALUES (LAST_INSERT_ID(), 'GeForce RTX 4080 SUPER', 'GDDR6X', 16, 307, 750, 1, 3, 'HDMI 2.1 x1, DP 1.4a x3');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@gpu, 'XFX 라데온 RX 7600 SPEEDSTER SWFT 210 화이트 8GB', 'XFX', 386000, 16430, NULL);
INSERT INTO graphic_cards (module_id, chipset, memory_type, memory_capacity, length_mm, recommended_power, uses_16pin, pcie_8pin_count, ports) VALUES (LAST_INSERT_ID(), 'Radeon RX 7600', 'GDDR6', 8, 241, 550, 0, 1, 'HDMI 2.1 x1, DP 2.1 x3');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@gpu, 'XFX 라데온 RX 7600 SPEEDSTER SWFT 210 8GB (병행수입)', 'XFX', 344000, 16430, NULL);
INSERT INTO graphic_cards (module_id, chipset, memory_type, memory_capacity, length_mm, recommended_power, uses_16pin, pcie_8pin_count, ports) VALUES (LAST_INSERT_ID(), 'Radeon RX 7600', 'GDDR6', 8, 241, 550, 0, 1, 'HDMI 2.1 x1, DP 2.1 x3');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@gpu, 'SAPPHIRE 라데온 RX 7800 XT PULSE 16GB (병행수입)', 'SAPPHIRE', 678000, 24482, NULL);
INSERT INTO graphic_cards (module_id, chipset, memory_type, memory_capacity, length_mm, recommended_power, uses_16pin, pcie_8pin_count, ports) VALUES (LAST_INSERT_ID(), 'Radeon RX 7800 XT', 'GDDR6', 16, 280, 700, 0, 2, 'HDMI 2.1 x2, DP 2.1 x2');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@gpu, 'MSI 지포스 RTX 3050 벤투스 2X OC 화이트 8GB', 'MSI', 317000, 12847, NULL);
INSERT INTO graphic_cards (module_id, chipset, memory_type, memory_capacity, length_mm, recommended_power, uses_16pin, pcie_8pin_count, ports) VALUES (LAST_INSERT_ID(), 'GeForce RTX 3050', 'GDDR6', 8, 204, 550, 0, 1, 'HDMI 2.1 x1, DP 1.4a x3');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@gpu, 'MSI 지포스 RTX 3050 벤투스 2X OC 8GB (병행수입)', 'MSI', 289000, 12847, NULL);
INSERT INTO graphic_cards (module_id, chipset, memory_type, memory_capacity, length_mm, recommended_power, uses_16pin, pcie_8pin_count, ports) VALUES (LAST_INSERT_ID(), 'GeForce RTX 3050', 'GDDR6', 8, 204, 550, 0, 1, 'HDMI 2.1 x1, DP 1.4a x3');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@gpu, 'GIGABYTE 지포스 RTX 3060 EAGLE OC 화이트 12GB', 'GIGABYTE', 440000, 17183, NULL);
INSERT INTO graphic_cards (module_id, chipset, memory_type, memory_capacity, length_mm, recommended_power, uses_16pin, pcie_8pin_count, ports) VALUES (LAST_INSERT_ID(), 'GeForce RTX 3060', 'GDDR6', 12, 244, 550, 0, 1, 'HDMI 2.1 x1, DP 1.4a x3');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@gpu, 'GIGABYTE 지포스 RTX 4060 AORUS MASTER 화이트 8GB', 'GIGABYTE', 520000, 20007, NULL);
INSERT INTO graphic_cards (module_id, chipset, memory_type, memory_capacity, length_mm, recommended_power, uses_16pin, pcie_8pin_count, ports) VALUES (LAST_INSERT_ID(), 'GeForce RTX 4060', 'GDDR6', 8, 247, 550, 0, 1, 'HDMI 2.1 x1, DP 1.4a x3');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@gpu, 'ZOTAC GAMING 지포스 RTX 4060 Ti Twin Edge OC 화이트 8GB', 'ZOTAC', 605000, 22672, NULL);
INSERT INTO graphic_cards (module_id, chipset, memory_type, memory_capacity, length_mm, recommended_power, uses_16pin, pcie_8pin_count, ports) VALUES (LAST_INSERT_ID(), 'GeForce RTX 4060 Ti', 'GDDR6', 8, 248, 550, 0, 1, 'HDMI 2.1 x1, DP 1.4a x3');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@gpu, 'ZOTAC GAMING 지포스 RTX 4060 Ti Twin Edge OC 8GB (병행수입)', 'ZOTAC', 558000, 22672, NULL);
INSERT INTO graphic_cards (module_id, chipset, memory_type, memory_capacity, length_mm, recommended_power, uses_16pin, pcie_8pin_count, ports) VALUES (LAST_INSERT_ID(), 'GeForce RTX 4060 Ti', 'GDDR6', 8, 248, 550, 0, 1, 'HDMI 2.1 x1, DP 1.4a x3');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@gpu, 'ASUS TUF Gaming 지포스 RTX 4060 Ti OC 화이트 16GB', 'ASUS', 834000, 23274, NULL);
INSERT INTO graphic_cards (module_id, chipset, memory_type, memory_capacity, length_mm, recommended_power, uses_16pin, pcie_8pin_count, ports) VALUES (LAST_INSERT_ID(), 'GeForce RTX 4060 Ti', 'GDDR6', 16, 295, 550, 0, 1, 'HDMI 2.1 x1, DP 1.4a x3');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@gpu, 'ASUS TUF Gaming 지포스 RTX 4060 Ti OC 16GB (병행수입)', 'ASUS', 760000, 23274, NULL);
INSERT INTO graphic_cards (module_id, chipset, memory_type, memory_capacity, length_mm, recommended_power, uses_16pin, pcie_8pin_count, ports) VALUES (LAST_INSERT_ID(), 'GeForce RTX 4060 Ti', 'GDDR6', 16, 295, 550, 0, 1, 'HDMI 2.1 x1, DP 1.4a x3');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@gpu, 'GIGABYTE 지포스 RTX 4070 WINDFORCE OC 화이트 12GB', 'GIGABYTE', 839000, 26903, NULL);
INSERT INTO graphic_cards (module_id, chipset, memory_type, memory_capacity, length_mm, recommended_power, uses_16pin, pcie_8pin_count, ports) VALUES (LAST_INSERT_ID(), 'GeForce RTX 4070', 'GDDR6X', 12, 269, 650, 0, 1, 'HDMI 2.1 x1, DP 1.4a x3');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@gpu, 'GIGABYTE 지포스 RTX 4070 WINDFORCE OC 12GB (병행수입)', 'GIGABYTE', 758000, 26903, NULL);
INSERT INTO graphic_cards (module_id, chipset, memory_type, memory_capacity, length_mm, recommended_power, uses_16pin, pcie_8pin_count, ports) VALUES (LAST_INSERT_ID(), 'GeForce RTX 4070', 'GDDR6X', 12, 269, 650, 0, 1, 'HDMI 2.1 x1, DP 1.4a x3');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@gpu, 'MSI 지포스 RTX 4070 SUPER 벤투스 3X OC 화이트 12GB', 'MSI', 1074000, 30409, NULL);
INSERT INTO graphic_cards (module_id, chipset, memory_type, memory_capacity, length_mm, recommended_power, uses_16pin, pcie_8pin_count, ports) VALUES (LAST_INSERT_ID(), 'GeForce RTX 4070 SUPER', 'GDDR6X', 12, 287, 650, 0, 1, 'HDMI 2.1 x1, DP 1.4a x3');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@gpu, 'ASUS ROG STRIX 지포스 RTX 4070 Ti SUPER OC 화이트 16GB', 'ASUS', 1445000, 32657, NULL);
INSERT INTO graphic_cards (module_id, chipset, memory_type, memory_capacity, length_mm, recommended_power, uses_16pin, pcie_8pin_count, ports) VALUES (LAST_INSERT_ID(), 'GeForce RTX 4070 Ti SUPER', 'GDDR6X', 16, 338, 700, 1, 2, 'HDMI 2.1 x1, DP 1.4a x3');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@gpu, 'GIGABYTE 지포스 RTX 4080 SUPER EAGLE OC 화이트 16GB', 'GIGABYTE', 1798000, 34816, NULL);
INSERT INTO graphic_cards (module_id, chipset, memory_type, memory_capacity, length_mm, recommended_power, uses_16pin, pcie_8pin_count, ports) VALUES (LAST_INSERT_ID(), 'GeForce RTX 4080 SUPER', 'GDDR6X', 16, 329, 750, 1, 3, 'HDMI 2.1 x1, DP 1.4a x3');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@gpu, 'GIGABYTE 지포스 RTX 4080 SUPER EAGLE OC 16GB (병행수입)', 'GIGABYTE', 1637000, 34816, NULL);
INSERT INTO graphic_cards (module_id, chipset, memory_type, memory_capacity, length_mm, recommended_power, uses_16pin, pcie_8pin_count, ports) VALUES (LAST_INSERT_ID(), 'GeForce RTX 4080 SUPER', 'GDDR6X', 16, 329, 750, 1, 3, 'HDMI 2.1 x1, DP 1.4a x3');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@gpu, 'MSI 지포스 RTX 4090 게이밍 X 트리오 24GB (병행수입)', 'MSI', 3364000, 39438, NULL);
INSERT INTO graphic_cards (module_id, chipset, memory_type, memory_capacity, length_mm, recommended_power, uses_16pin, pcie_8pin_count, ports) VALUES (LAST_INSERT_ID(), 'GeForce RTX 4090', 'GDDR6X', 24, 379, 850, 1, 4, 'HDMI 2.1 x1, DP 1.4a x3');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@gpu, 'ASUS DUAL 지포스 RTX 5060 OC 8GB (병행수입)', 'ASUS', 440000, 21558, NULL);
INSERT INTO graphic_cards (module_id, chipset, memory_type, memory_capacity, length_mm, recommended_power, uses_16pin, pcie_8pin_count, ports) VALUES (LAST_INSERT_ID(), 'GeForce RTX 5060', 'GDDR7', 8, 213, 550, 0, 1, 'HDMI 2.1b x1, DP 2.1b x3');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@gpu, '갤럭시 GALAX 지포스 RTX 5060 Ti EX 게이머 OC 8GB (병행수입)', '갤럭시', 570000, 24734, NULL);
INSERT INTO graphic_cards (module_id, chipset, memory_type, memory_capacity, length_mm, recommended_power, uses_16pin, pcie_8pin_count, ports) VALUES (LAST_INSERT_ID(), 'GeForce RTX 5060 Ti', 'GDDR7', 8, 249, 600, 0, 1, 'HDMI 2.1b x1, DP 2.1b x3');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@gpu, 'MSI 지포스 RTX 5060 Ti 벤투스 2X OC 화이트 16GB', 'MSI', 683000, 24473, NULL);
INSERT INTO graphic_cards (module_id, chipset, memory_type, memory_capacity, length_mm, recommended_power, uses_16pin, pcie_8pin_count, ports) VALUES (LAST_INSERT_ID(), 'GeForce RTX 5060 Ti', 'GDDR7', 16, 231, 600, 0, 1, 'HDMI 2.1b x1, DP 2.1b x3');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@gpu, 'MSI 지포스 RTX 5060 Ti 벤투스 2X OC 16GB (병행수입)', 'MSI', 619000, 24473, NULL);
INSERT INTO graphic_cards (module_id, chipset, memory_type, memory_capacity, length_mm, recommended_power, uses_16pin, pcie_8pin_count, ports) VALUES (LAST_INSERT_ID(), 'GeForce RTX 5060 Ti', 'GDDR7', 16, 231, 600, 0, 1, 'HDMI 2.1b x1, DP 2.1b x3');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@gpu, 'GIGABYTE 지포스 RTX 5070 EAGLE OC 12GB (병행수입)', 'GIGABYTE', 918000, 29574, NULL);
INSERT INTO graphic_cards (module_id, chipset, memory_type, memory_capacity, length_mm, recommended_power, uses_16pin, pcie_8pin_count, ports) VALUES (LAST_INSERT_ID(), 'GeForce RTX 5070', 'GDDR7', 12, 289, 650, 1, 2, 'HDMI 2.1b x1, DP 2.1b x3');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@gpu, 'GIGABYTE 지포스 RTX 5070 Ti AORUS MASTER 화이트 16GB', 'GIGABYTE', 1626000, 33706, NULL);
INSERT INTO graphic_cards (module_id, chipset, memory_type, memory_capacity, length_mm, recommended_power, uses_16pin, pcie_8pin_count, ports) VALUES (LAST_INSERT_ID(), 'GeForce RTX 5070 Ti', 'GDDR7', 16, 360, 750, 1, 3, 'HDMI 2.1b x1, DP 2.1b x3');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@gpu, 'GIGABYTE 지포스 RTX 5080 EAGLE OC 화이트 16GB', 'GIGABYTE', 1949000, 36482, NULL);
INSERT INTO graphic_cards (module_id, chipset, memory_type, memory_capacity, length_mm, recommended_power, uses_16pin, pcie_8pin_count, ports) VALUES (LAST_INSERT_ID(), 'GeForce RTX 5080', 'GDDR7', 16, 350, 850, 1, 3, 'HDMI 2.1b x1, DP 2.1b x3');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@gpu, 'ASUS TUF Gaming 지포스 RTX 5090 OC 화이트 32GB', 'ASUS', 4966000, 39932, NULL);
INSERT INTO graphic_cards (module_id, chipset, memory_type, memory_capacity, length_mm, recommended_power, uses_16pin, pcie_8pin_count, ports) VALUES (LAST_INSERT_ID(), 'GeForce RTX 5090', 'GDDR7', 32, 378, 1000, 1, 4, 'HDMI 2.1b x1, DP 2.1b x3');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@gpu, 'ASUS TUF Gaming 지포스 RTX 5090 OC 32GB (병행수입)', 'ASUS', 4425000, 39932, NULL);
INSERT INTO graphic_cards (module_id, chipset, memory_type, memory_capacity, length_mm, recommended_power, uses_16pin, pcie_8pin_count, ports) VALUES (LAST_INSERT_ID(), 'GeForce RTX 5090', 'GDDR7', 32, 378, 1000, 1, 4, 'HDMI 2.1b x1, DP 2.1b x3');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@gpu, 'GIGABYTE 라데온 RX 6600 GAMING OC 화이트 8GB', 'GIGABYTE', 337000, 15261, NULL);
INSERT INTO graphic_cards (module_id, chipset, memory_type, memory_capacity, length_mm, recommended_power, uses_16pin, pcie_8pin_count, ports) VALUES (LAST_INSERT_ID(), 'Radeon RX 6600', 'GDDR6', 8, 224, 500, 0, 1, 'HDMI 2.1 x1, DP 2.1 x2');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@gpu, 'GIGABYTE 라데온 RX 6600 GAMING OC 8GB (병행수입)', 'GIGABYTE', 304000, 15261, NULL);
INSERT INTO graphic_cards (module_id, chipset, memory_type, memory_capacity, length_mm, recommended_power, uses_16pin, pcie_8pin_count, ports) VALUES (LAST_INSERT_ID(), 'Radeon RX 6600', 'GDDR6', 8, 224, 500, 0, 1, 'HDMI 2.1 x1, DP 2.1 x2');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@gpu, 'PowerColor 라데온 RX 7600 Fighter 8GB (병행수입)', 'PowerColor', 333000, 16462, NULL);
INSERT INTO graphic_cards (module_id, chipset, memory_type, memory_capacity, length_mm, recommended_power, uses_16pin, pcie_8pin_count, ports) VALUES (LAST_INSERT_ID(), 'Radeon RX 7600', 'GDDR6', 8, 241, 550, 0, 1, 'HDMI 2.1 x1, DP 2.1 x2');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@gpu, 'PowerColor 라데온 RX 7600 XT Red Devil 화이트 16GB', 'PowerColor', 572000, 17783, NULL);
INSERT INTO graphic_cards (module_id, chipset, memory_type, memory_capacity, length_mm, recommended_power, uses_16pin, pcie_8pin_count, ports) VALUES (LAST_INSERT_ID(), 'Radeon RX 7600 XT', 'GDDR6', 16, 302, 600, 0, 2, 'HDMI 2.1 x1, DP 2.1 x2');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@gpu, 'PowerColor 라데온 RX 7700 XT Hellhound 화이트 12GB', 'PowerColor', 679000, 21857, NULL);
INSERT INTO graphic_cards (module_id, chipset, memory_type, memory_capacity, length_mm, recommended_power, uses_16pin, pcie_8pin_count, ports) VALUES (LAST_INSERT_ID(), 'Radeon RX 7700 XT', 'GDDR6', 12, 291, 700, 0, 2, 'HDMI 2.1 x1, DP 2.1 x2');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@gpu, 'PowerColor 라데온 RX 7800 XT Fighter 화이트 16GB', 'PowerColor', 746000, 24427, NULL);
INSERT INTO graphic_cards (module_id, chipset, memory_type, memory_capacity, length_mm, recommended_power, uses_16pin, pcie_8pin_count, ports) VALUES (LAST_INSERT_ID(), 'Radeon RX 7800 XT', 'GDDR6', 16, 283, 700, 0, 2, 'HDMI 2.1 x1, DP 2.1 x2');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@gpu, 'PowerColor 라데온 RX 7800 XT Fighter 16GB (병행수입)', 'PowerColor', 662000, 24427, NULL);
INSERT INTO graphic_cards (module_id, chipset, memory_type, memory_capacity, length_mm, recommended_power, uses_16pin, pcie_8pin_count, ports) VALUES (LAST_INSERT_ID(), 'Radeon RX 7800 XT', 'GDDR6', 16, 283, 700, 0, 2, 'HDMI 2.1 x1, DP 2.1 x2');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@gpu, 'SAPPHIRE 라데온 RX 7900 GRE NITRO+ 화이트 16GB', 'SAPPHIRE', 953000, 26580, NULL);
INSERT INTO graphic_cards (module_id, chipset, memory_type, memory_capacity, length_mm, recommended_power, uses_16pin, pcie_8pin_count, ports) VALUES (LAST_INSERT_ID(), 'Radeon RX 7900 GRE', 'GDDR6', 16, 333, 700, 0, 2, 'HDMI 2.1 x1, DP 2.1 x2');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@gpu, 'SAPPHIRE 라데온 RX 7900 GRE NITRO+ 16GB (병행수입)', 'SAPPHIRE', 885000, 26580, NULL);
INSERT INTO graphic_cards (module_id, chipset, memory_type, memory_capacity, length_mm, recommended_power, uses_16pin, pcie_8pin_count, ports) VALUES (LAST_INSERT_ID(), 'Radeon RX 7900 GRE', 'GDDR6', 16, 333, 700, 0, 2, 'HDMI 2.1 x1, DP 2.1 x2');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@gpu, 'ASRock 라데온 RX 7900 XT Challenger OC 화이트 20GB', 'ASRock', 1041000, 29019, NULL);
INSERT INTO graphic_cards (module_id, chipset, memory_type, memory_capacity, length_mm, recommended_power, uses_16pin, pcie_8pin_count, ports) VALUES (LAST_INSERT_ID(), 'Radeon RX 7900 XT', 'GDDR6', 20, 308, 750, 0, 2, 'HDMI 2.1 x1, DP 2.1 x2');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@gpu, 'ASRock 라데온 RX 7900 XT Challenger OC 20GB (병행수입)', 'ASRock', 941000, 29019, NULL);
INSERT INTO graphic_cards (module_id, chipset, memory_type, memory_capacity, length_mm, recommended_power, uses_16pin, pcie_8pin_count, ports) VALUES (LAST_INSERT_ID(), 'Radeon RX 7900 XT', 'GDDR6', 20, 308, 750, 0, 2, 'HDMI 2.1 x1, DP 2.1 x2');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@gpu, 'SAPPHIRE 라데온 RX 7900 XTX PULSE 화이트 24GB', 'SAPPHIRE', 1405000, 31059, NULL);
INSERT INTO graphic_cards (module_id, chipset, memory_type, memory_capacity, length_mm, recommended_power, uses_16pin, pcie_8pin_count, ports) VALUES (LAST_INSERT_ID(), 'Radeon RX 7900 XTX', 'GDDR6', 24, 299, 800, 0, 2, 'HDMI 2.1 x1, DP 2.1 x2');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@gpu, 'SAPPHIRE 라데온 RX 7900 XTX PULSE 24GB (병행수입)', 'SAPPHIRE', 1243000, 31059, NULL);
INSERT INTO graphic_cards (module_id, chipset, memory_type, memory_capacity, length_mm, recommended_power, uses_16pin, pcie_8pin_count, ports) VALUES (LAST_INSERT_ID(), 'Radeon RX 7900 XTX', 'GDDR6', 24, 299, 800, 0, 2, 'HDMI 2.1 x1, DP 2.1 x2');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@gpu, 'GIGABYTE 라데온 RX 9060 XT GAMING OC 화이트 16GB', 'GIGABYTE', 584000, 20768, NULL);
INSERT INTO graphic_cards (module_id, chipset, memory_type, memory_capacity, length_mm, recommended_power, uses_16pin, pcie_8pin_count, ports) VALUES (LAST_INSERT_ID(), 'Radeon RX 9060 XT', 'GDDR6', 16, 264, 500, 0, 1, 'HDMI 2.1b x1, DP 2.1a x2');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@gpu, 'GIGABYTE 라데온 RX 9060 XT GAMING OC 16GB (병행수입)', 'GIGABYTE', 521000, 20768, NULL);
INSERT INTO graphic_cards (module_id, chipset, memory_type, memory_capacity, length_mm, recommended_power, uses_16pin, pcie_8pin_count, ports) VALUES (LAST_INSERT_ID(), 'Radeon RX 9060 XT', 'GDDR6', 16, 264, 500, 0, 1, 'HDMI 2.1b x1, DP 2.1a x2');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@gpu, 'PowerColor 라데온 RX 9070 Fighter 화이트 16GB', 'PowerColor', 876000, 26380, NULL);
INSERT INTO graphic_cards (module_id, chipset, memory_type, memory_capacity, length_mm, recommended_power, uses_16pin, pcie_8pin_count, ports) VALUES (LAST_INSERT_ID(), 'Radeon RX 9070', 'GDDR6', 16, 280, 650, 0, 2, 'HDMI 2.1b x1, DP 2.1a x2');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@gpu, 'PowerColor 라데온 RX 9070 Fighter 16GB (병행수입)', 'PowerColor', 789000, 26380, NULL);
INSERT INTO graphic_cards (module_id, chipset, memory_type, memory_capacity, length_mm, recommended_power, uses_16pin, pcie_8pin_count, ports) VALUES (LAST_INSERT_ID(), 'Radeon RX 9070', 'GDDR6', 16, 280, 650, 0, 2, 'HDMI 2.1b x1, DP 2.1a x2');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@gpu, 'PowerColor 라데온 RX 9070 XT Red Devil 화이트 16GB', 'PowerColor', 1240000, 30042, NULL);
INSERT INTO graphic_cards (module_id, chipset, memory_type, memory_capacity, length_mm, recommended_power, uses_16pin, pcie_8pin_count, ports) VALUES (LAST_INSERT_ID(), 'Radeon RX 9070 XT', 'GDDR6', 16, 336, 750, 0, 3, 'HDMI 2.1b x1, DP 2.1a x2');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@gpu, 'PowerColor 라데온 RX 9070 XT Red Devil 16GB (병행수입)', 'PowerColor', 1130000, 30042, NULL);
INSERT INTO graphic_cards (module_id, chipset, memory_type, memory_capacity, length_mm, recommended_power, uses_16pin, pcie_8pin_count, ports) VALUES (LAST_INSERT_ID(), 'Radeon RX 9070 XT', 'GDDR6', 16, 336, 750, 0, 3, 'HDMI 2.1b x1, DP 2.1a x2');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@gpu, 'ASRock 인텔 Arc A750 Steel Legend 화이트 8GB', 'ASRock', 325000, 12687, NULL);
INSERT INTO graphic_cards (module_id, chipset, memory_type, memory_capacity, length_mm, recommended_power, uses_16pin, pcie_8pin_count, ports) VALUES (LAST_INSERT_ID(), 'Intel Arc A750', 'GDDR6', 8, 282, 600, 0, 2, 'HDMI 2.1 x1, DP 2.0 x3');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@gpu, 'Sparkle 인텔 Arc A770 TITAN OC 16GB (병행수입)', 'Sparkle', 414000, 13816, NULL);
INSERT INTO graphic_cards (module_id, chipset, memory_type, memory_capacity, length_mm, recommended_power, uses_16pin, pcie_8pin_count, ports) VALUES (LAST_INSERT_ID(), 'Intel Arc A770', 'GDDR6', 16, 303, 650, 0, 2, 'HDMI 2.1 x1, DP 2.0 x3');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@gpu, 'ASRock 인텔 Arc B570 Challenger OC 화이트 10GB', 'ASRock', 332000, 13540, NULL);
INSERT INTO graphic_cards (module_id, chipset, memory_type, memory_capacity, length_mm, recommended_power, uses_16pin, pcie_8pin_count, ports) VALUES (LAST_INSERT_ID(), 'Intel Arc B570', 'GDDR6', 10, 274, 550, 0, 1, 'HDMI 2.1 x1, DP 2.0 x3');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@gpu, 'ASRock 인텔 Arc B570 Challenger OC 10GB (병행수입)', 'ASRock', 301000, 13540, NULL);
INSERT INTO graphic_cards (module_id, chipset, memory_type, memory_capacity, length_mm, recommended_power, uses_16pin, pcie_8pin_count, ports) VALUES (LAST_INSERT_ID(), 'Intel Arc B570', 'GDDR6', 10, 274, 550, 0, 1, 'HDMI 2.1 x1, DP 2.0 x3');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@gpu, 'ASRock 인텔 Arc B580 Steel Legend 화이트 12GB', 'ASRock', 445000, 15435, NULL);
INSERT INTO graphic_cards (module_id, chipset, memory_type, memory_capacity, length_mm, recommended_power, uses_16pin, pcie_8pin_count, ports) VALUES (LAST_INSERT_ID(), 'Intel Arc B580', 'GDDR6', 12, 294, 600, 0, 1, 'HDMI 2.1 x1, DP 2.0 x3');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@gpu, 'GIGABYTE 지포스 RTX 3050 WINDFORCE OC 화이트 8GB', 'GIGABYTE', 317000, 12735, NULL);
INSERT INTO graphic_cards (module_id, chipset, memory_type, memory_capacity, length_mm, recommended_power, uses_16pin, pcie_8pin_count, ports) VALUES (LAST_INSERT_ID(), 'GeForce RTX 3050', 'GDDR6', 8, 202, 550, 0, 1, 'HDMI 2.1 x1, DP 1.4a x3');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@gpu, 'GIGABYTE 지포스 RTX 3050 WINDFORCE OC 8GB (병행수입)', 'GIGABYTE', 290000, 12735, NULL);
INSERT INTO graphic_cards (module_id, chipset, memory_type, memory_capacity, length_mm, recommended_power, uses_16pin, pcie_8pin_count, ports) VALUES (LAST_INSERT_ID(), 'GeForce RTX 3050', 'GDDR6', 8, 202, 550, 0, 1, 'HDMI 2.1 x1, DP 1.4a x3');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@gpu, 'MSI 지포스 RTX 3060 벤투스 3X OC 12GB (병행수입)', 'MSI', 395000, 17255, NULL);
INSERT INTO graphic_cards (module_id, chipset, memory_type, memory_capacity, length_mm, recommended_power, uses_16pin, pcie_8pin_count, ports) VALUES (LAST_INSERT_ID(), 'GeForce RTX 3060', 'GDDR6', 12, 246, 550, 0, 1, 'HDMI 2.1 x1, DP 1.4a x3');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@gpu, 'ASUS ROG STRIX 지포스 RTX 4060 OC 8GB (병행수입)', 'ASUS', 451000, 20059, NULL);
INSERT INTO graphic_cards (module_id, chipset, memory_type, memory_capacity, length_mm, recommended_power, uses_16pin, pcie_8pin_count, ports) VALUES (LAST_INSERT_ID(), 'GeForce RTX 4060', 'GDDR6', 8, 251, 550, 0, 1, 'HDMI 2.1 x1, DP 1.4a x3');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@gpu, '이엠텍 지포스 RTX 4060 Ti STORM X Dual OC 화이트 8GB', '이엠텍', 614000, 22535, NULL);
INSERT INTO graphic_cards (module_id, chipset, memory_type, memory_capacity, length_mm, recommended_power, uses_16pin, pcie_8pin_count, ports) VALUES (LAST_INSERT_ID(), 'GeForce RTX 4060 Ti', 'GDDR6', 8, 257, 550, 0, 1, 'HDMI 2.1 x1, DP 1.4a x3');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@gpu, '이엠텍 지포스 RTX 4060 Ti STORM X Dual OC 8GB (병행수입)', '이엠텍', 549000, 22535, NULL);
INSERT INTO graphic_cards (module_id, chipset, memory_type, memory_capacity, length_mm, recommended_power, uses_16pin, pcie_8pin_count, ports) VALUES (LAST_INSERT_ID(), 'GeForce RTX 4060 Ti', 'GDDR6', 8, 257, 550, 0, 1, 'HDMI 2.1 x1, DP 1.4a x3');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@gpu, 'MSI 지포스 RTX 4060 Ti 게이밍 X 트리오 16GB (병행수입)', 'MSI', 789000, 23217, NULL);
INSERT INTO graphic_cards (module_id, chipset, memory_type, memory_capacity, length_mm, recommended_power, uses_16pin, pcie_8pin_count, ports) VALUES (LAST_INSERT_ID(), 'GeForce RTX 4060 Ti', 'GDDR6', 16, 292, 550, 0, 1, 'HDMI 2.1 x1, DP 1.4a x3');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@gpu, 'ASUS DUAL 지포스 RTX 4070 OC 화이트 12GB', 'ASUS', 842000, 27053, NULL);
INSERT INTO graphic_cards (module_id, chipset, memory_type, memory_capacity, length_mm, recommended_power, uses_16pin, pcie_8pin_count, ports) VALUES (LAST_INSERT_ID(), 'GeForce RTX 4070', 'GDDR6X', 12, 250, 650, 0, 1, 'HDMI 2.1 x1, DP 1.4a x3');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@gpu, '갤럭시 GALAX 지포스 RTX 4070 SUPER EX 게이머 OC 화이트 12GB', '갤럭시', 1080000, 30410, NULL);
INSERT INTO graphic_cards (module_id, chipset, memory_type, memory_capacity, length_mm, recommended_power, uses_16pin, pcie_8pin_count, ports) VALUES (LAST_INSERT_ID(), 'GeForce RTX 4070 SUPER', 'GDDR6X', 12, 301, 650, 0, 1, 'HDMI 2.1 x1, DP 1.4a x3');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@gpu, '갤럭시 GALAX 지포스 RTX 4070 SUPER EX 게이머 OC 12GB (병행수입)', '갤럭시', 984000, 30410, NULL);
INSERT INTO graphic_cards (module_id, chipset, memory_type, memory_capacity, length_mm, recommended_power, uses_16pin, pcie_8pin_count, ports) VALUES (LAST_INSERT_ID(), 'GeForce RTX 4070 SUPER', 'GDDR6X', 12, 301, 650, 0, 1, 'HDMI 2.1 x1, DP 1.4a x3');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@gpu, 'GIGABYTE 지포스 RTX 4070 Ti SUPER WINDFORCE OC 화이트 16GB', 'GIGABYTE', 1263000, 32067, NULL);
INSERT INTO graphic_cards (module_id, chipset, memory_type, memory_capacity, length_mm, recommended_power, uses_16pin, pcie_8pin_count, ports) VALUES (LAST_INSERT_ID(), 'GeForce RTX 4070 Ti SUPER', 'GDDR6X', 16, 292, 700, 1, 2, 'HDMI 2.1 x1, DP 1.4a x3');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@gpu, 'MSI 지포스 RTX 4080 SUPER 벤투스 3X OC 화이트 16GB', 'MSI', 1828000, 34681, NULL);
INSERT INTO graphic_cards (module_id, chipset, memory_type, memory_capacity, length_mm, recommended_power, uses_16pin, pcie_8pin_count, ports) VALUES (LAST_INSERT_ID(), 'GeForce RTX 4080 SUPER', 'GDDR6X', 16, 330, 750, 1, 3, 'HDMI 2.1 x1, DP 1.4a x3');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@gpu, 'GIGABYTE 지포스 RTX 4090 AORUS MASTER 화이트 24GB', 'GIGABYTE', 3722000, 39412, NULL);
INSERT INTO graphic_cards (module_id, chipset, memory_type, memory_capacity, length_mm, recommended_power, uses_16pin, pcie_8pin_count, ports) VALUES (LAST_INSERT_ID(), 'GeForce RTX 4090', 'GDDR6X', 24, 367, 850, 1, 4, 'HDMI 2.1 x1, DP 1.4a x3');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@gpu, 'ZOTAC GAMING 지포스 RTX 5060 Twin Edge OC 화이트 8GB', 'ZOTAC', 491000, 21543, NULL);
INSERT INTO graphic_cards (module_id, chipset, memory_type, memory_capacity, length_mm, recommended_power, uses_16pin, pcie_8pin_count, ports) VALUES (LAST_INSERT_ID(), 'GeForce RTX 5060', 'GDDR7', 8, 205, 550, 0, 1, 'HDMI 2.1b x1, DP 2.1b x3');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@gpu, 'ASUS TUF Gaming 지포스 RTX 5060 Ti OC 8GB (병행수입)', 'ASUS', 629000, 24820, NULL);
INSERT INTO graphic_cards (module_id, chipset, memory_type, memory_capacity, length_mm, recommended_power, uses_16pin, pcie_8pin_count, ports) VALUES (LAST_INSERT_ID(), 'GeForce RTX 5060 Ti', 'GDDR7', 8, 266, 600, 0, 1, 'HDMI 2.1b x1, DP 2.1b x3');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@gpu, 'GIGABYTE 지포스 RTX 5060 Ti WINDFORCE OC 16GB (병행수입)', 'GIGABYTE', 653000, 24674, NULL);
INSERT INTO graphic_cards (module_id, chipset, memory_type, memory_capacity, length_mm, recommended_power, uses_16pin, pcie_8pin_count, ports) VALUES (LAST_INSERT_ID(), 'GeForce RTX 5060 Ti', 'GDDR7', 16, 232, 600, 0, 1, 'HDMI 2.1b x1, DP 2.1b x3');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@gpu, 'MSI 지포스 RTX 5070 벤투스 3X OC 화이트 12GB', 'MSI', 1008000, 29590, NULL);
INSERT INTO graphic_cards (module_id, chipset, memory_type, memory_capacity, length_mm, recommended_power, uses_16pin, pcie_8pin_count, ports) VALUES (LAST_INSERT_ID(), 'GeForce RTX 5070', 'GDDR7', 12, 282, 650, 1, 2, 'HDMI 2.1b x1, DP 2.1b x3');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@gpu, 'MSI 지포스 RTX 5070 벤투스 3X OC 12GB (병행수입)', 'MSI', 901000, 29590, NULL);
INSERT INTO graphic_cards (module_id, chipset, memory_type, memory_capacity, length_mm, recommended_power, uses_16pin, pcie_8pin_count, ports) VALUES (LAST_INSERT_ID(), 'GeForce RTX 5070', 'GDDR7', 12, 282, 650, 1, 2, 'HDMI 2.1b x1, DP 2.1b x3');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@gpu, 'ASUS ROG STRIX 지포스 RTX 5070 Ti OC 16GB (병행수입)', 'ASUS', 1403000, 33744, NULL);
INSERT INTO graphic_cards (module_id, chipset, memory_type, memory_capacity, length_mm, recommended_power, uses_16pin, pcie_8pin_count, ports) VALUES (LAST_INSERT_ID(), 'GeForce RTX 5070 Ti', 'GDDR7', 16, 336, 750, 1, 3, 'HDMI 2.1b x1, DP 2.1b x3');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@gpu, 'MSI 지포스 RTX 5080 벤투스 3X OC 화이트 16GB', 'MSI', 1873000, 36576, NULL);
INSERT INTO graphic_cards (module_id, chipset, memory_type, memory_capacity, length_mm, recommended_power, uses_16pin, pcie_8pin_count, ports) VALUES (LAST_INSERT_ID(), 'GeForce RTX 5080', 'GDDR7', 16, 354, 850, 1, 3, 'HDMI 2.1b x1, DP 2.1b x3');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@gpu, 'MSI 지포스 RTX 5080 벤투스 3X OC 16GB (병행수입)', 'MSI', 1699000, 36576, NULL);
INSERT INTO graphic_cards (module_id, chipset, memory_type, memory_capacity, length_mm, recommended_power, uses_16pin, pcie_8pin_count, ports) VALUES (LAST_INSERT_ID(), 'GeForce RTX 5080', 'GDDR7', 16, 354, 850, 1, 3, 'HDMI 2.1b x1, DP 2.1b x3');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@gpu, 'MSI 지포스 RTX 5090 게이밍 X 트리오 화이트 32GB', 'MSI', 4874000, 40334, NULL);
INSERT INTO graphic_cards (module_id, chipset, memory_type, memory_capacity, length_mm, recommended_power, uses_16pin, pcie_8pin_count, ports) VALUES (LAST_INSERT_ID(), 'GeForce RTX 5090', 'GDDR7', 32, 392, 1000, 1, 4, 'HDMI 2.1b x1, DP 2.1b x3');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@gpu, 'MSI 지포스 RTX 5090 게이밍 X 트리오 32GB (병행수입)', 'MSI', 4390000, 40334, NULL);
INSERT INTO graphic_cards (module_id, chipset, memory_type, memory_capacity, length_mm, recommended_power, uses_16pin, pcie_8pin_count, ports) VALUES (LAST_INSERT_ID(), 'GeForce RTX 5090', 'GDDR7', 32, 392, 1000, 1, 4, 'HDMI 2.1b x1, DP 2.1b x3');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@gpu, 'SAPPHIRE 라데온 RX 6600 NITRO+ 화이트 8GB', 'SAPPHIRE', 353000, 15426, NULL);
INSERT INTO graphic_cards (module_id, chipset, memory_type, memory_capacity, length_mm, recommended_power, uses_16pin, pcie_8pin_count, ports) VALUES (LAST_INSERT_ID(), 'Radeon RX 6600', 'GDDR6', 8, 239, 500, 0, 1, 'HDMI 2.1 x1, DP 2.1 x2');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@gpu, 'SAPPHIRE 라데온 RX 6600 NITRO+ 8GB (병행수입)', 'SAPPHIRE', 313000, 15426, NULL);
INSERT INTO graphic_cards (module_id, chipset, memory_type, memory_capacity, length_mm, recommended_power, uses_16pin, pcie_8pin_count, ports) VALUES (LAST_INSERT_ID(), 'Radeon RX 6600', 'GDDR6', 8, 239, 500, 0, 1, 'HDMI 2.1 x1, DP 2.1 x2');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@gpu, 'ASRock 라데온 RX 7600 Challenger OC 화이트 8GB', 'ASRock', 385000, 16500, NULL);
INSERT INTO graphic_cards (module_id, chipset, memory_type, memory_capacity, length_mm, recommended_power, uses_16pin, pcie_8pin_count, ports) VALUES (LAST_INSERT_ID(), 'Radeon RX 7600', 'GDDR6', 8, 231, 550, 0, 1, 'HDMI 2.1 x1, DP 2.1 x2');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@gpu, 'ASRock 라데온 RX 7600 Challenger OC 8GB (병행수입)', 'ASRock', 338000, 16500, NULL);
INSERT INTO graphic_cards (module_id, chipset, memory_type, memory_capacity, length_mm, recommended_power, uses_16pin, pcie_8pin_count, ports) VALUES (LAST_INSERT_ID(), 'Radeon RX 7600', 'GDDR6', 8, 231, 550, 0, 1, 'HDMI 2.1 x1, DP 2.1 x2');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@gpu, 'SAPPHIRE 라데온 RX 7600 XT PULSE 화이트 16GB', 'SAPPHIRE', 478000, 17303, NULL);
INSERT INTO graphic_cards (module_id, chipset, memory_type, memory_capacity, length_mm, recommended_power, uses_16pin, pcie_8pin_count, ports) VALUES (LAST_INSERT_ID(), 'Radeon RX 7600 XT', 'GDDR6', 16, 251, 600, 0, 2, 'HDMI 2.1 x1, DP 2.1 x2');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@gpu, 'GIGABYTE 라데온 RX 7700 XT GAMING OC 12GB (병행수입)', 'GIGABYTE', 592000, 21960, NULL);
INSERT INTO graphic_cards (module_id, chipset, memory_type, memory_capacity, length_mm, recommended_power, uses_16pin, pcie_8pin_count, ports) VALUES (LAST_INSERT_ID(), 'Radeon RX 7700 XT', 'GDDR6', 12, 289, 700, 0, 2, 'HDMI 2.1 x1, DP 2.1 x2');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@gpu, 'ASRock 라데온 RX 7800 XT Challenger OC 16GB (병행수입)', 'ASRock', 693000, 24496, NULL);
INSERT INTO graphic_cards (module_id, chipset, memory_type, memory_capacity, length_mm, recommended_power, uses_16pin, pcie_8pin_count, ports) VALUES (LAST_INSERT_ID(), 'Radeon RX 7800 XT', 'GDDR6', 16, 271, 700, 0, 2, 'HDMI 2.1 x1, DP 2.1 x2');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@gpu, 'PowerColor 라데온 RX 7900 GRE Red Devil 화이트 16GB', 'PowerColor', 961000, 26402, NULL);
INSERT INTO graphic_cards (module_id, chipset, memory_type, memory_capacity, length_mm, recommended_power, uses_16pin, pcie_8pin_count, ports) VALUES (LAST_INSERT_ID(), 'Radeon RX 7900 GRE', 'GDDR6', 16, 334, 700, 0, 2, 'HDMI 2.1 x1, DP 2.1 x2');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@gpu, 'PowerColor 라데온 RX 7900 GRE Red Devil 16GB (병행수입)', 'PowerColor', 867000, 26402, NULL);
INSERT INTO graphic_cards (module_id, chipset, memory_type, memory_capacity, length_mm, recommended_power, uses_16pin, pcie_8pin_count, ports) VALUES (LAST_INSERT_ID(), 'Radeon RX 7900 GRE', 'GDDR6', 16, 334, 700, 0, 2, 'HDMI 2.1 x1, DP 2.1 x2');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@gpu, 'PowerColor 라데온 RX 7900 XT Hellhound 화이트 20GB', 'PowerColor', 1144000, 29100, NULL);
INSERT INTO graphic_cards (module_id, chipset, memory_type, memory_capacity, length_mm, recommended_power, uses_16pin, pcie_8pin_count, ports) VALUES (LAST_INSERT_ID(), 'Radeon RX 7900 XT', 'GDDR6', 20, 331, 750, 0, 2, 'HDMI 2.1 x1, DP 2.1 x2');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@gpu, 'PowerColor 라데온 RX 7900 XT Hellhound 20GB (병행수입)', 'PowerColor', 1000000, 29100, NULL);
INSERT INTO graphic_cards (module_id, chipset, memory_type, memory_capacity, length_mm, recommended_power, uses_16pin, pcie_8pin_count, ports) VALUES (LAST_INSERT_ID(), 'Radeon RX 7900 XT', 'GDDR6', 20, 331, 750, 0, 2, 'HDMI 2.1 x1, DP 2.1 x2');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@gpu, 'PowerColor 라데온 RX 7900 XTX Fighter 화이트 24GB', 'PowerColor', 1323000, 31012, NULL);
INSERT INTO graphic_cards (module_id, chipset, memory_type, memory_capacity, length_mm, recommended_power, uses_16pin, pcie_8pin_count, ports) VALUES (LAST_INSERT_ID(), 'Radeon RX 7900 XTX', 'GDDR6', 24, 314, 800, 0, 2, 'HDMI 2.1 x1, DP 2.1 x2');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@gpu, 'PowerColor 라데온 RX 7900 XTX Fighter 24GB (병행수입)', 'PowerColor', 1198000, 31012, NULL);
INSERT INTO graphic_cards (module_id, chipset, memory_type, memory_capacity, length_mm, recommended_power, uses_16pin, pcie_8pin_count, ports) VALUES (LAST_INSERT_ID(), 'Radeon RX 7900 XTX', 'GDDR6', 24, 314, 800, 0, 2, 'HDMI 2.1 x1, DP 2.1 x2');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@gpu, 'SAPPHIRE 라데온 RX 9060 XT NITRO+ 화이트 16GB', 'SAPPHIRE', 659000, 21009, NULL);
INSERT INTO graphic_cards (module_id, chipset, memory_type, memory_capacity, length_mm, recommended_power, uses_16pin, pcie_8pin_count, ports) VALUES (LAST_INSERT_ID(), 'Radeon RX 9060 XT', 'GDDR6', 16, 277, 500, 0, 1, 'HDMI 2.1b x1, DP 2.1a x2');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@gpu, 'ASRock 라데온 RX 9070 Challenger OC 화이트 16GB', 'ASRock', 917000, 26249, NULL);
INSERT INTO graphic_cards (module_id, chipset, memory_type, memory_capacity, length_mm, recommended_power, uses_16pin, pcie_8pin_count, ports) VALUES (LAST_INSERT_ID(), 'Radeon RX 9070', 'GDDR6', 16, 286, 650, 0, 2, 'HDMI 2.1b x1, DP 2.1a x2');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@gpu, 'ASRock 라데온 RX 9070 Challenger OC 16GB (병행수입)', 'ASRock', 830000, 26249, NULL);
INSERT INTO graphic_cards (module_id, chipset, memory_type, memory_capacity, length_mm, recommended_power, uses_16pin, pcie_8pin_count, ports) VALUES (LAST_INSERT_ID(), 'Radeon RX 9070', 'GDDR6', 16, 286, 650, 0, 2, 'HDMI 2.1b x1, DP 2.1a x2');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@gpu, 'SAPPHIRE 라데온 RX 9070 XT PULSE 화이트 16GB', 'SAPPHIRE', 1046000, 29229, NULL);
INSERT INTO graphic_cards (module_id, chipset, memory_type, memory_capacity, length_mm, recommended_power, uses_16pin, pcie_8pin_count, ports) VALUES (LAST_INSERT_ID(), 'Radeon RX 9070 XT', 'GDDR6', 16, 308, 750, 0, 2, 'HDMI 2.1b x1, DP 2.1a x2');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@gpu, 'SAPPHIRE 라데온 RX 9070 XT PULSE 16GB (병행수입)', 'SAPPHIRE', 928000, 29229, NULL);
INSERT INTO graphic_cards (module_id, chipset, memory_type, memory_capacity, length_mm, recommended_power, uses_16pin, pcie_8pin_count, ports) VALUES (LAST_INSERT_ID(), 'Radeon RX 9070 XT', 'GDDR6', 16, 308, 750, 0, 2, 'HDMI 2.1b x1, DP 2.1a x2');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@gpu, 'ASRock 인텔 Arc A750 Challenger OC 8GB (병행수입)', 'ASRock', 255000, 12515, NULL);
INSERT INTO graphic_cards (module_id, chipset, memory_type, memory_capacity, length_mm, recommended_power, uses_16pin, pcie_8pin_count, ports) VALUES (LAST_INSERT_ID(), 'Intel Arc A750', 'GDDR6', 8, 274, 600, 0, 2, 'HDMI 2.1 x1, DP 2.0 x3');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@gpu, 'ASRock 인텔 Arc A770 Steel Legend 화이트 16GB', 'ASRock', 448000, 13909, NULL);
INSERT INTO graphic_cards (module_id, chipset, memory_type, memory_capacity, length_mm, recommended_power, uses_16pin, pcie_8pin_count, ports) VALUES (LAST_INSERT_ID(), 'Intel Arc A770', 'GDDR6', 16, 304, 650, 0, 2, 'HDMI 2.1 x1, DP 2.0 x3');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@gpu, 'Sparkle 인텔 Arc B570 TITAN OC 화이트 10GB', 'Sparkle', 342000, 13679, NULL);
INSERT INTO graphic_cards (module_id, chipset, memory_type, memory_capacity, length_mm, recommended_power, uses_16pin, pcie_8pin_count, ports) VALUES (LAST_INSERT_ID(), 'Intel Arc B570', 'GDDR6', 10, 302, 550, 0, 1, 'HDMI 2.1 x1, DP 2.0 x3');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@gpu, 'ASRock 인텔 Arc B580 Challenger OC 화이트 12GB', 'ASRock', 397000, 15170, NULL);
INSERT INTO graphic_cards (module_id, chipset, memory_type, memory_capacity, length_mm, recommended_power, uses_16pin, pcie_8pin_count, ports) VALUES (LAST_INSERT_ID(), 'Intel Arc B580', 'GDDR6', 12, 270, 600, 0, 1, 'HDMI 2.1 x1, DP 2.0 x3');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@gpu, 'ASRock 인텔 Arc B580 Challenger OC 12GB (병행수입)', 'ASRock', 354000, 15170, NULL);
INSERT INTO graphic_cards (module_id, chipset, memory_type, memory_capacity, length_mm, recommended_power, uses_16pin, pcie_8pin_count, ports) VALUES (LAST_INSERT_ID(), 'Intel Arc B580', 'GDDR6', 12, 270, 600, 0, 1, 'HDMI 2.1 x1, DP 2.0 x3');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@gpu, 'ASUS DUAL 지포스 RTX 3050 OC 화이트 8GB', 'ASUS', 316000, 12841, NULL);
INSERT INTO graphic_cards (module_id, chipset, memory_type, memory_capacity, length_mm, recommended_power, uses_16pin, pcie_8pin_count, ports) VALUES (LAST_INSERT_ID(), 'GeForce RTX 3050', 'GDDR6', 8, 200, 550, 0, 1, 'HDMI 2.1 x1, DP 1.4a x3');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@gpu, 'ASUS DUAL 지포스 RTX 3050 OC 8GB (병행수입)', 'ASUS', 291000, 12841, NULL);
INSERT INTO graphic_cards (module_id, chipset, memory_type, memory_capacity, length_mm, recommended_power, uses_16pin, pcie_8pin_count, ports) VALUES (LAST_INSERT_ID(), 'GeForce RTX 3050', 'GDDR6', 8, 200, 550, 0, 1, 'HDMI 2.1 x1, DP 1.4a x3');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@gpu, '갤럭시 GALAX 지포스 RTX 3060 EX 게이머 OC 화이트 12GB', '갤럭시', 439000, 17252, NULL);
INSERT INTO graphic_cards (module_id, chipset, memory_type, memory_capacity, length_mm, recommended_power, uses_16pin, pcie_8pin_count, ports) VALUES (LAST_INSERT_ID(), 'GeForce RTX 3060', 'GDDR6', 12, 243, 550, 0, 1, 'HDMI 2.1 x1, DP 1.4a x3');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@gpu, 'MSI 지포스 RTX 4060 벤투스 2X OC 8GB (병행수입)', 'MSI', 383000, 19572, NULL);
INSERT INTO graphic_cards (module_id, chipset, memory_type, memory_capacity, length_mm, recommended_power, uses_16pin, pcie_8pin_count, ports) VALUES (LAST_INSERT_ID(), 'GeForce RTX 4060', 'GDDR6', 8, 204, 550, 0, 1, 'HDMI 2.1 x1, DP 1.4a x3');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@gpu, 'GIGABYTE 지포스 RTX 4060 Ti AORUS MASTER 화이트 16GB', 'GIGABYTE', 842000, 23366, NULL);
INSERT INTO graphic_cards (module_id, chipset, memory_type, memory_capacity, length_mm, recommended_power, uses_16pin, pcie_8pin_count, ports) VALUES (LAST_INSERT_ID(), 'GeForce RTX 4060 Ti', 'GDDR6', 16, 287, 550, 0, 1, 'HDMI 2.1 x1, DP 1.4a x3');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@gpu, 'ZOTAC GAMING 지포스 RTX 4070 Twin Edge OC 화이트 12GB', 'ZOTAC', 846000, 27024, NULL);
INSERT INTO graphic_cards (module_id, chipset, memory_type, memory_capacity, length_mm, recommended_power, uses_16pin, pcie_8pin_count, ports) VALUES (LAST_INSERT_ID(), 'GeForce RTX 4070', 'GDDR6X', 12, 268, 650, 0, 1, 'HDMI 2.1 x1, DP 1.4a x3');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@gpu, 'ZOTAC GAMING 지포스 RTX 4070 Twin Edge OC 12GB (병행수입)', 'ZOTAC', 771000, 27024, NULL);
INSERT INTO graphic_cards (module_id, chipset, memory_type, memory_capacity, length_mm, recommended_power, uses_16pin, pcie_8pin_count, ports) VALUES (LAST_INSERT_ID(), 'GeForce RTX 4070', 'GDDR6X', 12, 268, 650, 0, 1, 'HDMI 2.1 x1, DP 1.4a x3');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@gpu, 'GIGABYTE 지포스 RTX 4070 Ti SUPER EAGLE OC 화이트 16GB', 'GIGABYTE', 1330000, 32236, NULL);
INSERT INTO graphic_cards (module_id, chipset, memory_type, memory_capacity, length_mm, recommended_power, uses_16pin, pcie_8pin_count, ports) VALUES (LAST_INSERT_ID(), 'GeForce RTX 4070 Ti SUPER', 'GDDR6X', 16, 321, 700, 1, 2, 'HDMI 2.1 x1, DP 1.4a x3');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@gpu, 'GIGABYTE 지포스 RTX 4070 Ti SUPER EAGLE OC 16GB (병행수입)', 'GIGABYTE', 1202000, 32236, NULL);
INSERT INTO graphic_cards (module_id, chipset, memory_type, memory_capacity, length_mm, recommended_power, uses_16pin, pcie_8pin_count, ports) VALUES (LAST_INSERT_ID(), 'GeForce RTX 4070 Ti SUPER', 'GDDR6X', 16, 321, 700, 1, 2, 'HDMI 2.1 x1, DP 1.4a x3');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@gpu, '갤럭시 GALAX 지포스 RTX 4080 SUPER EX 게이머 OC 화이트 16GB', '갤럭시', 1772000, 34692, NULL);
INSERT INTO graphic_cards (module_id, chipset, memory_type, memory_capacity, length_mm, recommended_power, uses_16pin, pcie_8pin_count, ports) VALUES (LAST_INSERT_ID(), 'GeForce RTX 4080 SUPER', 'GDDR6X', 16, 329, 750, 1, 3, 'HDMI 2.1 x1, DP 1.4a x3');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@gpu, '갤럭시 GALAX 지포스 RTX 4080 SUPER EX 게이머 OC 16GB (병행수입)', '갤럭시', 1588000, 34692, NULL);
INSERT INTO graphic_cards (module_id, chipset, memory_type, memory_capacity, length_mm, recommended_power, uses_16pin, pcie_8pin_count, ports) VALUES (LAST_INSERT_ID(), 'GeForce RTX 4080 SUPER', 'GDDR6X', 16, 329, 750, 1, 3, 'HDMI 2.1 x1, DP 1.4a x3');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@gpu, 'ASUS ROG STRIX 지포스 RTX 4090 OC 화이트 24GB', 'ASUS', 3603000, 39379, NULL);
INSERT INTO graphic_cards (module_id, chipset, memory_type, memory_capacity, length_mm, recommended_power, uses_16pin, pcie_8pin_count, ports) VALUES (LAST_INSERT_ID(), 'GeForce RTX 4090', 'GDDR6X', 24, 367, 850, 1, 4, 'HDMI 2.1 x1, DP 1.4a x3');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@gpu, '이엠텍 지포스 RTX 5060 STORM X Dual OC 8GB (병행수입)', '이엠텍', 415000, 21532, NULL);
INSERT INTO graphic_cards (module_id, chipset, memory_type, memory_capacity, length_mm, recommended_power, uses_16pin, pcie_8pin_count, ports) VALUES (LAST_INSERT_ID(), 'GeForce RTX 5060', 'GDDR7', 8, 209, 550, 0, 1, 'HDMI 2.1b x1, DP 2.1b x3');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@gpu, 'MSI 지포스 RTX 5060 Ti 게이밍 X 트리오 화이트 8GB', 'MSI', 698000, 24787, NULL);
INSERT INTO graphic_cards (module_id, chipset, memory_type, memory_capacity, length_mm, recommended_power, uses_16pin, pcie_8pin_count, ports) VALUES (LAST_INSERT_ID(), 'GeForce RTX 5060 Ti', 'GDDR7', 8, 278, 600, 0, 1, 'HDMI 2.1b x1, DP 2.1b x3');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@gpu, 'ASUS DUAL 지포스 RTX 5060 Ti OC 화이트 16GB', 'ASUS', 712000, 24565, NULL);
INSERT INTO graphic_cards (module_id, chipset, memory_type, memory_capacity, length_mm, recommended_power, uses_16pin, pcie_8pin_count, ports) VALUES (LAST_INSERT_ID(), 'GeForce RTX 5060 Ti', 'GDDR7', 16, 223, 600, 0, 1, 'HDMI 2.1b x1, DP 2.1b x3');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@gpu, '갤럭시 GALAX 지포스 RTX 5070 EX 게이머 OC 화이트 12GB', '갤럭시', 1044000, 29584, NULL);
INSERT INTO graphic_cards (module_id, chipset, memory_type, memory_capacity, length_mm, recommended_power, uses_16pin, pcie_8pin_count, ports) VALUES (LAST_INSERT_ID(), 'GeForce RTX 5070', 'GDDR7', 12, 298, 650, 1, 2, 'HDMI 2.1b x1, DP 2.1b x3');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@gpu, 'GIGABYTE 지포스 RTX 5070 Ti WINDFORCE OC 화이트 16GB', 'GIGABYTE', 1367000, 33030, NULL);
INSERT INTO graphic_cards (module_id, chipset, memory_type, memory_capacity, length_mm, recommended_power, uses_16pin, pcie_8pin_count, ports) VALUES (LAST_INSERT_ID(), 'GeForce RTX 5070 Ti', 'GDDR7', 16, 308, 750, 1, 3, 'HDMI 2.1b x1, DP 2.1b x3');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@gpu, '갤럭시 GALAX 지포스 RTX 5080 EX 게이머 OC 화이트 16GB', '갤럭시', 1920000, 36707, NULL);
INSERT INTO graphic_cards (module_id, chipset, memory_type, memory_capacity, length_mm, recommended_power, uses_16pin, pcie_8pin_count, ports) VALUES (LAST_INSERT_ID(), 'GeForce RTX 5080', 'GDDR7', 16, 349, 850, 1, 3, 'HDMI 2.1b x1, DP 2.1b x3');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@gpu, '갤럭시 GALAX 지포스 RTX 5080 EX 게이머 OC 16GB (병행수입)', '갤럭시', 1731000, 36707, NULL);
INSERT INTO graphic_cards (module_id, chipset, memory_type, memory_capacity, length_mm, recommended_power, uses_16pin, pcie_8pin_count, ports) VALUES (LAST_INSERT_ID(), 'GeForce RTX 5080', 'GDDR7', 16, 349, 850, 1, 3, 'HDMI 2.1b x1, DP 2.1b x3');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@gpu, 'GIGABYTE 지포스 RTX 5090 AORUS MASTER 화이트 32GB', 'GIGABYTE', 5025000, 40228, NULL);
INSERT INTO graphic_cards (module_id, chipset, memory_type, memory_capacity, length_mm, recommended_power, uses_16pin, pcie_8pin_count, ports) VALUES (LAST_INSERT_ID(), 'GeForce RTX 5090', 'GDDR7', 32, 383, 1000, 1, 4, 'HDMI 2.1b x1, DP 2.1b x3');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@gpu, 'GIGABYTE 지포스 RTX 5090 AORUS MASTER 32GB (병행수입)', 'GIGABYTE', 4561000, 40228, NULL);
INSERT INTO graphic_cards (module_id, chipset, memory_type, memory_capacity, length_mm, recommended_power, uses_16pin, pcie_8pin_count, ports) VALUES (LAST_INSERT_ID(), 'GeForce RTX 5090', 'GDDR7', 32, 383, 1000, 1, 4, 'HDMI 2.1b x1, DP 2.1b x3');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@gpu, 'PowerColor 라데온 RX 6600 Red Devil 화이트 8GB', 'PowerColor', 358000, 15450, NULL);
INSERT INTO graphic_cards (module_id, chipset, memory_type, memory_capacity, length_mm, recommended_power, uses_16pin, pcie_8pin_count, ports) VALUES (LAST_INSERT_ID(), 'Radeon RX 6600', 'GDDR6', 8, 240, 500, 0, 1, 'HDMI 2.1 x1, DP 2.1 x2');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@gpu, 'PowerColor 라데온 RX 7600 Hellhound 화이트 8GB', 'PowerColor', 420000, 16555, NULL);
INSERT INTO graphic_cards (module_id, chipset, memory_type, memory_capacity, length_mm, recommended_power, uses_16pin, pcie_8pin_count, ports) VALUES (LAST_INSERT_ID(), 'Radeon RX 7600', 'GDDR6', 8, 253, 550, 0, 1, 'HDMI 2.1 x1, DP 2.1 x2');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@gpu, 'XFX 라데온 RX 7600 XT SPEEDSTER SWFT 210 화이트 16GB', 'XFX', 502000, 17202, NULL);
INSERT INTO graphic_cards (module_id, chipset, memory_type, memory_capacity, length_mm, recommended_power, uses_16pin, pcie_8pin_count, ports) VALUES (LAST_INSERT_ID(), 'Radeon RX 7600 XT', 'GDDR6', 16, 242, 600, 0, 2, 'HDMI 2.1 x1, DP 2.1 x2');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@gpu, 'XFX 라데온 RX 7600 XT SPEEDSTER SWFT 210 16GB (병행수입)', 'XFX', 453000, 17202, NULL);
INSERT INTO graphic_cards (module_id, chipset, memory_type, memory_capacity, length_mm, recommended_power, uses_16pin, pcie_8pin_count, ports) VALUES (LAST_INSERT_ID(), 'Radeon RX 7600 XT', 'GDDR6', 16, 242, 600, 0, 2, 'HDMI 2.1 x1, DP 2.1 x2');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@gpu, 'SAPPHIRE 라데온 RX 7700 XT NITRO+ 화이트 12GB', 'SAPPHIRE', 740000, 22150, NULL);
INSERT INTO graphic_cards (module_id, chipset, memory_type, memory_capacity, length_mm, recommended_power, uses_16pin, pcie_8pin_count, ports) VALUES (LAST_INSERT_ID(), 'Radeon RX 7700 XT', 'GDDR6', 12, 304, 700, 0, 2, 'HDMI 2.1 x1, DP 2.1 x2');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@gpu, 'SAPPHIRE 라데온 RX 7700 XT NITRO+ 12GB (병행수입)', 'SAPPHIRE', 661000, 22150, NULL);
INSERT INTO graphic_cards (module_id, chipset, memory_type, memory_capacity, length_mm, recommended_power, uses_16pin, pcie_8pin_count, ports) VALUES (LAST_INSERT_ID(), 'Radeon RX 7700 XT', 'GDDR6', 12, 304, 700, 0, 2, 'HDMI 2.1 x1, DP 2.1 x2');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@gpu, 'PowerColor 라데온 RX 7800 XT Hellhound 화이트 16GB', 'PowerColor', 796000, 24735, NULL);
INSERT INTO graphic_cards (module_id, chipset, memory_type, memory_capacity, length_mm, recommended_power, uses_16pin, pcie_8pin_count, ports) VALUES (LAST_INSERT_ID(), 'Radeon RX 7800 XT', 'GDDR6', 16, 290, 700, 0, 2, 'HDMI 2.1 x1, DP 2.1 x2');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@gpu, 'SAPPHIRE 라데온 RX 7900 GRE PULSE 화이트 16GB', 'SAPPHIRE', 834000, 25793, NULL);
INSERT INTO graphic_cards (module_id, chipset, memory_type, memory_capacity, length_mm, recommended_power, uses_16pin, pcie_8pin_count, ports) VALUES (LAST_INSERT_ID(), 'Radeon RX 7900 GRE', 'GDDR6', 16, 276, 700, 0, 2, 'HDMI 2.1 x1, DP 2.1 x2');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@gpu, 'GIGABYTE 라데온 RX 7900 XT GAMING OC 화이트 20GB', 'GIGABYTE', 1158000, 29265, NULL);
INSERT INTO graphic_cards (module_id, chipset, memory_type, memory_capacity, length_mm, recommended_power, uses_16pin, pcie_8pin_count, ports) VALUES (LAST_INSERT_ID(), 'Radeon RX 7900 XT', 'GDDR6', 20, 324, 750, 0, 2, 'HDMI 2.1 x1, DP 2.1 x2');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@gpu, 'GIGABYTE 라데온 RX 7900 XT GAMING OC 20GB (병행수입)', 'GIGABYTE', 1017000, 29265, NULL);
INSERT INTO graphic_cards (module_id, chipset, memory_type, memory_capacity, length_mm, recommended_power, uses_16pin, pcie_8pin_count, ports) VALUES (LAST_INSERT_ID(), 'Radeon RX 7900 XT', 'GDDR6', 20, 324, 750, 0, 2, 'HDMI 2.1 x1, DP 2.1 x2');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@gpu, 'ASRock 라데온 RX 7900 XTX Challenger OC 화이트 24GB', 'ASRock', 1372000, 30936, NULL);
INSERT INTO graphic_cards (module_id, chipset, memory_type, memory_capacity, length_mm, recommended_power, uses_16pin, pcie_8pin_count, ports) VALUES (LAST_INSERT_ID(), 'Radeon RX 7900 XTX', 'GDDR6', 24, 319, 800, 0, 2, 'HDMI 2.1 x1, DP 2.1 x2');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@gpu, 'PowerColor 라데온 RX 9060 XT Red Devil 화이트 16GB', 'PowerColor', 651000, 21074, NULL);
INSERT INTO graphic_cards (module_id, chipset, memory_type, memory_capacity, length_mm, recommended_power, uses_16pin, pcie_8pin_count, ports) VALUES (LAST_INSERT_ID(), 'Radeon RX 9060 XT', 'GDDR6', 16, 288, 500, 0, 1, 'HDMI 2.1b x1, DP 2.1a x2');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@gpu, 'PowerColor 라데온 RX 9060 XT Red Devil 16GB (병행수입)', 'PowerColor', 581000, 21074, NULL);
INSERT INTO graphic_cards (module_id, chipset, memory_type, memory_capacity, length_mm, recommended_power, uses_16pin, pcie_8pin_count, ports) VALUES (LAST_INSERT_ID(), 'Radeon RX 9060 XT', 'GDDR6', 16, 288, 500, 0, 1, 'HDMI 2.1b x1, DP 2.1a x2');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@gpu, 'PowerColor 라데온 RX 9070 Hellhound 화이트 16GB', 'PowerColor', 974000, 26763, NULL);
INSERT INTO graphic_cards (module_id, chipset, memory_type, memory_capacity, length_mm, recommended_power, uses_16pin, pcie_8pin_count, ports) VALUES (LAST_INSERT_ID(), 'Radeon RX 9070', 'GDDR6', 16, 314, 650, 0, 2, 'HDMI 2.1b x1, DP 2.1a x2');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@gpu, 'PowerColor 라데온 RX 9070 Hellhound 16GB (병행수입)', 'PowerColor', 881000, 26763, NULL);
INSERT INTO graphic_cards (module_id, chipset, memory_type, memory_capacity, length_mm, recommended_power, uses_16pin, pcie_8pin_count, ports) VALUES (LAST_INSERT_ID(), 'Radeon RX 9070', 'GDDR6', 16, 314, 650, 0, 2, 'HDMI 2.1b x1, DP 2.1a x2');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@gpu, 'PowerColor 라데온 RX 9070 XT Fighter 화이트 16GB', 'PowerColor', 1020000, 29570, NULL);
INSERT INTO graphic_cards (module_id, chipset, memory_type, memory_capacity, length_mm, recommended_power, uses_16pin, pcie_8pin_count, ports) VALUES (LAST_INSERT_ID(), 'Radeon RX 9070 XT', 'GDDR6', 16, 300, 750, 0, 2, 'HDMI 2.1b x1, DP 2.1a x2');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@gpu, 'Sparkle 인텔 Arc A750 TITAN OC 화이트 8GB', 'Sparkle', 317000, 12666, NULL);
INSERT INTO graphic_cards (module_id, chipset, memory_type, memory_capacity, length_mm, recommended_power, uses_16pin, pcie_8pin_count, ports) VALUES (LAST_INSERT_ID(), 'Intel Arc A750', 'GDDR6', 8, 294, 600, 0, 2, 'HDMI 2.1 x1, DP 2.0 x3');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@gpu, 'ASRock 인텔 Arc A770 Challenger OC 화이트 16GB', 'ASRock', 403000, 13687, NULL);
INSERT INTO graphic_cards (module_id, chipset, memory_type, memory_capacity, length_mm, recommended_power, uses_16pin, pcie_8pin_count, ports) VALUES (LAST_INSERT_ID(), 'Intel Arc A770', 'GDDR6', 16, 280, 650, 0, 2, 'HDMI 2.1 x1, DP 2.0 x3');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@gpu, 'ASRock 인텔 Arc A770 Challenger OC 16GB (병행수입)', 'ASRock', 369000, 13687, NULL);
INSERT INTO graphic_cards (module_id, chipset, memory_type, memory_capacity, length_mm, recommended_power, uses_16pin, pcie_8pin_count, ports) VALUES (LAST_INSERT_ID(), 'Intel Arc A770', 'GDDR6', 16, 280, 650, 0, 2, 'HDMI 2.1 x1, DP 2.0 x3');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@gpu, 'ASRock 인텔 Arc B570 Steel Legend 화이트 10GB', 'ASRock', 354000, 13665, NULL);
INSERT INTO graphic_cards (module_id, chipset, memory_type, memory_capacity, length_mm, recommended_power, uses_16pin, pcie_8pin_count, ports) VALUES (LAST_INSERT_ID(), 'Intel Arc B570', 'GDDR6', 10, 288, 550, 0, 1, 'HDMI 2.1 x1, DP 2.0 x3');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@gpu, 'ASRock 인텔 Arc B570 Steel Legend 10GB (병행수입)', 'ASRock', 313000, 13665, NULL);
INSERT INTO graphic_cards (module_id, chipset, memory_type, memory_capacity, length_mm, recommended_power, uses_16pin, pcie_8pin_count, ports) VALUES (LAST_INSERT_ID(), 'Intel Arc B570', 'GDDR6', 10, 288, 550, 0, 1, 'HDMI 2.1 x1, DP 2.0 x3');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@gpu, 'Sparkle 인텔 Arc B580 TITAN OC 화이트 12GB', 'Sparkle', 426000, 15301, NULL);
INSERT INTO graphic_cards (module_id, chipset, memory_type, memory_capacity, length_mm, recommended_power, uses_16pin, pcie_8pin_count, ports) VALUES (LAST_INSERT_ID(), 'Intel Arc B580', 'GDDR6', 12, 294, 600, 0, 1, 'HDMI 2.1 x1, DP 2.0 x3');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@gpu, 'Sparkle 인텔 Arc B580 TITAN OC 12GB (병행수입)', 'Sparkle', 375000, 15301, NULL);
INSERT INTO graphic_cards (module_id, chipset, memory_type, memory_capacity, length_mm, recommended_power, uses_16pin, pcie_8pin_count, ports) VALUES (LAST_INSERT_ID(), 'Intel Arc B580', 'GDDR6', 12, 294, 600, 0, 1, 'HDMI 2.1 x1, DP 2.0 x3');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@gpu, 'ZOTAC GAMING 지포스 RTX 3050 Twin Edge OC 화이트 8GB', 'ZOTAC', 302000, 12819, NULL);
INSERT INTO graphic_cards (module_id, chipset, memory_type, memory_capacity, length_mm, recommended_power, uses_16pin, pcie_8pin_count, ports) VALUES (LAST_INSERT_ID(), 'GeForce RTX 3050', 'GDDR6', 8, 204, 550, 0, 1, 'HDMI 2.1 x1, DP 1.4a x3');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@gpu, 'ZOTAC GAMING 지포스 RTX 3050 Twin Edge OC 8GB (병행수입)', 'ZOTAC', 269000, 12819, NULL);
INSERT INTO graphic_cards (module_id, chipset, memory_type, memory_capacity, length_mm, recommended_power, uses_16pin, pcie_8pin_count, ports) VALUES (LAST_INSERT_ID(), 'GeForce RTX 3050', 'GDDR6', 8, 204, 550, 0, 1, 'HDMI 2.1 x1, DP 1.4a x3');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@gpu, 'ASUS TUF Gaming 지포스 RTX 3060 OC 화이트 12GB', 'ASUS', 483000, 17458, NULL);
INSERT INTO graphic_cards (module_id, chipset, memory_type, memory_capacity, length_mm, recommended_power, uses_16pin, pcie_8pin_count, ports) VALUES (LAST_INSERT_ID(), 'GeForce RTX 3060', 'GDDR6', 12, 269, 550, 0, 1, 'HDMI 2.1 x1, DP 1.4a x3');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@gpu, 'ASUS TUF Gaming 지포스 RTX 3060 OC 12GB (병행수입)', 'ASUS', 444000, 17458, NULL);
INSERT INTO graphic_cards (module_id, chipset, memory_type, memory_capacity, length_mm, recommended_power, uses_16pin, pcie_8pin_count, ports) VALUES (LAST_INSERT_ID(), 'GeForce RTX 3060', 'GDDR6', 12, 269, 550, 0, 1, 'HDMI 2.1 x1, DP 1.4a x3');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@gpu, 'GIGABYTE 지포스 RTX 4060 WINDFORCE OC 화이트 8GB', 'GIGABYTE', 442000, 19447, NULL);
INSERT INTO graphic_cards (module_id, chipset, memory_type, memory_capacity, length_mm, recommended_power, uses_16pin, pcie_8pin_count, ports) VALUES (LAST_INSERT_ID(), 'GeForce RTX 4060', 'GDDR6', 8, 194, 550, 0, 1, 'HDMI 2.1 x1, DP 1.4a x3');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@gpu, 'GIGABYTE 지포스 RTX 4060 WINDFORCE OC 8GB (병행수입)', 'GIGABYTE', 399000, 19447, NULL);
INSERT INTO graphic_cards (module_id, chipset, memory_type, memory_capacity, length_mm, recommended_power, uses_16pin, pcie_8pin_count, ports) VALUES (LAST_INSERT_ID(), 'GeForce RTX 4060', 'GDDR6', 8, 194, 550, 0, 1, 'HDMI 2.1 x1, DP 1.4a x3');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@gpu, 'MSI 지포스 RTX 4060 Ti 벤투스 3X OC 화이트 8GB', 'MSI', 637000, 22732, NULL);
INSERT INTO graphic_cards (module_id, chipset, memory_type, memory_capacity, length_mm, recommended_power, uses_16pin, pcie_8pin_count, ports) VALUES (LAST_INSERT_ID(), 'GeForce RTX 4060 Ti', 'GDDR6', 8, 274, 550, 0, 1, 'HDMI 2.1 x1, DP 1.4a x3');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@gpu, 'MSI 지포스 RTX 4060 Ti 벤투스 3X OC 8GB (병행수입)', 'MSI', 582000, 22732, NULL);
INSERT INTO graphic_cards (module_id, chipset, memory_type, memory_capacity, length_mm, recommended_power, uses_16pin, pcie_8pin_count, ports) VALUES (LAST_INSERT_ID(), 'GeForce RTX 4060 Ti', 'GDDR6', 8, 274, 550, 0, 1, 'HDMI 2.1 x1, DP 1.4a x3');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@gpu, 'ASUS ROG STRIX 지포스 RTX 4060 Ti OC 화이트 16GB', 'ASUS', 837000, 23275, NULL);
INSERT INTO graphic_cards (module_id, chipset, memory_type, memory_capacity, length_mm, recommended_power, uses_16pin, pcie_8pin_count, ports) VALUES (LAST_INSERT_ID(), 'GeForce RTX 4060 Ti', 'GDDR6', 16, 285, 550, 0, 1, 'HDMI 2.1 x1, DP 1.4a x3');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@gpu, 'ASUS ROG STRIX 지포스 RTX 4060 Ti OC 16GB (병행수입)', 'ASUS', 775000, 23275, NULL);
INSERT INTO graphic_cards (module_id, chipset, memory_type, memory_capacity, length_mm, recommended_power, uses_16pin, pcie_8pin_count, ports) VALUES (LAST_INSERT_ID(), 'GeForce RTX 4060 Ti', 'GDDR6', 16, 285, 550, 0, 1, 'HDMI 2.1 x1, DP 1.4a x3');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@gpu, '이엠텍 지포스 RTX 4070 STORM X Dual OC 화이트 12GB', '이엠텍', 857000, 27019, NULL);
INSERT INTO graphic_cards (module_id, chipset, memory_type, memory_capacity, length_mm, recommended_power, uses_16pin, pcie_8pin_count, ports) VALUES (LAST_INSERT_ID(), 'GeForce RTX 4070', 'GDDR6X', 12, 257, 650, 0, 1, 'HDMI 2.1 x1, DP 1.4a x3');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@gpu, '이엠텍 지포스 RTX 4070 STORM X Dual OC 12GB (병행수입)', '이엠텍', 787000, 27019, NULL);
INSERT INTO graphic_cards (module_id, chipset, memory_type, memory_capacity, length_mm, recommended_power, uses_16pin, pcie_8pin_count, ports) VALUES (LAST_INSERT_ID(), 'GeForce RTX 4070', 'GDDR6X', 12, 257, 650, 0, 1, 'HDMI 2.1 x1, DP 1.4a x3');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@gpu, 'MSI 지포스 RTX 4070 SUPER 게이밍 X 트리오 화이트 12GB', 'MSI', 1155000, 30751, NULL);
INSERT INTO graphic_cards (module_id, chipset, memory_type, memory_capacity, length_mm, recommended_power, uses_16pin, pcie_8pin_count, ports) VALUES (LAST_INSERT_ID(), 'GeForce RTX 4070 SUPER', 'GDDR6X', 12, 320, 650, 1, 2, 'HDMI 2.1 x1, DP 1.4a x3');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@gpu, 'MSI 지포스 RTX 4070 Ti SUPER 벤투스 3X OC 16GB (병행수입)', 'MSI', 1214000, 32272, NULL);
INSERT INTO graphic_cards (module_id, chipset, memory_type, memory_capacity, length_mm, recommended_power, uses_16pin, pcie_8pin_count, ports) VALUES (LAST_INSERT_ID(), 'GeForce RTX 4070 Ti SUPER', 'GDDR6X', 16, 313, 700, 1, 2, 'HDMI 2.1 x1, DP 1.4a x3');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@gpu, 'ASUS TUF Gaming 지포스 RTX 4080 SUPER OC 화이트 16GB', 'ASUS', 2010000, 35160, NULL);
INSERT INTO graphic_cards (module_id, chipset, memory_type, memory_capacity, length_mm, recommended_power, uses_16pin, pcie_8pin_count, ports) VALUES (LAST_INSERT_ID(), 'GeForce RTX 4080 SUPER', 'GDDR6X', 16, 352, 750, 1, 3, 'HDMI 2.1 x1, DP 1.4a x3');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@gpu, 'ASUS TUF Gaming 지포스 RTX 4080 SUPER OC 16GB (병행수입)', 'ASUS', 1800000, 35160, NULL);
INSERT INTO graphic_cards (module_id, chipset, memory_type, memory_capacity, length_mm, recommended_power, uses_16pin, pcie_8pin_count, ports) VALUES (LAST_INSERT_ID(), 'GeForce RTX 4080 SUPER', 'GDDR6X', 16, 352, 750, 1, 3, 'HDMI 2.1 x1, DP 1.4a x3');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@gpu, 'GIGABYTE 지포스 RTX 4090 WINDFORCE OC 화이트 24GB', 'GIGABYTE', 3055000, 38287, NULL);
INSERT INTO graphic_cards (module_id, chipset, memory_type, memory_capacity, length_mm, recommended_power, uses_16pin, pcie_8pin_count, ports) VALUES (LAST_INSERT_ID(), 'GeForce RTX 4090', 'GDDR6X', 24, 317, 850, 1, 4, 'HDMI 2.1 x1, DP 1.4a x3');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@gpu, 'GIGABYTE 지포스 RTX 4090 WINDFORCE OC 24GB (병행수입)', 'GIGABYTE', 2816000, 38287, NULL);
INSERT INTO graphic_cards (module_id, chipset, memory_type, memory_capacity, length_mm, recommended_power, uses_16pin, pcie_8pin_count, ports) VALUES (LAST_INSERT_ID(), 'GeForce RTX 4090', 'GDDR6X', 24, 317, 850, 1, 4, 'HDMI 2.1 x1, DP 1.4a x3');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@gpu, 'GIGABYTE 지포스 RTX 5060 EAGLE OC 8GB (병행수입)', 'GIGABYTE', 487000, 21796, NULL);
INSERT INTO graphic_cards (module_id, chipset, memory_type, memory_capacity, length_mm, recommended_power, uses_16pin, pcie_8pin_count, ports) VALUES (LAST_INSERT_ID(), 'GeForce RTX 5060', 'GDDR7', 8, 237, 550, 0, 1, 'HDMI 2.1b x1, DP 2.1b x3');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@gpu, 'GIGABYTE 지포스 RTX 5060 Ti AORUS MASTER 8GB (병행수입)', 'GIGABYTE', 623000, 24890, NULL);
INSERT INTO graphic_cards (module_id, chipset, memory_type, memory_capacity, length_mm, recommended_power, uses_16pin, pcie_8pin_count, ports) VALUES (LAST_INSERT_ID(), 'GeForce RTX 5060 Ti', 'GDDR7', 8, 273, 600, 0, 1, 'HDMI 2.1b x1, DP 2.1b x3');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@gpu, 'ZOTAC GAMING 지포스 RTX 5060 Ti Twin Edge OC 화이트 16GB', 'ZOTAC', 718000, 24716, NULL);
INSERT INTO graphic_cards (module_id, chipset, memory_type, memory_capacity, length_mm, recommended_power, uses_16pin, pcie_8pin_count, ports) VALUES (LAST_INSERT_ID(), 'GeForce RTX 5060 Ti', 'GDDR7', 16, 227, 600, 0, 1, 'HDMI 2.1b x1, DP 2.1b x3');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@gpu, 'ASUS TUF Gaming 지포스 RTX 5070 OC 12GB (병행수입)', 'ASUS', 957000, 29757, NULL);
INSERT INTO graphic_cards (module_id, chipset, memory_type, memory_capacity, length_mm, recommended_power, uses_16pin, pcie_8pin_count, ports) VALUES (LAST_INSERT_ID(), 'GeForce RTX 5070', 'GDDR7', 12, 324, 650, 1, 2, 'HDMI 2.1b x1, DP 2.1b x3');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@gpu, 'GIGABYTE 지포스 RTX 5070 Ti EAGLE OC 화이트 16GB', 'GIGABYTE', 1484000, 33627, NULL);
INSERT INTO graphic_cards (module_id, chipset, memory_type, memory_capacity, length_mm, recommended_power, uses_16pin, pcie_8pin_count, ports) VALUES (LAST_INSERT_ID(), 'GeForce RTX 5070 Ti', 'GDDR7', 16, 317, 750, 1, 3, 'HDMI 2.1b x1, DP 2.1b x3');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@gpu, 'GIGABYTE 지포스 RTX 5070 Ti EAGLE OC 16GB (병행수입)', 'GIGABYTE', 1315000, 33627, NULL);
INSERT INTO graphic_cards (module_id, chipset, memory_type, memory_capacity, length_mm, recommended_power, uses_16pin, pcie_8pin_count, ports) VALUES (LAST_INSERT_ID(), 'GeForce RTX 5070 Ti', 'GDDR7', 16, 317, 750, 1, 3, 'HDMI 2.1b x1, DP 2.1b x3');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@gpu, 'ASUS TUF Gaming 지포스 RTX 5080 OC 16GB (병행수입)', 'ASUS', 1954000, 36984, NULL);
INSERT INTO graphic_cards (module_id, chipset, memory_type, memory_capacity, length_mm, recommended_power, uses_16pin, pcie_8pin_count, ports) VALUES (LAST_INSERT_ID(), 'GeForce RTX 5080', 'GDDR7', 16, 375, 850, 1, 3, 'HDMI 2.1b x1, DP 2.1b x3');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@gpu, 'ASUS ROG STRIX 지포스 RTX 5090 OC 화이트 32GB', 'ASUS', 4895000, 40243, NULL);
INSERT INTO graphic_cards (module_id, chipset, memory_type, memory_capacity, length_mm, recommended_power, uses_16pin, pcie_8pin_count, ports) VALUES (LAST_INSERT_ID(), 'GeForce RTX 5090', 'GDDR7', 32, 380, 1000, 1, 4, 'HDMI 2.1b x1, DP 2.1b x3');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@gpu, 'ASUS ROG STRIX 지포스 RTX 5090 OC 32GB (병행수입)', 'ASUS', 4400000, 40243, NULL);
INSERT INTO graphic_cards (module_id, chipset, memory_type, memory_capacity, length_mm, recommended_power, uses_16pin, pcie_8pin_count, ports) VALUES (LAST_INSERT_ID(), 'GeForce RTX 5090', 'GDDR7', 32, 380, 1000, 1, 4, 'HDMI 2.1b x1, DP 2.1b x3');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@gpu, 'SAPPHIRE 라데온 RX 6600 PULSE 8GB (병행수입)', 'SAPPHIRE', 266000, 15146, NULL);
INSERT INTO graphic_cards (module_id, chipset, memory_type, memory_capacity, length_mm, recommended_power, uses_16pin, pcie_8pin_count, ports) VALUES (LAST_INSERT_ID(), 'Radeon RX 6600', 'GDDR6', 8, 201, 500, 0, 1, 'HDMI 2.1 x1, DP 2.1 x2');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@gpu, 'GIGABYTE 라데온 RX 7600 GAMING OC 8GB (병행수입)', 'GIGABYTE', 380000, 16545, NULL);
INSERT INTO graphic_cards (module_id, chipset, memory_type, memory_capacity, length_mm, recommended_power, uses_16pin, pcie_8pin_count, ports) VALUES (LAST_INSERT_ID(), 'Radeon RX 7600', 'GDDR6', 8, 255, 550, 0, 1, 'HDMI 2.1 x1, DP 2.1 x2');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@gpu, 'PowerColor 라데온 RX 7600 XT Fighter 화이트 16GB', 'PowerColor', 495000, 17359, NULL);
INSERT INTO graphic_cards (module_id, chipset, memory_type, memory_capacity, length_mm, recommended_power, uses_16pin, pcie_8pin_count, ports) VALUES (LAST_INSERT_ID(), 'Radeon RX 7600 XT', 'GDDR6', 16, 240, 600, 0, 2, 'HDMI 2.1 x1, DP 2.1 x2');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@gpu, 'PowerColor 라데온 RX 7600 XT Fighter 16GB (병행수입)', 'PowerColor', 442000, 17359, NULL);
INSERT INTO graphic_cards (module_id, chipset, memory_type, memory_capacity, length_mm, recommended_power, uses_16pin, pcie_8pin_count, ports) VALUES (LAST_INSERT_ID(), 'Radeon RX 7600 XT', 'GDDR6', 16, 240, 600, 0, 2, 'HDMI 2.1 x1, DP 2.1 x2');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@gpu, 'PowerColor 라데온 RX 7700 XT Red Devil 화이트 12GB', 'PowerColor', 740000, 22131, NULL);
INSERT INTO graphic_cards (module_id, chipset, memory_type, memory_capacity, length_mm, recommended_power, uses_16pin, pcie_8pin_count, ports) VALUES (LAST_INSERT_ID(), 'Radeon RX 7700 XT', 'GDDR6', 12, 309, 700, 0, 2, 'HDMI 2.1 x1, DP 2.1 x2');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@gpu, 'GIGABYTE 라데온 RX 7800 XT GAMING OC 화이트 16GB', 'GIGABYTE', 827000, 24706, NULL);
INSERT INTO graphic_cards (module_id, chipset, memory_type, memory_capacity, length_mm, recommended_power, uses_16pin, pcie_8pin_count, ports) VALUES (LAST_INSERT_ID(), 'Radeon RX 7800 XT', 'GDDR6', 16, 303, 700, 0, 2, 'HDMI 2.1 x1, DP 2.1 x2');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@gpu, 'PowerColor 라데온 RX 7900 GRE Fighter 화이트 16GB', 'PowerColor', 833000, 25930, NULL);
INSERT INTO graphic_cards (module_id, chipset, memory_type, memory_capacity, length_mm, recommended_power, uses_16pin, pcie_8pin_count, ports) VALUES (LAST_INSERT_ID(), 'Radeon RX 7900 GRE', 'GDDR6', 16, 288, 700, 0, 2, 'HDMI 2.1 x1, DP 2.1 x2');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@gpu, 'PowerColor 라데온 RX 7900 GRE Fighter 16GB (병행수입)', 'PowerColor', 769000, 25930, NULL);
INSERT INTO graphic_cards (module_id, chipset, memory_type, memory_capacity, length_mm, recommended_power, uses_16pin, pcie_8pin_count, ports) VALUES (LAST_INSERT_ID(), 'Radeon RX 7900 GRE', 'GDDR6', 16, 288, 700, 0, 2, 'HDMI 2.1 x1, DP 2.1 x2');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@gpu, 'SAPPHIRE 라데온 RX 7900 XT NITRO+ 20GB (병행수입)', 'SAPPHIRE', 1067000, 29730, NULL);
INSERT INTO graphic_cards (module_id, chipset, memory_type, memory_capacity, length_mm, recommended_power, uses_16pin, pcie_8pin_count, ports) VALUES (LAST_INSERT_ID(), 'Radeon RX 7900 XT', 'GDDR6', 20, 338, 750, 0, 2, 'HDMI 2.1 x1, DP 2.1 x2');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@gpu, 'PowerColor 라데온 RX 7900 XTX Hellhound 화이트 24GB', 'PowerColor', 1443000, 31344, NULL);
INSERT INTO graphic_cards (module_id, chipset, memory_type, memory_capacity, length_mm, recommended_power, uses_16pin, pcie_8pin_count, ports) VALUES (LAST_INSERT_ID(), 'Radeon RX 7900 XTX', 'GDDR6', 24, 341, 800, 0, 2, 'HDMI 2.1 x1, DP 2.1 x2');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@gpu, 'PowerColor 라데온 RX 7900 XTX Hellhound 24GB (병행수입)', 'PowerColor', 1310000, 31344, NULL);
INSERT INTO graphic_cards (module_id, chipset, memory_type, memory_capacity, length_mm, recommended_power, uses_16pin, pcie_8pin_count, ports) VALUES (LAST_INSERT_ID(), 'Radeon RX 7900 XTX', 'GDDR6', 24, 341, 800, 0, 2, 'HDMI 2.1 x1, DP 2.1 x2');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@gpu, 'SAPPHIRE 라데온 RX 9060 XT PULSE 화이트 16GB', 'SAPPHIRE', 544000, 20557, NULL);
INSERT INTO graphic_cards (module_id, chipset, memory_type, memory_capacity, length_mm, recommended_power, uses_16pin, pcie_8pin_count, ports) VALUES (LAST_INSERT_ID(), 'Radeon RX 9060 XT', 'GDDR6', 16, 248, 500, 0, 1, 'HDMI 2.1b x1, DP 2.1a x2');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@gpu, 'SAPPHIRE 라데온 RX 9060 XT PULSE 16GB (병행수입)', 'SAPPHIRE', 488000, 20557, NULL);
INSERT INTO graphic_cards (module_id, chipset, memory_type, memory_capacity, length_mm, recommended_power, uses_16pin, pcie_8pin_count, ports) VALUES (LAST_INSERT_ID(), 'Radeon RX 9060 XT', 'GDDR6', 16, 248, 500, 0, 1, 'HDMI 2.1b x1, DP 2.1a x2');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@gpu, 'GIGABYTE 라데온 RX 9070 GAMING OC 화이트 16GB', 'GIGABYTE', 984000, 26808, NULL);
INSERT INTO graphic_cards (module_id, chipset, memory_type, memory_capacity, length_mm, recommended_power, uses_16pin, pcie_8pin_count, ports) VALUES (LAST_INSERT_ID(), 'Radeon RX 9070', 'GDDR6', 16, 319, 650, 0, 2, 'HDMI 2.1b x1, DP 2.1a x2');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@gpu, 'GIGABYTE 라데온 RX 9070 GAMING OC 16GB (병행수입)', 'GIGABYTE', 865000, 26808, NULL);
INSERT INTO graphic_cards (module_id, chipset, memory_type, memory_capacity, length_mm, recommended_power, uses_16pin, pcie_8pin_count, ports) VALUES (LAST_INSERT_ID(), 'Radeon RX 9070', 'GDDR6', 16, 319, 650, 0, 2, 'HDMI 2.1b x1, DP 2.1a x2');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@gpu, 'ASRock 라데온 RX 9070 XT Challenger OC 화이트 16GB', 'ASRock', 1033000, 29527, NULL);
INSERT INTO graphic_cards (module_id, chipset, memory_type, memory_capacity, length_mm, recommended_power, uses_16pin, pcie_8pin_count, ports) VALUES (LAST_INSERT_ID(), 'Radeon RX 9070 XT', 'GDDR6', 16, 297, 750, 0, 2, 'HDMI 2.1b x1, DP 2.1a x2');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@gpu, '이엠텍 지포스 RTX 3050 STORM X Dual OC 8GB (병행수입)', '이엠텍', 286000, 12809, NULL);
INSERT INTO graphic_cards (module_id, chipset, memory_type, memory_capacity, length_mm, recommended_power, uses_16pin, pcie_8pin_count, ports) VALUES (LAST_INSERT_ID(), 'GeForce RTX 3050', 'GDDR6', 8, 202, 550, 0, 1, 'HDMI 2.1 x1, DP 1.4a x3');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@gpu, 'MSI 지포스 RTX 3060 게이밍 X 트리오 화이트 12GB', 'MSI', 492000, 17337, NULL);
INSERT INTO graphic_cards (module_id, chipset, memory_type, memory_capacity, length_mm, recommended_power, uses_16pin, pcie_8pin_count, ports) VALUES (LAST_INSERT_ID(), 'GeForce RTX 3060', 'GDDR6', 12, 268, 550, 0, 1, 'HDMI 2.1 x1, DP 1.4a x3');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@gpu, 'MSI 지포스 RTX 3060 게이밍 X 트리오 12GB (병행수입)', 'MSI', 448000, 17337, NULL);
INSERT INTO graphic_cards (module_id, chipset, memory_type, memory_capacity, length_mm, recommended_power, uses_16pin, pcie_8pin_count, ports) VALUES (LAST_INSERT_ID(), 'GeForce RTX 3060', 'GDDR6', 12, 268, 550, 0, 1, 'HDMI 2.1 x1, DP 1.4a x3');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@gpu, 'ASUS DUAL 지포스 RTX 4060 OC 화이트 8GB', 'ASUS', 431000, 19541, NULL);
INSERT INTO graphic_cards (module_id, chipset, memory_type, memory_capacity, length_mm, recommended_power, uses_16pin, pcie_8pin_count, ports) VALUES (LAST_INSERT_ID(), 'GeForce RTX 4060', 'GDDR6', 8, 199, 550, 0, 1, 'HDMI 2.1 x1, DP 1.4a x3');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@gpu, '갤럭시 GALAX 지포스 RTX 4060 Ti EX 게이머 OC 화이트 8GB', '갤럭시', 644000, 22779, NULL);
INSERT INTO graphic_cards (module_id, chipset, memory_type, memory_capacity, length_mm, recommended_power, uses_16pin, pcie_8pin_count, ports) VALUES (LAST_INSERT_ID(), 'GeForce RTX 4060 Ti', 'GDDR6', 8, 277, 550, 0, 1, 'HDMI 2.1 x1, DP 1.4a x3');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@gpu, 'MSI 지포스 RTX 4060 Ti 벤투스 2X OC 화이트 16GB', 'MSI', 738000, 22822, NULL);
INSERT INTO graphic_cards (module_id, chipset, memory_type, memory_capacity, length_mm, recommended_power, uses_16pin, pcie_8pin_count, ports) VALUES (LAST_INSERT_ID(), 'GeForce RTX 4060 Ti', 'GDDR6', 16, 258, 550, 0, 1, 'HDMI 2.1 x1, DP 1.4a x3');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@gpu, 'MSI 지포스 RTX 4060 Ti 벤투스 2X OC 16GB (병행수입)', 'MSI', 657000, 22822, NULL);
INSERT INTO graphic_cards (module_id, chipset, memory_type, memory_capacity, length_mm, recommended_power, uses_16pin, pcie_8pin_count, ports) VALUES (LAST_INSERT_ID(), 'GeForce RTX 4060 Ti', 'GDDR6', 16, 258, 550, 0, 1, 'HDMI 2.1 x1, DP 1.4a x3');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@gpu, 'GIGABYTE 지포스 RTX 4070 EAGLE OC 화이트 12GB', 'GIGABYTE', 946000, 27188, NULL);
INSERT INTO graphic_cards (module_id, chipset, memory_type, memory_capacity, length_mm, recommended_power, uses_16pin, pcie_8pin_count, ports) VALUES (LAST_INSERT_ID(), 'GeForce RTX 4070', 'GDDR6X', 12, 283, 650, 0, 1, 'HDMI 2.1 x1, DP 1.4a x3');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@gpu, 'GIGABYTE 지포스 RTX 4070 EAGLE OC 12GB (병행수입)', 'GIGABYTE', 844000, 27188, NULL);
INSERT INTO graphic_cards (module_id, chipset, memory_type, memory_capacity, length_mm, recommended_power, uses_16pin, pcie_8pin_count, ports) VALUES (LAST_INSERT_ID(), 'GeForce RTX 4070', 'GDDR6X', 12, 283, 650, 0, 1, 'HDMI 2.1 x1, DP 1.4a x3');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@gpu, 'GIGABYTE 지포스 RTX 4070 SUPER AORUS MASTER 화이트 12GB', 'GIGABYTE', 1136000, 30576, NULL);
INSERT INTO graphic_cards (module_id, chipset, memory_type, memory_capacity, length_mm, recommended_power, uses_16pin, pcie_8pin_count, ports) VALUES (LAST_INSERT_ID(), 'GeForce RTX 4070 SUPER', 'GDDR6X', 12, 308, 650, 1, 2, 'HDMI 2.1 x1, DP 1.4a x3');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@gpu, '갤럭시 GALAX 지포스 RTX 4070 Ti SUPER EX 게이머 OC 화이트 16GB', '갤럭시', 1320000, 32111, NULL);
INSERT INTO graphic_cards (module_id, chipset, memory_type, memory_capacity, length_mm, recommended_power, uses_16pin, pcie_8pin_count, ports) VALUES (LAST_INSERT_ID(), 'GeForce RTX 4070 Ti SUPER', 'GDDR6X', 16, 326, 700, 1, 2, 'HDMI 2.1 x1, DP 1.4a x3');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@gpu, '갤럭시 GALAX 지포스 RTX 4070 Ti SUPER EX 게이머 OC 16GB (병행수입)', '갤럭시', 1173000, 32111, NULL);
INSERT INTO graphic_cards (module_id, chipset, memory_type, memory_capacity, length_mm, recommended_power, uses_16pin, pcie_8pin_count, ports) VALUES (LAST_INSERT_ID(), 'GeForce RTX 4070 Ti SUPER', 'GDDR6X', 16, 326, 700, 1, 2, 'HDMI 2.1 x1, DP 1.4a x3');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@gpu, 'MSI 지포스 RTX 4080 SUPER 게이밍 X 트리오 화이트 16GB', 'MSI', 2010000, 34984, NULL);
INSERT INTO graphic_cards (module_id, chipset, memory_type, memory_capacity, length_mm, recommended_power, uses_16pin, pcie_8pin_count, ports) VALUES (LAST_INSERT_ID(), 'GeForce RTX 4080 SUPER', 'GDDR6X', 16, 356, 750, 1, 3, 'HDMI 2.1 x1, DP 1.4a x3');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@gpu, 'MSI 지포스 RTX 4080 SUPER 게이밍 X 트리오 16GB (병행수입)', 'MSI', 1818000, 34984, NULL);
INSERT INTO graphic_cards (module_id, chipset, memory_type, memory_capacity, length_mm, recommended_power, uses_16pin, pcie_8pin_count, ports) VALUES (LAST_INSERT_ID(), 'GeForce RTX 4080 SUPER', 'GDDR6X', 16, 356, 750, 1, 3, 'HDMI 2.1 x1, DP 1.4a x3');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@gpu, 'GIGABYTE 지포스 RTX 4090 EAGLE OC 화이트 24GB', 'GIGABYTE', 3476000, 38722, NULL);
INSERT INTO graphic_cards (module_id, chipset, memory_type, memory_capacity, length_mm, recommended_power, uses_16pin, pcie_8pin_count, ports) VALUES (LAST_INSERT_ID(), 'GeForce RTX 4090', 'GDDR6X', 24, 349, 850, 1, 4, 'HDMI 2.1 x1, DP 1.4a x3');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@gpu, 'GIGABYTE 지포스 RTX 4090 EAGLE OC 24GB (병행수입)', 'GIGABYTE', 3112000, 38722, NULL);
INSERT INTO graphic_cards (module_id, chipset, memory_type, memory_capacity, length_mm, recommended_power, uses_16pin, pcie_8pin_count, ports) VALUES (LAST_INSERT_ID(), 'GeForce RTX 4090', 'GDDR6X', 24, 349, 850, 1, 4, 'HDMI 2.1 x1, DP 1.4a x3');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@gpu, 'MSI 지포스 RTX 5060 벤투스 3X OC 화이트 8GB', 'MSI', 522000, 21717, NULL);
INSERT INTO graphic_cards (module_id, chipset, memory_type, memory_capacity, length_mm, recommended_power, uses_16pin, pcie_8pin_count, ports) VALUES (LAST_INSERT_ID(), 'GeForce RTX 5060', 'GDDR7', 8, 235, 550, 0, 1, 'HDMI 2.1b x1, DP 2.1b x3');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@gpu, 'ASUS ROG STRIX 지포스 RTX 5060 Ti OC 화이트 8GB', 'ASUS', 704000, 24904, NULL);
INSERT INTO graphic_cards (module_id, chipset, memory_type, memory_capacity, length_mm, recommended_power, uses_16pin, pcie_8pin_count, ports) VALUES (LAST_INSERT_ID(), 'GeForce RTX 5060 Ti', 'GDDR7', 8, 275, 600, 0, 1, 'HDMI 2.1b x1, DP 2.1b x3');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@gpu, 'ASUS ROG STRIX 지포스 RTX 5060 Ti OC 8GB (병행수입)', 'ASUS', 624000, 24904, NULL);
INSERT INTO graphic_cards (module_id, chipset, memory_type, memory_capacity, length_mm, recommended_power, uses_16pin, pcie_8pin_count, ports) VALUES (LAST_INSERT_ID(), 'GeForce RTX 5060 Ti', 'GDDR7', 8, 275, 600, 0, 1, 'HDMI 2.1b x1, DP 2.1b x3');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@gpu, '이엠텍 지포스 RTX 5060 Ti STORM X Dual OC 16GB (병행수입)', '이엠텍', 653000, 24457, NULL);
INSERT INTO graphic_cards (module_id, chipset, memory_type, memory_capacity, length_mm, recommended_power, uses_16pin, pcie_8pin_count, ports) VALUES (LAST_INSERT_ID(), 'GeForce RTX 5060 Ti', 'GDDR7', 16, 222, 600, 0, 1, 'HDMI 2.1b x1, DP 2.1b x3');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@gpu, 'MSI 지포스 RTX 5070 게이밍 X 트리오 화이트 12GB', 'MSI', 1078000, 29814, NULL);
INSERT INTO graphic_cards (module_id, chipset, memory_type, memory_capacity, length_mm, recommended_power, uses_16pin, pcie_8pin_count, ports) VALUES (LAST_INSERT_ID(), 'GeForce RTX 5070', 'GDDR7', 12, 307, 650, 1, 2, 'HDMI 2.1b x1, DP 2.1b x3');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@gpu, 'MSI 지포스 RTX 5070 게이밍 X 트리오 12GB (병행수입)', 'MSI', 991000, 29814, NULL);
INSERT INTO graphic_cards (module_id, chipset, memory_type, memory_capacity, length_mm, recommended_power, uses_16pin, pcie_8pin_count, ports) VALUES (LAST_INSERT_ID(), 'GeForce RTX 5070', 'GDDR7', 12, 307, 650, 1, 2, 'HDMI 2.1b x1, DP 2.1b x3');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@gpu, 'MSI 지포스 RTX 5070 Ti 벤투스 3X OC 화이트 16GB', 'MSI', 1436000, 33560, NULL);
INSERT INTO graphic_cards (module_id, chipset, memory_type, memory_capacity, length_mm, recommended_power, uses_16pin, pcie_8pin_count, ports) VALUES (LAST_INSERT_ID(), 'GeForce RTX 5070 Ti', 'GDDR7', 16, 326, 750, 1, 3, 'HDMI 2.1b x1, DP 2.1b x3');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@gpu, 'MSI 지포스 RTX 5070 Ti 벤투스 3X OC 16GB (병행수입)', 'MSI', 1322000, 33560, NULL);
INSERT INTO graphic_cards (module_id, chipset, memory_type, memory_capacity, length_mm, recommended_power, uses_16pin, pcie_8pin_count, ports) VALUES (LAST_INSERT_ID(), 'GeForce RTX 5070 Ti', 'GDDR7', 16, 326, 750, 1, 3, 'HDMI 2.1b x1, DP 2.1b x3');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@gpu, 'MSI 지포스 RTX 5080 게이밍 X 트리오 화이트 16GB', 'MSI', 2067000, 37067, NULL);
INSERT INTO graphic_cards (module_id, chipset, memory_type, memory_capacity, length_mm, recommended_power, uses_16pin, pcie_8pin_count, ports) VALUES (LAST_INSERT_ID(), 'GeForce RTX 5080', 'GDDR7', 16, 356, 850, 1, 3, 'HDMI 2.1b x1, DP 2.1b x3');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@gpu, 'MSI 지포스 RTX 5080 게이밍 X 트리오 16GB (병행수입)', 'MSI', 1898000, 37067, NULL);
INSERT INTO graphic_cards (module_id, chipset, memory_type, memory_capacity, length_mm, recommended_power, uses_16pin, pcie_8pin_count, ports) VALUES (LAST_INSERT_ID(), 'GeForce RTX 5080', 'GDDR7', 16, 356, 850, 1, 3, 'HDMI 2.1b x1, DP 2.1b x3');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@gpu, 'GIGABYTE 지포스 RTX 5090 WINDFORCE OC 화이트 32GB', 'GIGABYTE', 4077000, 39084, NULL);
INSERT INTO graphic_cards (module_id, chipset, memory_type, memory_capacity, length_mm, recommended_power, uses_16pin, pcie_8pin_count, ports) VALUES (LAST_INSERT_ID(), 'GeForce RTX 5090', 'GDDR7', 32, 334, 1000, 1, 4, 'HDMI 2.1b x1, DP 2.1b x3');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@gpu, 'XFX 라데온 RX 6600 SPEEDSTER SWFT 210 8GB (병행수입)', 'XFX', 274000, 15065, NULL);
INSERT INTO graphic_cards (module_id, chipset, memory_type, memory_capacity, length_mm, recommended_power, uses_16pin, pcie_8pin_count, ports) VALUES (LAST_INSERT_ID(), 'Radeon RX 6600', 'GDDR6', 8, 198, 500, 0, 1, 'HDMI 2.1 x1, DP 2.1 x2');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@gpu, 'SAPPHIRE 라데온 RX 7600 NITRO+ 화이트 8GB', 'SAPPHIRE', 466000, 16858, NULL);
INSERT INTO graphic_cards (module_id, chipset, memory_type, memory_capacity, length_mm, recommended_power, uses_16pin, pcie_8pin_count, ports) VALUES (LAST_INSERT_ID(), 'Radeon RX 7600', 'GDDR6', 8, 292, 550, 0, 1, 'HDMI 2.1 x1, DP 2.1 x2');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@gpu, 'ASRock 라데온 RX 7600 XT Challenger OC 화이트 16GB', 'ASRock', 484000, 17355, NULL);
INSERT INTO graphic_cards (module_id, chipset, memory_type, memory_capacity, length_mm, recommended_power, uses_16pin, pcie_8pin_count, ports) VALUES (LAST_INSERT_ID(), 'Radeon RX 7600 XT', 'GDDR6', 16, 250, 600, 0, 2, 'HDMI 2.1 x1, DP 2.1 x2');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@gpu, 'ASRock 라데온 RX 7600 XT Challenger OC 16GB (병행수입)', 'ASRock', 436000, 17355, NULL);
INSERT INTO graphic_cards (module_id, chipset, memory_type, memory_capacity, length_mm, recommended_power, uses_16pin, pcie_8pin_count, ports) VALUES (LAST_INSERT_ID(), 'Radeon RX 7600 XT', 'GDDR6', 16, 250, 600, 0, 2, 'HDMI 2.1 x1, DP 2.1 x2');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@gpu, 'SAPPHIRE 라데온 RX 7700 XT PULSE 화이트 12GB', 'SAPPHIRE', 620000, 21723, NULL);
INSERT INTO graphic_cards (module_id, chipset, memory_type, memory_capacity, length_mm, recommended_power, uses_16pin, pcie_8pin_count, ports) VALUES (LAST_INSERT_ID(), 'Radeon RX 7700 XT', 'GDDR6', 12, 268, 700, 0, 2, 'HDMI 2.1 x1, DP 2.1 x2');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@gpu, 'SAPPHIRE 라데온 RX 7800 XT NITRO+ 화이트 16GB', 'SAPPHIRE', 902000, 24979, NULL);
INSERT INTO graphic_cards (module_id, chipset, memory_type, memory_capacity, length_mm, recommended_power, uses_16pin, pcie_8pin_count, ports) VALUES (LAST_INSERT_ID(), 'Radeon RX 7800 XT', 'GDDR6', 16, 327, 700, 0, 2, 'HDMI 2.1 x1, DP 2.1 x2');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@gpu, 'SAPPHIRE 라데온 RX 7800 XT NITRO+ 16GB (병행수입)', 'SAPPHIRE', 812000, 24979, NULL);
INSERT INTO graphic_cards (module_id, chipset, memory_type, memory_capacity, length_mm, recommended_power, uses_16pin, pcie_8pin_count, ports) VALUES (LAST_INSERT_ID(), 'Radeon RX 7800 XT', 'GDDR6', 16, 327, 700, 0, 2, 'HDMI 2.1 x1, DP 2.1 x2');


-- POWER (pcie_8pin_count: 파워가 제공하는 PCIe 8핀 개수) — 판매 변형
INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@power, '마이크로닉스 Classic II 풀체인지 600W 80PLUS BRONZE 화이트', '마이크로닉스', 69000, 85, NULL);
INSERT INTO power (module_id, rated_power, has_16pin, pcie_8pin_count, certification, form_factor) VALUES (LAST_INSERT_ID(), 600, 0, 2, '80PLUS BRONZE', 'ATX');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@power, 'FSP HYPER K PRO 700W 80PLUS STANDARD 화이트', 'FSP', 65000, 80, NULL);
INSERT INTO power (module_id, rated_power, has_16pin, pcie_8pin_count, certification, form_factor) VALUES (LAST_INSERT_ID(), 700, 0, 2, '80PLUS STANDARD', 'ATX');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@power, '시소닉 FOCUS GX-750 GOLD 화이트', '시소닉', 172000, 90, NULL);
INSERT INTO power (module_id, rated_power, has_16pin, pcie_8pin_count, certification, form_factor) VALUES (LAST_INSERT_ID(), 750, 0, 4, '80PLUS GOLD', 'ATX');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@power, '슈퍼플라워 SF-850F14XG LEADEX VII GOLD 화이트', '슈퍼플라워', 198000, 90, NULL);
INSERT INTO power (module_id, rated_power, has_16pin, pcie_8pin_count, certification, form_factor) VALUES (LAST_INSERT_ID(), 850, 1, 4, '80PLUS GOLD', 'ATX');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@power, '슈퍼플라워 SF-850F14XG LEADEX VII GOLD (병행수입)', '슈퍼플라워', 176000, 90, NULL);
INSERT INTO power (module_id, rated_power, has_16pin, pcie_8pin_count, certification, form_factor) VALUES (LAST_INSERT_ID(), 850, 1, 4, '80PLUS GOLD', 'ATX');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@power, 'Corsair RM1000x 화이트', 'Corsair', 277000, 90, NULL);
INSERT INTO power (module_id, rated_power, has_16pin, pcie_8pin_count, certification, form_factor) VALUES (LAST_INSERT_ID(), 1000, 0, 6, '80PLUS GOLD', 'ATX');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@power, 'Corsair RM1000x (병행수입)', 'Corsair', 243000, 90, NULL);
INSERT INTO power (module_id, rated_power, has_16pin, pcie_8pin_count, certification, form_factor) VALUES (LAST_INSERT_ID(), 1000, 0, 6, '80PLUS GOLD', 'ATX');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@power, 'Corsair SF750 화이트', 'Corsair', 241000, 92, NULL);
INSERT INTO power (module_id, rated_power, has_16pin, pcie_8pin_count, certification, form_factor) VALUES (LAST_INSERT_ID(), 750, 0, 4, '80PLUS PLATINUM', 'SFX');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@power, '마이크로닉스 Classic II 풀체인지 500W 80PLUS BRONZE 화이트', '마이크로닉스', 97000, 85, NULL);
INSERT INTO power (module_id, rated_power, has_16pin, pcie_8pin_count, certification, form_factor) VALUES (LAST_INSERT_ID(), 500, 0, 1, '80PLUS BRONZE', 'ATX');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@power, '마이크로닉스 Classic II 풀체인지 500W 80PLUS BRONZE (병행수입)', '마이크로닉스', 84000, 85, NULL);
INSERT INTO power (module_id, rated_power, has_16pin, pcie_8pin_count, certification, form_factor) VALUES (LAST_INSERT_ID(), 500, 0, 1, '80PLUS BRONZE', 'ATX');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@power, '마이크로닉스 Classic II 풀체인지 700W 80PLUS BRONZE 화이트', '마이크로닉스', 117000, 85, NULL);
INSERT INTO power (module_id, rated_power, has_16pin, pcie_8pin_count, certification, form_factor) VALUES (LAST_INSERT_ID(), 700, 0, 4, '80PLUS BRONZE', 'ATX');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@power, '마이크로닉스 Classic II 풀체인지 800W 80PLUS BRONZE (병행수입)', '마이크로닉스', 119000, 85, NULL);
INSERT INTO power (module_id, rated_power, has_16pin, pcie_8pin_count, certification, form_factor) VALUES (LAST_INSERT_ID(), 800, 0, 4, '80PLUS BRONZE', 'ATX');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@power, '마이크로닉스 Classic II 풀체인지 700W 80PLUS BRONZE ATX3.1 화이트', '마이크로닉스', 134000, 85, NULL);
INSERT INTO power (module_id, rated_power, has_16pin, pcie_8pin_count, certification, form_factor) VALUES (LAST_INSERT_ID(), 700, 1, 4, '80PLUS BRONZE', 'ATX');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@power, '마이크로닉스 Classic II 풀체인지 700W 80PLUS BRONZE ATX3.1 (벌크)', '마이크로닉스', 115000, 85, NULL);
INSERT INTO power (module_id, rated_power, has_16pin, pcie_8pin_count, certification, form_factor) VALUES (LAST_INSERT_ID(), 700, 1, 4, '80PLUS BRONZE', 'ATX');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@power, '마이크로닉스 Classic II 풀체인지 800W 80PLUS BRONZE ATX3.1 (병행수입)', '마이크로닉스', 126000, 85, NULL);
INSERT INTO power (module_id, rated_power, has_16pin, pcie_8pin_count, certification, form_factor) VALUES (LAST_INSERT_ID(), 800, 1, 4, '80PLUS BRONZE', 'ATX');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@power, '마이크로닉스 Classic II 풀체인지 800W 80PLUS BRONZE ATX3.1 (벌크)', '마이크로닉스', 127000, 85, NULL);
INSERT INTO power (module_id, rated_power, has_16pin, pcie_8pin_count, certification, form_factor) VALUES (LAST_INSERT_ID(), 800, 1, 4, '80PLUS BRONZE', 'ATX');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@power, '마이크로닉스 Classic II 풀체인지 850W 80PLUS BRONZE ATX3.1 (병행수입)', '마이크로닉스', 126000, 85, NULL);
INSERT INTO power (module_id, rated_power, has_16pin, pcie_8pin_count, certification, form_factor) VALUES (LAST_INSERT_ID(), 850, 1, 4, '80PLUS BRONZE', 'ATX');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@power, '마이크로닉스 WIZMAX 750W 80PLUS GOLD 풀모듈러 ATX3.1 화이트', '마이크로닉스', 155000, 90, NULL);
INSERT INTO power (module_id, rated_power, has_16pin, pcie_8pin_count, certification, form_factor) VALUES (LAST_INSERT_ID(), 750, 1, 4, '80PLUS GOLD', 'ATX');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@power, '마이크로닉스 WIZMAX 750W 80PLUS GOLD 풀모듈러 ATX3.1 (병행수입)', '마이크로닉스', 133000, 90, NULL);
INSERT INTO power (module_id, rated_power, has_16pin, pcie_8pin_count, certification, form_factor) VALUES (LAST_INSERT_ID(), 750, 1, 4, '80PLUS GOLD', 'ATX');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@power, '마이크로닉스 WIZMAX 750W 80PLUS GOLD 풀모듈러 ATX3.1 (벌크)', '마이크로닉스', 133000, 90, NULL);
INSERT INTO power (module_id, rated_power, has_16pin, pcie_8pin_count, certification, form_factor) VALUES (LAST_INSERT_ID(), 750, 1, 4, '80PLUS GOLD', 'ATX');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@power, '마이크로닉스 WIZMAX 850W 80PLUS GOLD 풀모듈러 ATX3.1 화이트', '마이크로닉스', 167000, 90, NULL);
INSERT INTO power (module_id, rated_power, has_16pin, pcie_8pin_count, certification, form_factor) VALUES (LAST_INSERT_ID(), 850, 1, 4, '80PLUS GOLD', 'ATX');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@power, '마이크로닉스 WIZMAX 850W 80PLUS GOLD 풀모듈러 ATX3.1 (병행수입)', '마이크로닉스', 149000, 90, NULL);
INSERT INTO power (module_id, rated_power, has_16pin, pcie_8pin_count, certification, form_factor) VALUES (LAST_INSERT_ID(), 850, 1, 4, '80PLUS GOLD', 'ATX');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@power, '마이크로닉스 WIZMAX 1000W 80PLUS GOLD 풀모듈러 ATX3.1 (병행수입)', '마이크로닉스', 178000, 90, NULL);
INSERT INTO power (module_id, rated_power, has_16pin, pcie_8pin_count, certification, form_factor) VALUES (LAST_INSERT_ID(), 1000, 1, 6, '80PLUS GOLD', 'ATX');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@power, '마이크로닉스 WIZMAX 1000W 80PLUS GOLD 풀모듈러 ATX3.1 (벌크)', '마이크로닉스', 177000, 90, NULL);
INSERT INTO power (module_id, rated_power, has_16pin, pcie_8pin_count, certification, form_factor) VALUES (LAST_INSERT_ID(), 1000, 1, 6, '80PLUS GOLD', 'ATX');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@power, '마이크로닉스 WIZMAX 1200W 80PLUS GOLD 풀모듈러 ATX3.1 화이트', '마이크로닉스', 220000, 90, NULL);
INSERT INTO power (module_id, rated_power, has_16pin, pcie_8pin_count, certification, form_factor) VALUES (LAST_INSERT_ID(), 1200, 1, 8, '80PLUS GOLD', 'ATX');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@power, '마이크로닉스 COOLMAX 500W 80PLUS STANDARD 화이트', '마이크로닉스', 84000, 80, NULL);
INSERT INTO power (module_id, rated_power, has_16pin, pcie_8pin_count, certification, form_factor) VALUES (LAST_INSERT_ID(), 500, 0, 1, '80PLUS STANDARD', 'ATX');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@power, '마이크로닉스 COOLMAX 500W 80PLUS STANDARD (병행수입)', '마이크로닉스', 72000, 80, NULL);
INSERT INTO power (module_id, rated_power, has_16pin, pcie_8pin_count, certification, form_factor) VALUES (LAST_INSERT_ID(), 500, 0, 1, '80PLUS STANDARD', 'ATX');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@power, '마이크로닉스 COOLMAX 500W 80PLUS STANDARD (벌크)', '마이크로닉스', 71000, 80, NULL);
INSERT INTO power (module_id, rated_power, has_16pin, pcie_8pin_count, certification, form_factor) VALUES (LAST_INSERT_ID(), 500, 0, 1, '80PLUS STANDARD', 'ATX');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@power, '마이크로닉스 COOLMAX 600W 80PLUS STANDARD (벌크)', '마이크로닉스', 75000, 80, NULL);
INSERT INTO power (module_id, rated_power, has_16pin, pcie_8pin_count, certification, form_factor) VALUES (LAST_INSERT_ID(), 600, 0, 2, '80PLUS STANDARD', 'ATX');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@power, '마이크로닉스 COOLMAX 700W 80PLUS STANDARD 화이트', '마이크로닉스', 101000, 80, NULL);
INSERT INTO power (module_id, rated_power, has_16pin, pcie_8pin_count, certification, form_factor) VALUES (LAST_INSERT_ID(), 700, 0, 2, '80PLUS STANDARD', 'ATX');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@power, '마이크로닉스 COOLMAX 700W 80PLUS STANDARD (벌크)', '마이크로닉스', 89000, 80, NULL);
INSERT INTO power (module_id, rated_power, has_16pin, pcie_8pin_count, certification, form_factor) VALUES (LAST_INSERT_ID(), 700, 0, 2, '80PLUS STANDARD', 'ATX');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@power, '시소닉 FOCUS GX-650 GOLD (병행수입)', '시소닉', 147000, 90, NULL);
INSERT INTO power (module_id, rated_power, has_16pin, pcie_8pin_count, certification, form_factor) VALUES (LAST_INSERT_ID(), 650, 0, 2, '80PLUS GOLD', 'ATX');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@power, '시소닉 FOCUS GX-650 GOLD (벌크)', '시소닉', 138000, 90, NULL);
INSERT INTO power (module_id, rated_power, has_16pin, pcie_8pin_count, certification, form_factor) VALUES (LAST_INSERT_ID(), 650, 0, 2, '80PLUS GOLD', 'ATX');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@power, '시소닉 FOCUS GX-850 GOLD 화이트', '시소닉', 201000, 90, NULL);
INSERT INTO power (module_id, rated_power, has_16pin, pcie_8pin_count, certification, form_factor) VALUES (LAST_INSERT_ID(), 850, 0, 4, '80PLUS GOLD', 'ATX');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@power, '시소닉 FOCUS GX-850 GOLD (벌크)', '시소닉', 172000, 90, NULL);
INSERT INTO power (module_id, rated_power, has_16pin, pcie_8pin_count, certification, form_factor) VALUES (LAST_INSERT_ID(), 850, 0, 4, '80PLUS GOLD', 'ATX');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@power, '시소닉 FOCUS GX-1000 GOLD (병행수입)', '시소닉', 190000, 90, NULL);
INSERT INTO power (module_id, rated_power, has_16pin, pcie_8pin_count, certification, form_factor) VALUES (LAST_INSERT_ID(), 1000, 0, 6, '80PLUS GOLD', 'ATX');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@power, '시소닉 FOCUS GX-750 ATX3.0 GOLD 화이트', '시소닉', 195000, 90, NULL);
INSERT INTO power (module_id, rated_power, has_16pin, pcie_8pin_count, certification, form_factor) VALUES (LAST_INSERT_ID(), 750, 1, 4, '80PLUS GOLD', 'ATX');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@power, '시소닉 FOCUS GX-750 ATX3.0 GOLD (병행수입)', '시소닉', 167000, 90, NULL);
INSERT INTO power (module_id, rated_power, has_16pin, pcie_8pin_count, certification, form_factor) VALUES (LAST_INSERT_ID(), 750, 1, 4, '80PLUS GOLD', 'ATX');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@power, '시소닉 FOCUS GX-850 ATX3.0 GOLD 화이트', '시소닉', 201000, 90, NULL);
INSERT INTO power (module_id, rated_power, has_16pin, pcie_8pin_count, certification, form_factor) VALUES (LAST_INSERT_ID(), 850, 1, 4, '80PLUS GOLD', 'ATX');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@power, '시소닉 FOCUS GX-1000 ATX3.0 GOLD (벌크)', '시소닉', 191000, 90, NULL);
INSERT INTO power (module_id, rated_power, has_16pin, pcie_8pin_count, certification, form_factor) VALUES (LAST_INSERT_ID(), 1000, 1, 6, '80PLUS GOLD', 'ATX');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@power, '시소닉 VERTEX GX-850 GOLD (벌크)', '시소닉', 196000, 90, NULL);
INSERT INTO power (module_id, rated_power, has_16pin, pcie_8pin_count, certification, form_factor) VALUES (LAST_INSERT_ID(), 850, 1, 4, '80PLUS GOLD', 'ATX');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@power, '시소닉 VERTEX GX-1000 GOLD 화이트', '시소닉', 250000, 90, NULL);
INSERT INTO power (module_id, rated_power, has_16pin, pcie_8pin_count, certification, form_factor) VALUES (LAST_INSERT_ID(), 1000, 1, 6, '80PLUS GOLD', 'ATX');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@power, '시소닉 VERTEX GX-1000 GOLD (병행수입)', '시소닉', 226000, 90, NULL);
INSERT INTO power (module_id, rated_power, has_16pin, pcie_8pin_count, certification, form_factor) VALUES (LAST_INSERT_ID(), 1000, 1, 6, '80PLUS GOLD', 'ATX');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@power, '시소닉 VERTEX GX-1200 GOLD (병행수입)', '시소닉', 255000, 90, NULL);
INSERT INTO power (module_id, rated_power, has_16pin, pcie_8pin_count, certification, form_factor) VALUES (LAST_INSERT_ID(), 1200, 1, 8, '80PLUS GOLD', 'ATX');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@power, '시소닉 VERTEX PX-850 PLATINUM 화이트', '시소닉', 236000, 92, NULL);
INSERT INTO power (module_id, rated_power, has_16pin, pcie_8pin_count, certification, form_factor) VALUES (LAST_INSERT_ID(), 850, 1, 4, '80PLUS PLATINUM', 'ATX');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@power, '시소닉 VERTEX PX-850 PLATINUM (병행수입)', '시소닉', 214000, 92, NULL);
INSERT INTO power (module_id, rated_power, has_16pin, pcie_8pin_count, certification, form_factor) VALUES (LAST_INSERT_ID(), 850, 1, 4, '80PLUS PLATINUM', 'ATX');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@power, '시소닉 VERTEX PX-850 PLATINUM (벌크)', '시소닉', 206000, 92, NULL);
INSERT INTO power (module_id, rated_power, has_16pin, pcie_8pin_count, certification, form_factor) VALUES (LAST_INSERT_ID(), 850, 1, 4, '80PLUS PLATINUM', 'ATX');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@power, '시소닉 VERTEX PX-1000 PLATINUM (병행수입)', '시소닉', 230000, 92, NULL);
INSERT INTO power (module_id, rated_power, has_16pin, pcie_8pin_count, certification, form_factor) VALUES (LAST_INSERT_ID(), 1000, 1, 6, '80PLUS PLATINUM', 'ATX');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@power, '시소닉 VERTEX PX-1000 PLATINUM (벌크)', '시소닉', 233000, 92, NULL);
INSERT INTO power (module_id, rated_power, has_16pin, pcie_8pin_count, certification, form_factor) VALUES (LAST_INSERT_ID(), 1000, 1, 6, '80PLUS PLATINUM', 'ATX');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@power, '시소닉 PRIME TX-1000 TITANIUM (병행수입)', '시소닉', 300000, 94, NULL);
INSERT INTO power (module_id, rated_power, has_16pin, pcie_8pin_count, certification, form_factor) VALUES (LAST_INSERT_ID(), 1000, 1, 6, '80PLUS TITANIUM', 'ATX');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@power, '시소닉 PRIME TX-1000 TITANIUM (벌크)', '시소닉', 293000, 94, NULL);
INSERT INTO power (module_id, rated_power, has_16pin, pcie_8pin_count, certification, form_factor) VALUES (LAST_INSERT_ID(), 1000, 1, 6, '80PLUS TITANIUM', 'ATX');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@power, '시소닉 PRIME TX-1300 TITANIUM (벌크)', '시소닉', 340000, 94, NULL);
INSERT INTO power (module_id, rated_power, has_16pin, pcie_8pin_count, certification, form_factor) VALUES (LAST_INSERT_ID(), 1300, 1, 8, '80PLUS TITANIUM', 'ATX');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@power, '시소닉 PRIME TX-1600 TITANIUM (병행수입)', '시소닉', 420000, 94, NULL);
INSERT INTO power (module_id, rated_power, has_16pin, pcie_8pin_count, certification, form_factor) VALUES (LAST_INSERT_ID(), 1600, 1, 8, '80PLUS TITANIUM', 'ATX');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@power, '시소닉 G12 GC-650 GOLD (병행수입)', '시소닉', 114000, 90, NULL);
INSERT INTO power (module_id, rated_power, has_16pin, pcie_8pin_count, certification, form_factor) VALUES (LAST_INSERT_ID(), 650, 0, 2, '80PLUS GOLD', 'ATX');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@power, '시소닉 G12 GC-750 GOLD (병행수입)', '시소닉', 130000, 90, NULL);
INSERT INTO power (module_id, rated_power, has_16pin, pcie_8pin_count, certification, form_factor) VALUES (LAST_INSERT_ID(), 750, 0, 4, '80PLUS GOLD', 'ATX');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@power, '시소닉 G12 GC-850 GOLD 화이트', '시소닉', 175000, 90, NULL);
INSERT INTO power (module_id, rated_power, has_16pin, pcie_8pin_count, certification, form_factor) VALUES (LAST_INSERT_ID(), 850, 0, 4, '80PLUS GOLD', 'ATX');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@power, '시소닉 G12 GC-850 GOLD (병행수입)', '시소닉', 147000, 90, NULL);
INSERT INTO power (module_id, rated_power, has_16pin, pcie_8pin_count, certification, form_factor) VALUES (LAST_INSERT_ID(), 850, 0, 4, '80PLUS GOLD', 'ATX');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@power, 'Corsair RM750x (병행수입)', 'Corsair', 163000, 90, NULL);
INSERT INTO power (module_id, rated_power, has_16pin, pcie_8pin_count, certification, form_factor) VALUES (LAST_INSERT_ID(), 750, 0, 4, '80PLUS GOLD', 'ATX');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@power, 'Corsair RM750x (벌크)', 'Corsair', 159000, 90, NULL);
INSERT INTO power (module_id, rated_power, has_16pin, pcie_8pin_count, certification, form_factor) VALUES (LAST_INSERT_ID(), 750, 0, 4, '80PLUS GOLD', 'ATX');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@power, 'Corsair RM850x 화이트', 'Corsair', 200000, 90, NULL);
INSERT INTO power (module_id, rated_power, has_16pin, pcie_8pin_count, certification, form_factor) VALUES (LAST_INSERT_ID(), 850, 0, 4, '80PLUS GOLD', 'ATX');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@power, 'Corsair RM1200x (병행수입)', 'Corsair', 235000, 90, NULL);
INSERT INTO power (module_id, rated_power, has_16pin, pcie_8pin_count, certification, form_factor) VALUES (LAST_INSERT_ID(), 1200, 0, 8, '80PLUS GOLD', 'ATX');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@power, 'Corsair RM750x SHIFT (벌크)', 'Corsair', 171000, 90, NULL);
INSERT INTO power (module_id, rated_power, has_16pin, pcie_8pin_count, certification, form_factor) VALUES (LAST_INSERT_ID(), 750, 1, 4, '80PLUS GOLD', 'ATX');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@power, 'Corsair RM850x SHIFT 화이트', 'Corsair', 229000, 90, NULL);
INSERT INTO power (module_id, rated_power, has_16pin, pcie_8pin_count, certification, form_factor) VALUES (LAST_INSERT_ID(), 850, 1, 4, '80PLUS GOLD', 'ATX');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@power, 'Corsair RM850x SHIFT (병행수입)', 'Corsair', 196000, 90, NULL);
INSERT INTO power (module_id, rated_power, has_16pin, pcie_8pin_count, certification, form_factor) VALUES (LAST_INSERT_ID(), 850, 1, 4, '80PLUS GOLD', 'ATX');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@power, 'Corsair RM1000x SHIFT 화이트', 'Corsair', 255000, 90, NULL);
INSERT INTO power (module_id, rated_power, has_16pin, pcie_8pin_count, certification, form_factor) VALUES (LAST_INSERT_ID(), 1000, 1, 6, '80PLUS GOLD', 'ATX');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@power, 'Corsair RM1000x SHIFT (벌크)', 'Corsair', 215000, 90, NULL);
INSERT INTO power (module_id, rated_power, has_16pin, pcie_8pin_count, certification, form_factor) VALUES (LAST_INSERT_ID(), 1000, 1, 6, '80PLUS GOLD', 'ATX');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@power, 'Corsair RM1200x SHIFT 화이트', 'Corsair', 274000, 90, NULL);
INSERT INTO power (module_id, rated_power, has_16pin, pcie_8pin_count, certification, form_factor) VALUES (LAST_INSERT_ID(), 1200, 1, 8, '80PLUS GOLD', 'ATX');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@power, 'Corsair RM1200x SHIFT (벌크)', 'Corsair', 227000, 90, NULL);
INSERT INTO power (module_id, rated_power, has_16pin, pcie_8pin_count, certification, form_factor) VALUES (LAST_INSERT_ID(), 1200, 1, 8, '80PLUS GOLD', 'ATX');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@power, 'Corsair RM650e ATX3.1 (병행수입)', 'Corsair', 137000, 90, NULL);
INSERT INTO power (module_id, rated_power, has_16pin, pcie_8pin_count, certification, form_factor) VALUES (LAST_INSERT_ID(), 650, 1, 2, '80PLUS GOLD', 'ATX');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@power, 'Corsair RM650e ATX3.1 (벌크)', 'Corsair', 134000, 90, NULL);
INSERT INTO power (module_id, rated_power, has_16pin, pcie_8pin_count, certification, form_factor) VALUES (LAST_INSERT_ID(), 650, 1, 2, '80PLUS GOLD', 'ATX');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@power, 'Corsair RM750e ATX3.1 (병행수입)', 'Corsair', 154000, 90, NULL);
INSERT INTO power (module_id, rated_power, has_16pin, pcie_8pin_count, certification, form_factor) VALUES (LAST_INSERT_ID(), 750, 1, 4, '80PLUS GOLD', 'ATX');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@power, 'Corsair RM850e ATX3.1 화이트', 'Corsair', 188000, 90, NULL);
INSERT INTO power (module_id, rated_power, has_16pin, pcie_8pin_count, certification, form_factor) VALUES (LAST_INSERT_ID(), 850, 1, 4, '80PLUS GOLD', 'ATX');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@power, 'Corsair RM1000e ATX3.1 화이트', 'Corsair', 207000, 90, NULL);
INSERT INTO power (module_id, rated_power, has_16pin, pcie_8pin_count, certification, form_factor) VALUES (LAST_INSERT_ID(), 1000, 1, 6, '80PLUS GOLD', 'ATX');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@power, 'Corsair RM1000e ATX3.1 (병행수입)', 'Corsair', 186000, 90, NULL);
INSERT INTO power (module_id, rated_power, has_16pin, pcie_8pin_count, certification, form_factor) VALUES (LAST_INSERT_ID(), 1000, 1, 6, '80PLUS GOLD', 'ATX');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@power, 'Corsair CX550 (벌크)', 'Corsair', 92000, 85, NULL);
INSERT INTO power (module_id, rated_power, has_16pin, pcie_8pin_count, certification, form_factor) VALUES (LAST_INSERT_ID(), 550, 0, 2, '80PLUS BRONZE', 'ATX');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@power, 'Corsair CX650 (벌크)', 'Corsair', 109000, 85, NULL);
INSERT INTO power (module_id, rated_power, has_16pin, pcie_8pin_count, certification, form_factor) VALUES (LAST_INSERT_ID(), 650, 0, 2, '80PLUS BRONZE', 'ATX');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@power, 'Corsair CX750 화이트', 'Corsair', 143000, 85, NULL);
INSERT INTO power (module_id, rated_power, has_16pin, pcie_8pin_count, certification, form_factor) VALUES (LAST_INSERT_ID(), 750, 0, 4, '80PLUS BRONZE', 'ATX');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@power, 'Corsair SF600 (벌크)', 'Corsair', 185000, 92, NULL);
INSERT INTO power (module_id, rated_power, has_16pin, pcie_8pin_count, certification, form_factor) VALUES (LAST_INSERT_ID(), 600, 0, 2, '80PLUS PLATINUM', 'SFX');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@power, 'Corsair SF1000 화이트', 'Corsair', 308000, 92, NULL);
INSERT INTO power (module_id, rated_power, has_16pin, pcie_8pin_count, certification, form_factor) VALUES (LAST_INSERT_ID(), 1000, 0, 3, '80PLUS PLATINUM', 'SFX');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@power, 'Corsair SF1000 (병행수입)', 'Corsair', 274000, 92, NULL);
INSERT INTO power (module_id, rated_power, has_16pin, pcie_8pin_count, certification, form_factor) VALUES (LAST_INSERT_ID(), 1000, 0, 3, '80PLUS PLATINUM', 'SFX');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@power, 'Corsair HX1000i 화이트', 'Corsair', 298000, 92, NULL);
INSERT INTO power (module_id, rated_power, has_16pin, pcie_8pin_count, certification, form_factor) VALUES (LAST_INSERT_ID(), 1000, 1, 6, '80PLUS PLATINUM', 'ATX');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@power, 'Corsair HX1000i (병행수입)', 'Corsair', 266000, 92, NULL);
INSERT INTO power (module_id, rated_power, has_16pin, pcie_8pin_count, certification, form_factor) VALUES (LAST_INSERT_ID(), 1000, 1, 6, '80PLUS PLATINUM', 'ATX');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@power, 'Corsair HX1000i (벌크)', 'Corsair', 260000, 92, NULL);
INSERT INTO power (module_id, rated_power, has_16pin, pcie_8pin_count, certification, form_factor) VALUES (LAST_INSERT_ID(), 1000, 1, 6, '80PLUS PLATINUM', 'ATX');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@power, 'Corsair HX1200i (병행수입)', 'Corsair', 299000, 92, NULL);
INSERT INTO power (module_id, rated_power, has_16pin, pcie_8pin_count, certification, form_factor) VALUES (LAST_INSERT_ID(), 1200, 1, 8, '80PLUS PLATINUM', 'ATX');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@power, 'Corsair HX1500i (병행수입)', 'Corsair', 377000, 92, NULL);
INSERT INTO power (module_id, rated_power, has_16pin, pcie_8pin_count, certification, form_factor) VALUES (LAST_INSERT_ID(), 1500, 1, 8, '80PLUS PLATINUM', 'ATX');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@power, 'Corsair AX1600i 화이트', 'Corsair', 548000, 94, NULL);
INSERT INTO power (module_id, rated_power, has_16pin, pcie_8pin_count, certification, form_factor) VALUES (LAST_INSERT_ID(), 1600, 1, 8, '80PLUS TITANIUM', 'ATX');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@power, 'Corsair AX1600i (병행수입)', 'Corsair', 470000, 94, NULL);
INSERT INTO power (module_id, rated_power, has_16pin, pcie_8pin_count, certification, form_factor) VALUES (LAST_INSERT_ID(), 1600, 1, 8, '80PLUS TITANIUM', 'ATX');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@power, '슈퍼플라워 SF-750F14XG LEADEX VII GOLD (벌크)', '슈퍼플라워', 156000, 90, NULL);
INSERT INTO power (module_id, rated_power, has_16pin, pcie_8pin_count, certification, form_factor) VALUES (LAST_INSERT_ID(), 750, 1, 4, '80PLUS GOLD', 'ATX');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@power, '슈퍼플라워 SF-1000F14XG LEADEX VII GOLD 화이트', '슈퍼플라워', 228000, 90, NULL);
INSERT INTO power (module_id, rated_power, has_16pin, pcie_8pin_count, certification, form_factor) VALUES (LAST_INSERT_ID(), 1000, 1, 6, '80PLUS GOLD', 'ATX');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@power, '슈퍼플라워 SF-1300F14XG LEADEX VII GOLD (벌크)', '슈퍼플라워', 236000, 90, NULL);
INSERT INTO power (module_id, rated_power, has_16pin, pcie_8pin_count, certification, form_factor) VALUES (LAST_INSERT_ID(), 1300, 1, 8, '80PLUS GOLD', 'ATX');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@power, '슈퍼플라워 LEADEX III GOLD 650W 화이트', '슈퍼플라워', 143000, 90, NULL);
INSERT INTO power (module_id, rated_power, has_16pin, pcie_8pin_count, certification, form_factor) VALUES (LAST_INSERT_ID(), 650, 0, 2, '80PLUS GOLD', 'ATX');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@power, '슈퍼플라워 LEADEX III GOLD 750W 화이트', '슈퍼플라워', 156000, 90, NULL);
INSERT INTO power (module_id, rated_power, has_16pin, pcie_8pin_count, certification, form_factor) VALUES (LAST_INSERT_ID(), 750, 0, 4, '80PLUS GOLD', 'ATX');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@power, '슈퍼플라워 LEADEX III GOLD 750W (병행수입)', '슈퍼플라워', 134000, 90, NULL);
INSERT INTO power (module_id, rated_power, has_16pin, pcie_8pin_count, certification, form_factor) VALUES (LAST_INSERT_ID(), 750, 0, 4, '80PLUS GOLD', 'ATX');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@power, '슈퍼플라워 LEADEX III GOLD 750W (벌크)', '슈퍼플라워', 132000, 90, NULL);
INSERT INTO power (module_id, rated_power, has_16pin, pcie_8pin_count, certification, form_factor) VALUES (LAST_INSERT_ID(), 750, 0, 4, '80PLUS GOLD', 'ATX');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@power, '슈퍼플라워 LEADEX III GOLD 850W 화이트', '슈퍼플라워', 171000, 90, NULL);
INSERT INTO power (module_id, rated_power, has_16pin, pcie_8pin_count, certification, form_factor) VALUES (LAST_INSERT_ID(), 850, 0, 4, '80PLUS GOLD', 'ATX');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@power, '슈퍼플라워 LEADEX PLATINUM SE 1000W (병행수입)', '슈퍼플라워', 210000, 92, NULL);
INSERT INTO power (module_id, rated_power, has_16pin, pcie_8pin_count, certification, form_factor) VALUES (LAST_INSERT_ID(), 1000, 0, 6, '80PLUS PLATINUM', 'ATX');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@power, '슈퍼플라워 LEADEX PLATINUM SE 1200W 화이트', '슈퍼플라워', 290000, 92, NULL);
INSERT INTO power (module_id, rated_power, has_16pin, pcie_8pin_count, certification, form_factor) VALUES (LAST_INSERT_ID(), 1200, 0, 8, '80PLUS PLATINUM', 'ATX');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@power, 'FSP HYPER K PRO 500W 80PLUS STANDARD 화이트', 'FSP', 87000, 80, NULL);
INSERT INTO power (module_id, rated_power, has_16pin, pcie_8pin_count, certification, form_factor) VALUES (LAST_INSERT_ID(), 500, 0, 1, '80PLUS STANDARD', 'ATX');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@power, 'FSP HYPER K PRO 500W 80PLUS STANDARD (병행수입)', 'FSP', 78000, 80, NULL);
INSERT INTO power (module_id, rated_power, has_16pin, pcie_8pin_count, certification, form_factor) VALUES (LAST_INSERT_ID(), 500, 0, 1, '80PLUS STANDARD', 'ATX');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@power, 'FSP HYPER K PRO 500W 80PLUS STANDARD (벌크)', 'FSP', 75000, 80, NULL);
INSERT INTO power (module_id, rated_power, has_16pin, pcie_8pin_count, certification, form_factor) VALUES (LAST_INSERT_ID(), 500, 0, 1, '80PLUS STANDARD', 'ATX');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@power, 'FSP HYPER K PRO 600W 80PLUS STANDARD 화이트', 'FSP', 93000, 80, NULL);
INSERT INTO power (module_id, rated_power, has_16pin, pcie_8pin_count, certification, form_factor) VALUES (LAST_INSERT_ID(), 600, 0, 2, '80PLUS STANDARD', 'ATX');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@power, 'FSP HYPER K PRO 600W 80PLUS STANDARD (병행수입)', 'FSP', 83000, 80, NULL);
INSERT INTO power (module_id, rated_power, has_16pin, pcie_8pin_count, certification, form_factor) VALUES (LAST_INSERT_ID(), 600, 0, 2, '80PLUS STANDARD', 'ATX');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@power, 'FSP HYDRO G PRO 850W 80PLUS GOLD ATX3.0 화이트', 'FSP', 199000, 90, NULL);
INSERT INTO power (module_id, rated_power, has_16pin, pcie_8pin_count, certification, form_factor) VALUES (LAST_INSERT_ID(), 850, 1, 4, '80PLUS GOLD', 'ATX');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@power, 'FSP HYDRO G PRO 850W 80PLUS GOLD ATX3.0 (병행수입)', 'FSP', 167000, 90, NULL);
INSERT INTO power (module_id, rated_power, has_16pin, pcie_8pin_count, certification, form_factor) VALUES (LAST_INSERT_ID(), 850, 1, 4, '80PLUS GOLD', 'ATX');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@power, 'FSP HYDRO G PRO 850W 80PLUS GOLD ATX3.0 (벌크)', 'FSP', 167000, 90, NULL);
INSERT INTO power (module_id, rated_power, has_16pin, pcie_8pin_count, certification, form_factor) VALUES (LAST_INSERT_ID(), 850, 1, 4, '80PLUS GOLD', 'ATX');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@power, 'FSP HYDRO G PRO 1000W 80PLUS GOLD ATX3.0 (벌크)', 'FSP', 187000, 90, NULL);
INSERT INTO power (module_id, rated_power, has_16pin, pcie_8pin_count, certification, form_factor) VALUES (LAST_INSERT_ID(), 1000, 1, 6, '80PLUS GOLD', 'ATX');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@power, 'FSP DAGGER PRO 650W SFX 80PLUS GOLD ATX3.0 (벌크)', 'FSP', 172000, 90, NULL);
INSERT INTO power (module_id, rated_power, has_16pin, pcie_8pin_count, certification, form_factor) VALUES (LAST_INSERT_ID(), 650, 1, 2, '80PLUS GOLD', 'SFX');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@power, 'FSP DAGGER PRO 750W SFX 80PLUS GOLD ATX3.0 (병행수입)', 'FSP', 197000, 90, NULL);
INSERT INTO power (module_id, rated_power, has_16pin, pcie_8pin_count, certification, form_factor) VALUES (LAST_INSERT_ID(), 750, 1, 3, '80PLUS GOLD', 'SFX');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@power, 'FSP DAGGER PRO 850W SFX 80PLUS GOLD ATX3.0 화이트', 'FSP', 248000, 90, NULL);
INSERT INTO power (module_id, rated_power, has_16pin, pcie_8pin_count, certification, form_factor) VALUES (LAST_INSERT_ID(), 850, 1, 3, '80PLUS GOLD', 'SFX');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@power, '잘만 MegaMax 500W 80PLUS STANDARD 화이트', '잘만', 79000, 80, NULL);
INSERT INTO power (module_id, rated_power, has_16pin, pcie_8pin_count, certification, form_factor) VALUES (LAST_INSERT_ID(), 500, 0, 1, '80PLUS STANDARD', 'ATX');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@power, '잘만 MegaMax 500W 80PLUS STANDARD (병행수입)', '잘만', 69000, 80, NULL);
INSERT INTO power (module_id, rated_power, has_16pin, pcie_8pin_count, certification, form_factor) VALUES (LAST_INSERT_ID(), 500, 0, 1, '80PLUS STANDARD', 'ATX');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@power, '잘만 MegaMax 500W 80PLUS STANDARD (벌크)', '잘만', 66000, 80, NULL);
INSERT INTO power (module_id, rated_power, has_16pin, pcie_8pin_count, certification, form_factor) VALUES (LAST_INSERT_ID(), 500, 0, 1, '80PLUS STANDARD', 'ATX');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@power, '잘만 MegaMax 600W 80PLUS STANDARD 화이트', '잘만', 90000, 80, NULL);
INSERT INTO power (module_id, rated_power, has_16pin, pcie_8pin_count, certification, form_factor) VALUES (LAST_INSERT_ID(), 600, 0, 2, '80PLUS STANDARD', 'ATX');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@power, '잘만 MegaMax 600W 80PLUS STANDARD (벌크)', '잘만', 74000, 80, NULL);
INSERT INTO power (module_id, rated_power, has_16pin, pcie_8pin_count, certification, form_factor) VALUES (LAST_INSERT_ID(), 600, 0, 2, '80PLUS STANDARD', 'ATX');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@power, '잘만 MegaMax 700W 80PLUS STANDARD 화이트', '잘만', 95000, 80, NULL);
INSERT INTO power (module_id, rated_power, has_16pin, pcie_8pin_count, certification, form_factor) VALUES (LAST_INSERT_ID(), 700, 0, 2, '80PLUS STANDARD', 'ATX');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@power, '잘만 MegaMax 700W 80PLUS STANDARD (벌크)', '잘만', 81000, 80, NULL);
INSERT INTO power (module_id, rated_power, has_16pin, pcie_8pin_count, certification, form_factor) VALUES (LAST_INSERT_ID(), 700, 0, 2, '80PLUS STANDARD', 'ATX');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@power, '잘만 TeraMax II 750W 80PLUS GOLD 화이트', '잘만', 172000, 90, NULL);
INSERT INTO power (module_id, rated_power, has_16pin, pcie_8pin_count, certification, form_factor) VALUES (LAST_INSERT_ID(), 750, 1, 4, '80PLUS GOLD', 'ATX');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@power, '잘만 TeraMax II 850W 80PLUS GOLD 화이트', '잘만', 190000, 90, NULL);
INSERT INTO power (module_id, rated_power, has_16pin, pcie_8pin_count, certification, form_factor) VALUES (LAST_INSERT_ID(), 850, 1, 4, '80PLUS GOLD', 'ATX');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@power, '잘만 TeraMax II 850W 80PLUS GOLD (병행수입)', '잘만', 165000, 90, NULL);
INSERT INTO power (module_id, rated_power, has_16pin, pcie_8pin_count, certification, form_factor) VALUES (LAST_INSERT_ID(), 850, 1, 4, '80PLUS GOLD', 'ATX');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@power, '잘만 TeraMax II 850W 80PLUS GOLD (벌크)', '잘만', 160000, 90, NULL);
INSERT INTO power (module_id, rated_power, has_16pin, pcie_8pin_count, certification, form_factor) VALUES (LAST_INSERT_ID(), 850, 1, 4, '80PLUS GOLD', 'ATX');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@power, '잘만 TeraMax II 1000W 80PLUS GOLD (병행수입)', '잘만', 175000, 90, NULL);
INSERT INTO power (module_id, rated_power, has_16pin, pcie_8pin_count, certification, form_factor) VALUES (LAST_INSERT_ID(), 1000, 1, 6, '80PLUS GOLD', 'ATX');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@power, '잘만 TeraMax II 1000W 80PLUS GOLD (벌크)', '잘만', 174000, 90, NULL);
INSERT INTO power (module_id, rated_power, has_16pin, pcie_8pin_count, certification, form_factor) VALUES (LAST_INSERT_ID(), 1000, 1, 6, '80PLUS GOLD', 'ATX');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@power, '잘만 TeraMax II 1200W 80PLUS GOLD (병행수입)', '잘만', 215000, 90, NULL);
INSERT INTO power (module_id, rated_power, has_16pin, pcie_8pin_count, certification, form_factor) VALUES (LAST_INSERT_ID(), 1200, 1, 8, '80PLUS GOLD', 'ATX');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@power, '잘만 GigaMax III 650W 80PLUS BRONZE (벌크)', '잘만', 100000, 85, NULL);
INSERT INTO power (module_id, rated_power, has_16pin, pcie_8pin_count, certification, form_factor) VALUES (LAST_INSERT_ID(), 650, 0, 2, '80PLUS BRONZE', 'ATX');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@power, '잘만 GigaMax III 750W 80PLUS BRONZE (벌크)', '잘만', 110000, 85, NULL);
INSERT INTO power (module_id, rated_power, has_16pin, pcie_8pin_count, certification, form_factor) VALUES (LAST_INSERT_ID(), 750, 0, 4, '80PLUS BRONZE', 'ATX');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@power, '잘만 GigaMax III 850W 80PLUS BRONZE 화이트', '잘만', 142000, 85, NULL);
INSERT INTO power (module_id, rated_power, has_16pin, pcie_8pin_count, certification, form_factor) VALUES (LAST_INSERT_ID(), 850, 0, 4, '80PLUS BRONZE', 'ATX');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@power, '잘만 GigaMax III 850W 80PLUS BRONZE (병행수입)', '잘만', 122000, 85, NULL);
INSERT INTO power (module_id, rated_power, has_16pin, pcie_8pin_count, certification, form_factor) VALUES (LAST_INSERT_ID(), 850, 0, 4, '80PLUS BRONZE', 'ATX');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@power, '잘만 GigaMax III 850W 80PLUS BRONZE (벌크)', '잘만', 122000, 85, NULL);
INSERT INTO power (module_id, rated_power, has_16pin, pcie_8pin_count, certification, form_factor) VALUES (LAST_INSERT_ID(), 850, 0, 4, '80PLUS BRONZE', 'ATX');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@power, '쿨러마스터 MWE BRONZE V2 550W (병행수입)', '쿨러마스터', 93000, 85, NULL);
INSERT INTO power (module_id, rated_power, has_16pin, pcie_8pin_count, certification, form_factor) VALUES (LAST_INSERT_ID(), 550, 0, 2, '80PLUS BRONZE', 'ATX');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@power, '쿨러마스터 MWE BRONZE V2 650W (병행수입)', '쿨러마스터', 104000, 85, NULL);
INSERT INTO power (module_id, rated_power, has_16pin, pcie_8pin_count, certification, form_factor) VALUES (LAST_INSERT_ID(), 650, 0, 2, '80PLUS BRONZE', 'ATX');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@power, '쿨러마스터 MWE BRONZE V2 650W (벌크)', '쿨러마스터', 102000, 85, NULL);
INSERT INTO power (module_id, rated_power, has_16pin, pcie_8pin_count, certification, form_factor) VALUES (LAST_INSERT_ID(), 650, 0, 2, '80PLUS BRONZE', 'ATX');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@power, '쿨러마스터 MWE BRONZE V2 750W (벌크)', '쿨러마스터', 112000, 85, NULL);
INSERT INTO power (module_id, rated_power, has_16pin, pcie_8pin_count, certification, form_factor) VALUES (LAST_INSERT_ID(), 750, 0, 4, '80PLUS BRONZE', 'ATX');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@power, '쿨러마스터 MWE GOLD V2 750W ATX3.0 (벌크)', '쿨러마스터', 149000, 90, NULL);
INSERT INTO power (module_id, rated_power, has_16pin, pcie_8pin_count, certification, form_factor) VALUES (LAST_INSERT_ID(), 750, 1, 4, '80PLUS GOLD', 'ATX');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@power, '쿨러마스터 MWE GOLD V2 850W ATX3.0 (병행수입)', '쿨러마스터', 158000, 90, NULL);
INSERT INTO power (module_id, rated_power, has_16pin, pcie_8pin_count, certification, form_factor) VALUES (LAST_INSERT_ID(), 850, 1, 4, '80PLUS GOLD', 'ATX');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@power, '쿨러마스터 MWE GOLD V2 1050W ATX3.0 (벌크)', '쿨러마스터', 175000, 90, NULL);
INSERT INTO power (module_id, rated_power, has_16pin, pcie_8pin_count, certification, form_factor) VALUES (LAST_INSERT_ID(), 1050, 1, 8, '80PLUS GOLD', 'ATX');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@power, '쿨러마스터 V SFX GOLD 750W ATX3.0 화이트', '쿨러마스터', 219000, 90, NULL);
INSERT INTO power (module_id, rated_power, has_16pin, pcie_8pin_count, certification, form_factor) VALUES (LAST_INSERT_ID(), 750, 1, 3, '80PLUS GOLD', 'SFX');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@power, '쿨러마스터 V SFX GOLD 750W ATX3.0 (벌크)', '쿨러마스터', 192000, 90, NULL);
INSERT INTO power (module_id, rated_power, has_16pin, pcie_8pin_count, certification, form_factor) VALUES (LAST_INSERT_ID(), 750, 1, 3, '80PLUS GOLD', 'SFX');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@power, '쿨러마스터 V SFX GOLD 850W ATX3.0 화이트', '쿨러마스터', 254000, 90, NULL);
INSERT INTO power (module_id, rated_power, has_16pin, pcie_8pin_count, certification, form_factor) VALUES (LAST_INSERT_ID(), 850, 1, 3, '80PLUS GOLD', 'SFX');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@power, '쿨러마스터 V SFX GOLD 850W ATX3.0 (벌크)', '쿨러마스터', 208000, 90, NULL);
INSERT INTO power (module_id, rated_power, has_16pin, pcie_8pin_count, certification, form_factor) VALUES (LAST_INSERT_ID(), 850, 1, 3, '80PLUS GOLD', 'SFX');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@power, 'be quiet! PURE POWER 12 M 550W GOLD (병행수입)', 'be quiet!', 128000, 90, NULL);
INSERT INTO power (module_id, rated_power, has_16pin, pcie_8pin_count, certification, form_factor) VALUES (LAST_INSERT_ID(), 550, 1, 2, '80PLUS GOLD', 'ATX');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@power, 'be quiet! PURE POWER 12 M 650W GOLD (병행수입)', 'be quiet!', 135000, 90, NULL);
INSERT INTO power (module_id, rated_power, has_16pin, pcie_8pin_count, certification, form_factor) VALUES (LAST_INSERT_ID(), 650, 1, 2, '80PLUS GOLD', 'ATX');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@power, 'be quiet! PURE POWER 12 M 650W GOLD (벌크)', 'be quiet!', 126000, 90, NULL);
INSERT INTO power (module_id, rated_power, has_16pin, pcie_8pin_count, certification, form_factor) VALUES (LAST_INSERT_ID(), 650, 1, 2, '80PLUS GOLD', 'ATX');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@power, 'be quiet! PURE POWER 12 M 750W GOLD 화이트', 'be quiet!', 172000, 90, NULL);
INSERT INTO power (module_id, rated_power, has_16pin, pcie_8pin_count, certification, form_factor) VALUES (LAST_INSERT_ID(), 750, 1, 4, '80PLUS GOLD', 'ATX');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@power, 'be quiet! PURE POWER 12 M 850W GOLD (벌크)', 'be quiet!', 162000, 90, NULL);
INSERT INTO power (module_id, rated_power, has_16pin, pcie_8pin_count, certification, form_factor) VALUES (LAST_INSERT_ID(), 850, 1, 4, '80PLUS GOLD', 'ATX');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@power, 'be quiet! PURE POWER 12 M 1000W GOLD (병행수입)', 'be quiet!', 183000, 90, NULL);
INSERT INTO power (module_id, rated_power, has_16pin, pcie_8pin_count, certification, form_factor) VALUES (LAST_INSERT_ID(), 1000, 1, 6, '80PLUS GOLD', 'ATX');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@power, 'be quiet! STRAIGHT POWER 12 750W PLATINUM (벌크)', 'be quiet!', 188000, 92, NULL);
INSERT INTO power (module_id, rated_power, has_16pin, pcie_8pin_count, certification, form_factor) VALUES (LAST_INSERT_ID(), 750, 1, 4, '80PLUS PLATINUM', 'ATX');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@power, 'be quiet! STRAIGHT POWER 12 850W PLATINUM 화이트', 'be quiet!', 244000, 92, NULL);
INSERT INTO power (module_id, rated_power, has_16pin, pcie_8pin_count, certification, form_factor) VALUES (LAST_INSERT_ID(), 850, 1, 4, '80PLUS PLATINUM', 'ATX');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@power, 'be quiet! STRAIGHT POWER 12 850W PLATINUM (병행수입)', 'be quiet!', 212000, 92, NULL);
INSERT INTO power (module_id, rated_power, has_16pin, pcie_8pin_count, certification, form_factor) VALUES (LAST_INSERT_ID(), 850, 1, 4, '80PLUS PLATINUM', 'ATX');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@power, 'be quiet! STRAIGHT POWER 12 1000W PLATINUM (벌크)', 'be quiet!', 237000, 92, NULL);
INSERT INTO power (module_id, rated_power, has_16pin, pcie_8pin_count, certification, form_factor) VALUES (LAST_INSERT_ID(), 1000, 1, 6, '80PLUS PLATINUM', 'ATX');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@power, 'be quiet! STRAIGHT POWER 12 1200W PLATINUM (벌크)', 'be quiet!', 275000, 92, NULL);
INSERT INTO power (module_id, rated_power, has_16pin, pcie_8pin_count, certification, form_factor) VALUES (LAST_INSERT_ID(), 1200, 1, 8, '80PLUS PLATINUM', 'ATX');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@power, 'be quiet! DARK POWER 13 850W TITANIUM 화이트', 'be quiet!', 309000, 94, NULL);
INSERT INTO power (module_id, rated_power, has_16pin, pcie_8pin_count, certification, form_factor) VALUES (LAST_INSERT_ID(), 850, 1, 4, '80PLUS TITANIUM', 'ATX');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@power, 'be quiet! DARK POWER 13 850W TITANIUM (벌크)', 'be quiet!', 258000, 94, NULL);
INSERT INTO power (module_id, rated_power, has_16pin, pcie_8pin_count, certification, form_factor) VALUES (LAST_INSERT_ID(), 850, 1, 4, '80PLUS TITANIUM', 'ATX');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@power, 'be quiet! DARK POWER 13 1000W TITANIUM (벌크)', 'be quiet!', 277000, 94, NULL);
INSERT INTO power (module_id, rated_power, has_16pin, pcie_8pin_count, certification, form_factor) VALUES (LAST_INSERT_ID(), 1000, 1, 6, '80PLUS TITANIUM', 'ATX');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@power, 'be quiet! SYSTEM POWER 10 450W BRONZE 화이트', 'be quiet!', 91000, 85, NULL);
INSERT INTO power (module_id, rated_power, has_16pin, pcie_8pin_count, certification, form_factor) VALUES (LAST_INSERT_ID(), 450, 0, 1, '80PLUS BRONZE', 'ATX');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@power, 'be quiet! SYSTEM POWER 10 450W BRONZE (병행수입)', 'be quiet!', 81000, 85, NULL);
INSERT INTO power (module_id, rated_power, has_16pin, pcie_8pin_count, certification, form_factor) VALUES (LAST_INSERT_ID(), 450, 0, 1, '80PLUS BRONZE', 'ATX');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@power, 'be quiet! SYSTEM POWER 10 550W BRONZE (병행수입)', 'be quiet!', 98000, 85, NULL);
INSERT INTO power (module_id, rated_power, has_16pin, pcie_8pin_count, certification, form_factor) VALUES (LAST_INSERT_ID(), 550, 0, 2, '80PLUS BRONZE', 'ATX');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@power, 'be quiet! SYSTEM POWER 10 650W BRONZE 화이트', 'be quiet!', 124000, 85, NULL);
INSERT INTO power (module_id, rated_power, has_16pin, pcie_8pin_count, certification, form_factor) VALUES (LAST_INSERT_ID(), 650, 0, 2, '80PLUS BRONZE', 'ATX');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@power, 'be quiet! SYSTEM POWER 10 650W BRONZE (병행수입)', 'be quiet!', 110000, 85, NULL);
INSERT INTO power (module_id, rated_power, has_16pin, pcie_8pin_count, certification, form_factor) VALUES (LAST_INSERT_ID(), 650, 0, 2, '80PLUS BRONZE', 'ATX');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@power, 'be quiet! SYSTEM POWER 10 650W BRONZE (벌크)', 'be quiet!', 103000, 85, NULL);
INSERT INTO power (module_id, rated_power, has_16pin, pcie_8pin_count, certification, form_factor) VALUES (LAST_INSERT_ID(), 650, 0, 2, '80PLUS BRONZE', 'ATX');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@power, 'be quiet! SYSTEM POWER 10 750W BRONZE (병행수입)', 'be quiet!', 113000, 85, NULL);
INSERT INTO power (module_id, rated_power, has_16pin, pcie_8pin_count, certification, form_factor) VALUES (LAST_INSERT_ID(), 750, 0, 4, '80PLUS BRONZE', 'ATX');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@power, '맥스엘리트 MAXWELL BANGBANG 500W 80PLUS STANDARD 화이트', '맥스엘리트', 75000, 80, NULL);
INSERT INTO power (module_id, rated_power, has_16pin, pcie_8pin_count, certification, form_factor) VALUES (LAST_INSERT_ID(), 500, 0, 1, '80PLUS STANDARD', 'ATX');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@power, '맥스엘리트 MAXWELL BANGBANG 500W 80PLUS STANDARD (벌크)', '맥스엘리트', 65000, 80, NULL);
INSERT INTO power (module_id, rated_power, has_16pin, pcie_8pin_count, certification, form_factor) VALUES (LAST_INSERT_ID(), 500, 0, 1, '80PLUS STANDARD', 'ATX');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@power, '맥스엘리트 MAXWELL BANGBANG 600W 80PLUS STANDARD (병행수입)', '맥스엘리트', 70000, 80, NULL);
INSERT INTO power (module_id, rated_power, has_16pin, pcie_8pin_count, certification, form_factor) VALUES (LAST_INSERT_ID(), 600, 0, 2, '80PLUS STANDARD', 'ATX');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@power, '맥스엘리트 MAXWELL BANGBANG 600W 80PLUS STANDARD (벌크)', '맥스엘리트', 68000, 80, NULL);
INSERT INTO power (module_id, rated_power, has_16pin, pcie_8pin_count, certification, form_factor) VALUES (LAST_INSERT_ID(), 600, 0, 2, '80PLUS STANDARD', 'ATX');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@power, '맥스엘리트 MAXWELL BANGBANG 700W 80PLUS STANDARD 화이트', '맥스엘리트', 90000, 80, NULL);
INSERT INTO power (module_id, rated_power, has_16pin, pcie_8pin_count, certification, form_factor) VALUES (LAST_INSERT_ID(), 700, 0, 2, '80PLUS STANDARD', 'ATX');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@power, '맥스엘리트 MAXWELL BANGBANG 700W 80PLUS STANDARD (병행수입)', '맥스엘리트', 80000, 80, NULL);
INSERT INTO power (module_id, rated_power, has_16pin, pcie_8pin_count, certification, form_factor) VALUES (LAST_INSERT_ID(), 700, 0, 2, '80PLUS STANDARD', 'ATX');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@power, '맥스엘리트 MAXWELL BANGBANG 700W 80PLUS STANDARD (벌크)', '맥스엘리트', 77000, 80, NULL);
INSERT INTO power (module_id, rated_power, has_16pin, pcie_8pin_count, certification, form_factor) VALUES (LAST_INSERT_ID(), 700, 0, 2, '80PLUS STANDARD', 'ATX');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@power, 'Thermaltake Toughpower GF3 750W GOLD 화이트', 'Thermaltake', 188000, 90, NULL);
INSERT INTO power (module_id, rated_power, has_16pin, pcie_8pin_count, certification, form_factor) VALUES (LAST_INSERT_ID(), 750, 1, 4, '80PLUS GOLD', 'ATX');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@power, 'Thermaltake Toughpower GF3 850W GOLD (병행수입)', 'Thermaltake', 173000, 90, NULL);
INSERT INTO power (module_id, rated_power, has_16pin, pcie_8pin_count, certification, form_factor) VALUES (LAST_INSERT_ID(), 850, 1, 4, '80PLUS GOLD', 'ATX');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@power, 'Thermaltake Toughpower GF3 1000W GOLD (병행수입)', 'Thermaltake', 190000, 90, NULL);
INSERT INTO power (module_id, rated_power, has_16pin, pcie_8pin_count, certification, form_factor) VALUES (LAST_INSERT_ID(), 1000, 1, 6, '80PLUS GOLD', 'ATX');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@power, 'Thermaltake Toughpower GF3 1200W GOLD (벌크)', 'Thermaltake', 218000, 90, NULL);
INSERT INTO power (module_id, rated_power, has_16pin, pcie_8pin_count, certification, form_factor) VALUES (LAST_INSERT_ID(), 1200, 1, 8, '80PLUS GOLD', 'ATX');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@power, 'Thermaltake Toughpower GF3 1350W GOLD (벌크)', 'Thermaltake', 237000, 90, NULL);
INSERT INTO power (module_id, rated_power, has_16pin, pcie_8pin_count, certification, form_factor) VALUES (LAST_INSERT_ID(), 1350, 1, 8, '80PLUS GOLD', 'ATX');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@power, 'Thermaltake Smart BX1 550W BRONZE 화이트', 'Thermaltake', 108000, 85, NULL);
INSERT INTO power (module_id, rated_power, has_16pin, pcie_8pin_count, certification, form_factor) VALUES (LAST_INSERT_ID(), 550, 0, 2, '80PLUS BRONZE', 'ATX');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@power, 'Thermaltake Smart BX1 650W BRONZE 화이트', 'Thermaltake', 114000, 85, NULL);
INSERT INTO power (module_id, rated_power, has_16pin, pcie_8pin_count, certification, form_factor) VALUES (LAST_INSERT_ID(), 650, 0, 2, '80PLUS BRONZE', 'ATX');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@power, 'Thermaltake Smart BX1 650W BRONZE (병행수입)', 'Thermaltake', 97000, 85, NULL);
INSERT INTO power (module_id, rated_power, has_16pin, pcie_8pin_count, certification, form_factor) VALUES (LAST_INSERT_ID(), 650, 0, 2, '80PLUS BRONZE', 'ATX');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@power, 'Thermaltake Smart BX1 750W BRONZE (벌크)', 'Thermaltake', 109000, 85, NULL);
INSERT INTO power (module_id, rated_power, has_16pin, pcie_8pin_count, certification, form_factor) VALUES (LAST_INSERT_ID(), 750, 0, 4, '80PLUS BRONZE', 'ATX');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@power, 'ASUS ROG STRIX 750W GOLD Aura Edition 화이트', 'ASUS', 215000, 90, NULL);
INSERT INTO power (module_id, rated_power, has_16pin, pcie_8pin_count, certification, form_factor) VALUES (LAST_INSERT_ID(), 750, 1, 4, '80PLUS GOLD', 'ATX');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@power, 'ASUS ROG STRIX 750W GOLD Aura Edition (병행수입)', 'ASUS', 187000, 90, NULL);
INSERT INTO power (module_id, rated_power, has_16pin, pcie_8pin_count, certification, form_factor) VALUES (LAST_INSERT_ID(), 750, 1, 4, '80PLUS GOLD', 'ATX');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@power, 'ASUS ROG STRIX 750W GOLD Aura Edition (벌크)', 'ASUS', 182000, 90, NULL);
INSERT INTO power (module_id, rated_power, has_16pin, pcie_8pin_count, certification, form_factor) VALUES (LAST_INSERT_ID(), 750, 1, 4, '80PLUS GOLD', 'ATX');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@power, 'ASUS ROG STRIX 850W GOLD Aura Edition (벌크)', 'ASUS', 195000, 90, NULL);
INSERT INTO power (module_id, rated_power, has_16pin, pcie_8pin_count, certification, form_factor) VALUES (LAST_INSERT_ID(), 850, 1, 4, '80PLUS GOLD', 'ATX');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@power, 'ASUS ROG STRIX 1000W GOLD Aura Edition 화이트', 'ASUS', 274000, 90, NULL);
INSERT INTO power (module_id, rated_power, has_16pin, pcie_8pin_count, certification, form_factor) VALUES (LAST_INSERT_ID(), 1000, 1, 6, '80PLUS GOLD', 'ATX');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@power, 'ASUS ROG STRIX 1000W GOLD Aura Edition (병행수입)', 'ASUS', 236000, 90, NULL);
INSERT INTO power (module_id, rated_power, has_16pin, pcie_8pin_count, certification, form_factor) VALUES (LAST_INSERT_ID(), 1000, 1, 6, '80PLUS GOLD', 'ATX');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@power, 'ASUS ROG STRIX 1000W GOLD Aura Edition (벌크)', 'ASUS', 232000, 90, NULL);
INSERT INTO power (module_id, rated_power, has_16pin, pcie_8pin_count, certification, form_factor) VALUES (LAST_INSERT_ID(), 1000, 1, 6, '80PLUS GOLD', 'ATX');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@power, 'ASUS ROG STRIX 1200W GOLD Aura Edition (병행수입)', 'ASUS', 277000, 90, NULL);
INSERT INTO power (module_id, rated_power, has_16pin, pcie_8pin_count, certification, form_factor) VALUES (LAST_INSERT_ID(), 1200, 1, 8, '80PLUS GOLD', 'ATX');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@power, 'ASUS TUF GAMING 750W GOLD (병행수입)', 'ASUS', 161000, 90, NULL);
INSERT INTO power (module_id, rated_power, has_16pin, pcie_8pin_count, certification, form_factor) VALUES (LAST_INSERT_ID(), 750, 1, 4, '80PLUS GOLD', 'ATX');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@power, 'ASUS TUF GAMING 850W GOLD (병행수입)', 'ASUS', 173000, 90, NULL);
INSERT INTO power (module_id, rated_power, has_16pin, pcie_8pin_count, certification, form_factor) VALUES (LAST_INSERT_ID(), 850, 1, 4, '80PLUS GOLD', 'ATX');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@power, 'ASUS TUF GAMING 1000W GOLD (병행수입)', 'ASUS', 184000, 90, NULL);
INSERT INTO power (module_id, rated_power, has_16pin, pcie_8pin_count, certification, form_factor) VALUES (LAST_INSERT_ID(), 1000, 1, 6, '80PLUS GOLD', 'ATX');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@power, 'ASUS TUF GAMING 1200W GOLD (벌크)', 'ASUS', 209000, 90, NULL);
INSERT INTO power (module_id, rated_power, has_16pin, pcie_8pin_count, certification, form_factor) VALUES (LAST_INSERT_ID(), 1200, 1, 8, '80PLUS GOLD', 'ATX');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@power, 'ASUS ROG LOKI SFX-L 850W PLATINUM 화이트', 'ASUS', 293000, 92, NULL);
INSERT INTO power (module_id, rated_power, has_16pin, pcie_8pin_count, certification, form_factor) VALUES (LAST_INSERT_ID(), 850, 1, 3, '80PLUS PLATINUM', 'SFX');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@power, 'ASUS ROG LOKI SFX-L 850W PLATINUM (병행수입)', 'ASUS', 250000, 92, NULL);
INSERT INTO power (module_id, rated_power, has_16pin, pcie_8pin_count, certification, form_factor) VALUES (LAST_INSERT_ID(), 850, 1, 3, '80PLUS PLATINUM', 'SFX');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@power, 'ASUS ROG LOKI SFX-L 1000W PLATINUM 화이트', 'ASUS', 327000, 92, NULL);
INSERT INTO power (module_id, rated_power, has_16pin, pcie_8pin_count, certification, form_factor) VALUES (LAST_INSERT_ID(), 1000, 1, 4, '80PLUS PLATINUM', 'SFX');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@power, 'ASUS ROG LOKI SFX-L 1000W PLATINUM (벌크)', 'ASUS', 277000, 92, NULL);
INSERT INTO power (module_id, rated_power, has_16pin, pcie_8pin_count, certification, form_factor) VALUES (LAST_INSERT_ID(), 1000, 1, 4, '80PLUS PLATINUM', 'SFX');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@power, 'ASUS ROG LOKI SFX-L 1200W PLATINUM (병행수입)', 'ASUS', 324000, 92, NULL);
INSERT INTO power (module_id, rated_power, has_16pin, pcie_8pin_count, certification, form_factor) VALUES (LAST_INSERT_ID(), 1200, 1, 6, '80PLUS PLATINUM', 'SFX');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@power, 'ASUS ROG LOKI SFX-L 1200W PLATINUM (벌크)', 'ASUS', 321000, 92, NULL);
INSERT INTO power (module_id, rated_power, has_16pin, pcie_8pin_count, certification, form_factor) VALUES (LAST_INSERT_ID(), 1200, 1, 6, '80PLUS PLATINUM', 'SFX');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@power, 'ASUS ROG THOR 1000P2 PLATINUM (병행수입)', 'ASUS', 287000, 92, NULL);
INSERT INTO power (module_id, rated_power, has_16pin, pcie_8pin_count, certification, form_factor) VALUES (LAST_INSERT_ID(), 1000, 1, 6, '80PLUS PLATINUM', 'ATX');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@power, 'ASUS ROG THOR 1200P2 PLATINUM (병행수입)', 'ASUS', 346000, 92, NULL);
INSERT INTO power (module_id, rated_power, has_16pin, pcie_8pin_count, certification, form_factor) VALUES (LAST_INSERT_ID(), 1200, 1, 8, '80PLUS PLATINUM', 'ATX');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@power, 'MSI MAG A650GL PCIE5 GOLD (병행수입)', 'MSI', 122000, 90, NULL);
INSERT INTO power (module_id, rated_power, has_16pin, pcie_8pin_count, certification, form_factor) VALUES (LAST_INSERT_ID(), 650, 1, 2, '80PLUS GOLD', 'ATX');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@power, 'MSI MAG A750GL PCIE5 GOLD (벌크)', 'MSI', 136000, 90, NULL);
INSERT INTO power (module_id, rated_power, has_16pin, pcie_8pin_count, certification, form_factor) VALUES (LAST_INSERT_ID(), 750, 1, 4, '80PLUS GOLD', 'ATX');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@power, 'MSI MAG A850GL PCIE5 GOLD (벌크)', 'MSI', 142000, 90, NULL);
INSERT INTO power (module_id, rated_power, has_16pin, pcie_8pin_count, certification, form_factor) VALUES (LAST_INSERT_ID(), 850, 1, 4, '80PLUS GOLD', 'ATX');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@power, 'MSI MAG A1000GL PCIE5 GOLD (벌크)', 'MSI', 172000, 90, NULL);
INSERT INTO power (module_id, rated_power, has_16pin, pcie_8pin_count, certification, form_factor) VALUES (LAST_INSERT_ID(), 1000, 1, 6, '80PLUS GOLD', 'ATX');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@power, 'MSI MPG A850G PCIE5 GOLD (병행수입)', 'MSI', 181000, 90, NULL);
INSERT INTO power (module_id, rated_power, has_16pin, pcie_8pin_count, certification, form_factor) VALUES (LAST_INSERT_ID(), 850, 1, 4, '80PLUS GOLD', 'ATX');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@power, 'MSI MPG A1000G PCIE5 GOLD 화이트', 'MSI', 223000, 90, NULL);
INSERT INTO power (module_id, rated_power, has_16pin, pcie_8pin_count, certification, form_factor) VALUES (LAST_INSERT_ID(), 1000, 1, 6, '80PLUS GOLD', 'ATX');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@power, 'MSI MPG A1000G PCIE5 GOLD (벌크)', 'MSI', 186000, 90, NULL);
INSERT INTO power (module_id, rated_power, has_16pin, pcie_8pin_count, certification, form_factor) VALUES (LAST_INSERT_ID(), 1000, 1, 6, '80PLUS GOLD', 'ATX');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@power, 'MSI MAG A550BN BRONZE (병행수입)', 'MSI', 87000, 85, NULL);
INSERT INTO power (module_id, rated_power, has_16pin, pcie_8pin_count, certification, form_factor) VALUES (LAST_INSERT_ID(), 550, 0, 2, '80PLUS BRONZE', 'ATX');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@power, 'MSI MAG A650BN BRONZE (병행수입)', 'MSI', 97000, 85, NULL);
INSERT INTO power (module_id, rated_power, has_16pin, pcie_8pin_count, certification, form_factor) VALUES (LAST_INSERT_ID(), 650, 0, 2, '80PLUS BRONZE', 'ATX');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@power, 'MSI MAG A750BN BRONZE 화이트', 'MSI', 123000, 85, NULL);
INSERT INTO power (module_id, rated_power, has_16pin, pcie_8pin_count, certification, form_factor) VALUES (LAST_INSERT_ID(), 750, 0, 4, '80PLUS BRONZE', 'ATX');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@power, 'GIGABYTE UD750GM PG5 GOLD (벌크)', 'GIGABYTE', 146000, 90, NULL);
INSERT INTO power (module_id, rated_power, has_16pin, pcie_8pin_count, certification, form_factor) VALUES (LAST_INSERT_ID(), 750, 1, 4, '80PLUS GOLD', 'ATX');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@power, 'GIGABYTE UD850GM PG5 GOLD (병행수입)', 'GIGABYTE', 157000, 90, NULL);
INSERT INTO power (module_id, rated_power, has_16pin, pcie_8pin_count, certification, form_factor) VALUES (LAST_INSERT_ID(), 850, 1, 4, '80PLUS GOLD', 'ATX');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@power, 'GIGABYTE UD1000GM PG5 GOLD 화이트', 'GIGABYTE', 196000, 90, NULL);
INSERT INTO power (module_id, rated_power, has_16pin, pcie_8pin_count, certification, form_factor) VALUES (LAST_INSERT_ID(), 1000, 1, 6, '80PLUS GOLD', 'ATX');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@power, 'NZXT C850 GOLD ATX3.1 화이트', 'NZXT', 204000, 90, NULL);
INSERT INTO power (module_id, rated_power, has_16pin, pcie_8pin_count, certification, form_factor) VALUES (LAST_INSERT_ID(), 850, 1, 4, '80PLUS GOLD', 'ATX');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@power, 'NZXT C850 GOLD ATX3.1 (병행수입)', 'NZXT', 173000, 90, NULL);
INSERT INTO power (module_id, rated_power, has_16pin, pcie_8pin_count, certification, form_factor) VALUES (LAST_INSERT_ID(), 850, 1, 4, '80PLUS GOLD', 'ATX');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@power, 'NZXT C1000 GOLD ATX3.1 (벌크)', 'NZXT', 197000, 90, NULL);
INSERT INTO power (module_id, rated_power, has_16pin, pcie_8pin_count, certification, form_factor) VALUES (LAST_INSERT_ID(), 1000, 1, 6, '80PLUS GOLD', 'ATX');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@power, 'NZXT C1200 GOLD ATX3.1 화이트', 'NZXT', 266000, 90, NULL);
INSERT INTO power (module_id, rated_power, has_16pin, pcie_8pin_count, certification, form_factor) VALUES (LAST_INSERT_ID(), 1200, 1, 8, '80PLUS GOLD', 'ATX');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@power, 'NZXT C1200 GOLD ATX3.1 (병행수입)', 'NZXT', 224000, 90, NULL);
INSERT INTO power (module_id, rated_power, has_16pin, pcie_8pin_count, certification, form_factor) VALUES (LAST_INSERT_ID(), 1200, 1, 8, '80PLUS GOLD', 'ATX');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@power, 'NZXT C1200 GOLD ATX3.1 (벌크)', 'NZXT', 227000, 90, NULL);
INSERT INTO power (module_id, rated_power, has_16pin, pcie_8pin_count, certification, form_factor) VALUES (LAST_INSERT_ID(), 1200, 1, 8, '80PLUS GOLD', 'ATX');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@power, 'SilverStone SX750-PT SFX PLATINUM (벌크)', 'SilverStone', 222000, 92, NULL);
INSERT INTO power (module_id, rated_power, has_16pin, pcie_8pin_count, certification, form_factor) VALUES (LAST_INSERT_ID(), 750, 0, 3, '80PLUS PLATINUM', 'SFX');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@power, 'SilverStone SX1000-PT SFX PLATINUM (병행수입)', 'SilverStone', 277000, 92, NULL);
INSERT INTO power (module_id, rated_power, has_16pin, pcie_8pin_count, certification, form_factor) VALUES (LAST_INSERT_ID(), 1000, 0, 3, '80PLUS PLATINUM', 'SFX');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@power, 'SilverStone SX1000-PT SFX PLATINUM (벌크)', 'SilverStone', 269000, 92, NULL);
INSERT INTO power (module_id, rated_power, has_16pin, pcie_8pin_count, certification, form_factor) VALUES (LAST_INSERT_ID(), 1000, 0, 3, '80PLUS PLATINUM', 'SFX');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@power, 'Antec NeoECO 650 GOLD (병행수입)', 'Antec', 123000, 90, NULL);
INSERT INTO power (module_id, rated_power, has_16pin, pcie_8pin_count, certification, form_factor) VALUES (LAST_INSERT_ID(), 650, 0, 2, '80PLUS GOLD', 'ATX');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@power, 'Antec NeoECO 750 GOLD (병행수입)', 'Antec', 130000, 90, NULL);
INSERT INTO power (module_id, rated_power, has_16pin, pcie_8pin_count, certification, form_factor) VALUES (LAST_INSERT_ID(), 750, 0, 4, '80PLUS GOLD', 'ATX');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@power, 'Antec NeoECO 750 GOLD (벌크)', 'Antec', 130000, 90, NULL);
INSERT INTO power (module_id, rated_power, has_16pin, pcie_8pin_count, certification, form_factor) VALUES (LAST_INSERT_ID(), 750, 0, 4, '80PLUS GOLD', 'ATX');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@power, 'Antec NeoECO 850 GOLD 화이트', 'Antec', 166000, 90, NULL);
INSERT INTO power (module_id, rated_power, has_16pin, pcie_8pin_count, certification, form_factor) VALUES (LAST_INSERT_ID(), 850, 0, 4, '80PLUS GOLD', 'ATX');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@power, 'Antec NeoECO 850 GOLD (병행수입)', 'Antec', 146000, 90, NULL);
INSERT INTO power (module_id, rated_power, has_16pin, pcie_8pin_count, certification, form_factor) VALUES (LAST_INSERT_ID(), 850, 0, 4, '80PLUS GOLD', 'ATX');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@power, '시소닉 S12III-550 BRONZE (병행수입)', '시소닉', 87000, 85, NULL);
INSERT INTO power (module_id, rated_power, has_16pin, pcie_8pin_count, certification, form_factor) VALUES (LAST_INSERT_ID(), 550, 0, 2, '80PLUS BRONZE', 'ATX');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@power, '시소닉 S12III-650 BRONZE 화이트', '시소닉', 119000, 85, NULL);
INSERT INTO power (module_id, rated_power, has_16pin, pcie_8pin_count, certification, form_factor) VALUES (LAST_INSERT_ID(), 650, 0, 2, '80PLUS BRONZE', 'ATX');


-- SSD (capacity 단위: GB) — 판매 변형
INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ssd, '삼성전자 870 EVO 500GB (병행수입)', '삼성전자', 70000, 4177, NULL);
INSERT INTO ssds (module_id, form_factor, capacity, read_speed, write_speed) VALUES (LAST_INSERT_ID(), '2.5인치', 500, 560, 530);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ssd, 'Crucial P3 Plus 히트싱크 M.2 NVMe 500GB', '마이크론', 64000, 23933, NULL);
INSERT INTO ssds (module_id, form_factor, capacity, read_speed, write_speed) VALUES (LAST_INSERT_ID(), 'M.2 2280', 500, 4700, 1900);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ssd, 'Crucial P3 Plus M.2 NVMe 500GB (병행수입)', '마이크론', 54000, 23933, NULL);
INSERT INTO ssds (module_id, form_factor, capacity, read_speed, write_speed) VALUES (LAST_INSERT_ID(), 'M.2 2280', 500, 4700, 1900);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ssd, 'Crucial P3 Plus M.2 NVMe 500GB (벌크)', '마이크론', 54000, 23933, NULL);
INSERT INTO ssds (module_id, form_factor, capacity, read_speed, write_speed) VALUES (LAST_INSERT_ID(), 'M.2 2280', 500, 4700, 1900);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ssd, 'SK하이닉스 Platinum P41 M.2 NVMe 1TB (병행수입)', 'SK하이닉스', 126000, 42076, NULL);
INSERT INTO ssds (module_id, form_factor, capacity, read_speed, write_speed) VALUES (LAST_INSERT_ID(), 'M.2 2280', 1000, 7000, 6500);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ssd, '삼성전자 990 PRO M.2 NVMe 1TB (병행수입)', '삼성전자', 147000, 47782, NULL);
INSERT INTO ssds (module_id, form_factor, capacity, read_speed, write_speed) VALUES (LAST_INSERT_ID(), 'M.2 2280', 1000, 7450, 6900);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ssd, '삼성전자 990 PRO M.2 NVMe 2TB (병행수입)', '삼성전자', 269000, 48968, NULL);
INSERT INTO ssds (module_id, form_factor, capacity, read_speed, write_speed) VALUES (LAST_INSERT_ID(), 'M.2 2280', 2000, 7450, 6900);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ssd, 'WD Black SN850X 히트싱크 M.2 NVMe 2TB', 'Western Digital', 262000, 51176, NULL);
INSERT INTO ssds (module_id, form_factor, capacity, read_speed, write_speed) VALUES (LAST_INSERT_ID(), 'M.2 2280', 2000, 7300, 6600);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ssd, 'WD Black SN850X M.2 NVMe 2TB (벌크)', 'Western Digital', 221000, 51176, NULL);
INSERT INTO ssds (module_id, form_factor, capacity, read_speed, write_speed) VALUES (LAST_INSERT_ID(), 'M.2 2280', 2000, 7300, 6600);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ssd, '삼성전자 990 PRO M.2 NVMe 4TB (벌크)', '삼성전자', 520000, 50634, NULL);
INSERT INTO ssds (module_id, form_factor, capacity, read_speed, write_speed) VALUES (LAST_INSERT_ID(), 'M.2 2280', 4000, 7450, 6900);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ssd, '삼성전자 990 EVO Plus 히트싱크 M.2 NVMe 1TB', '삼성전자', 138000, 42764, NULL);
INSERT INTO ssds (module_id, form_factor, capacity, read_speed, write_speed) VALUES (LAST_INSERT_ID(), 'M.2 2280', 1000, 7250, 6300);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ssd, '삼성전자 990 EVO Plus 히트싱크 M.2 NVMe 2TB', '삼성전자', 264000, 45241, NULL);
INSERT INTO ssds (module_id, form_factor, capacity, read_speed, write_speed) VALUES (LAST_INSERT_ID(), 'M.2 2280', 2000, 7250, 6300);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ssd, '삼성전자 990 EVO Plus M.2 NVMe 2TB (병행수입)', '삼성전자', 219000, 45241, NULL);
INSERT INTO ssds (module_id, form_factor, capacity, read_speed, write_speed) VALUES (LAST_INSERT_ID(), 'M.2 2280', 2000, 7250, 6300);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ssd, '삼성전자 990 EVO Plus M.2 NVMe 2TB (벌크)', '삼성전자', 225000, 45241, NULL);
INSERT INTO ssds (module_id, form_factor, capacity, read_speed, write_speed) VALUES (LAST_INSERT_ID(), 'M.2 2280', 2000, 7250, 6300);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ssd, '삼성전자 990 EVO Plus 히트싱크 M.2 NVMe 4TB', '삼성전자', 514000, 46265, NULL);
INSERT INTO ssds (module_id, form_factor, capacity, read_speed, write_speed) VALUES (LAST_INSERT_ID(), 'M.2 2280', 4000, 7250, 6300);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ssd, '삼성전자 990 EVO 히트싱크 M.2 NVMe 1TB', '삼성전자', 127000, 29414, NULL);
INSERT INTO ssds (module_id, form_factor, capacity, read_speed, write_speed) VALUES (LAST_INSERT_ID(), 'M.2 2280', 1000, 5000, 4200);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ssd, '삼성전자 990 EVO M.2 NVMe 2TB (병행수입)', '삼성전자', 211000, 31451, NULL);
INSERT INTO ssds (module_id, form_factor, capacity, read_speed, write_speed) VALUES (LAST_INSERT_ID(), 'M.2 2280', 2000, 5000, 4200);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ssd, '삼성전자 990 EVO M.2 NVMe 2TB (벌크)', '삼성전자', 200000, 31451, NULL);
INSERT INTO ssds (module_id, form_factor, capacity, read_speed, write_speed) VALUES (LAST_INSERT_ID(), 'M.2 2280', 2000, 5000, 4200);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ssd, '삼성전자 980 PRO M.2 NVMe 1TB (벌크)', '삼성전자', 123000, 38295, NULL);
INSERT INTO ssds (module_id, form_factor, capacity, read_speed, write_speed) VALUES (LAST_INSERT_ID(), 'M.2 2280', 1000, 7000, 5000);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ssd, '삼성전자 980 PRO 히트싱크 M.2 NVMe 2TB', '삼성전자', 273000, 41176, NULL);
INSERT INTO ssds (module_id, form_factor, capacity, read_speed, write_speed) VALUES (LAST_INSERT_ID(), 'M.2 2280', 2000, 7000, 5000);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ssd, '삼성전자 980 PRO M.2 NVMe 2TB (벌크)', '삼성전자', 227000, 41176, NULL);
INSERT INTO ssds (module_id, form_factor, capacity, read_speed, write_speed) VALUES (LAST_INSERT_ID(), 'M.2 2280', 2000, 7000, 5000);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ssd, '삼성전자 980 히트싱크 M.2 NVMe 500GB', '삼성전자', 79000, 15213, NULL);
INSERT INTO ssds (module_id, form_factor, capacity, read_speed, write_speed) VALUES (LAST_INSERT_ID(), 'M.2 2280', 500, 2945, 1819);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ssd, '삼성전자 980 M.2 NVMe 500GB (병행수입)', '삼성전자', 64000, 15213, NULL);
INSERT INTO ssds (module_id, form_factor, capacity, read_speed, write_speed) VALUES (LAST_INSERT_ID(), 'M.2 2280', 500, 2945, 1819);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ssd, '삼성전자 980 히트싱크 M.2 NVMe 1TB', '삼성전자', 120000, 18828, NULL);
INSERT INTO ssds (module_id, form_factor, capacity, read_speed, write_speed) VALUES (LAST_INSERT_ID(), 'M.2 2280', 1000, 3100, 2600);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ssd, '삼성전자 980 M.2 NVMe 1TB (병행수입)', '삼성전자', 101000, 18828, NULL);
INSERT INTO ssds (module_id, form_factor, capacity, read_speed, write_speed) VALUES (LAST_INSERT_ID(), 'M.2 2280', 1000, 3100, 2600);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ssd, '삼성전자 870 EVO 250GB (병행수입)', '삼성전자', 43000, 3506, NULL);
INSERT INTO ssds (module_id, form_factor, capacity, read_speed, write_speed) VALUES (LAST_INSERT_ID(), '2.5인치', 250, 560, 371);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ssd, '삼성전자 870 EVO 1TB (병행수입)', '삼성전자', 111000, 4227, NULL);
INSERT INTO ssds (module_id, form_factor, capacity, read_speed, write_speed) VALUES (LAST_INSERT_ID(), '2.5인치', 1000, 560, 530);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ssd, '삼성전자 870 EVO 2TB (병행수입)', '삼성전자', 209000, 4566, NULL);
INSERT INTO ssds (module_id, form_factor, capacity, read_speed, write_speed) VALUES (LAST_INSERT_ID(), '2.5인치', 2000, 560, 530);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ssd, '삼성전자 870 EVO 4TB (병행수입)', '삼성전자', 423000, 4587, NULL);
INSERT INTO ssds (module_id, form_factor, capacity, read_speed, write_speed) VALUES (LAST_INSERT_ID(), '2.5인치', 4000, 560, 530);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ssd, '삼성전자 870 QVO 1TB (병행수입)', '삼성전자', 90000, 4376, NULL);
INSERT INTO ssds (module_id, form_factor, capacity, read_speed, write_speed) VALUES (LAST_INSERT_ID(), '2.5인치', 1000, 560, 530);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ssd, '삼성전자 870 QVO 2TB (병행수입)', '삼성전자', 166000, 4455, NULL);
INSERT INTO ssds (module_id, form_factor, capacity, read_speed, write_speed) VALUES (LAST_INSERT_ID(), '2.5인치', 2000, 560, 530);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ssd, '삼성전자 870 QVO 4TB (병행수입)', '삼성전자', 331000, 4789, NULL);
INSERT INTO ssds (module_id, form_factor, capacity, read_speed, write_speed) VALUES (LAST_INSERT_ID(), '2.5인치', 4000, 560, 530);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ssd, 'SK하이닉스 Platinum P41 M.2 NVMe 500GB (벌크)', 'SK하이닉스', 77000, 35469, NULL);
INSERT INTO ssds (module_id, form_factor, capacity, read_speed, write_speed) VALUES (LAST_INSERT_ID(), 'M.2 2280', 500, 6650, 4550);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ssd, 'SK하이닉스 Platinum P41 히트싱크 M.2 NVMe 2TB', 'SK하이닉스', 279000, 44424, NULL);
INSERT INTO ssds (module_id, form_factor, capacity, read_speed, write_speed) VALUES (LAST_INSERT_ID(), 'M.2 2280', 2000, 7000, 6500);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ssd, 'SK하이닉스 Platinum P41 M.2 NVMe 2TB (병행수입)', 'SK하이닉스', 234000, 44424, NULL);
INSERT INTO ssds (module_id, form_factor, capacity, read_speed, write_speed) VALUES (LAST_INSERT_ID(), 'M.2 2280', 2000, 7000, 6500);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ssd, 'SK하이닉스 Platinum P51 M.2 NVMe 1TB (벌크)', 'SK하이닉스', 182000, 90997, NULL);
INSERT INTO ssds (module_id, form_factor, capacity, read_speed, write_speed) VALUES (LAST_INSERT_ID(), 'M.2 2280', 1000, 14700, 13400);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ssd, 'SK하이닉스 Platinum P51 M.2 NVMe 2TB (벌크)', 'SK하이닉스', 365000, 94087, NULL);
INSERT INTO ssds (module_id, form_factor, capacity, read_speed, write_speed) VALUES (LAST_INSERT_ID(), 'M.2 2280', 2000, 14700, 13400);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ssd, 'SK하이닉스 Gold P31 M.2 NVMe 500GB (벌크)', 'SK하이닉스', 65000, 17833, NULL);
INSERT INTO ssds (module_id, form_factor, capacity, read_speed, write_speed) VALUES (LAST_INSERT_ID(), 'M.2 2280', 500, 3325, 2240);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ssd, 'SK하이닉스 Gold P31 M.2 NVMe 1TB (벌크)', 'SK하이닉스', 98000, 20782, NULL);
INSERT INTO ssds (module_id, form_factor, capacity, read_speed, write_speed) VALUES (LAST_INSERT_ID(), 'M.2 2280', 1000, 3500, 3200);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ssd, 'SK하이닉스 Gold P31 히트싱크 M.2 NVMe 2TB', 'SK하이닉스', 217000, 22153, NULL);
INSERT INTO ssds (module_id, form_factor, capacity, read_speed, write_speed) VALUES (LAST_INSERT_ID(), 'M.2 2280', 2000, 3500, 3200);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ssd, 'SK하이닉스 Gold P31 M.2 NVMe 2TB (벌크)', 'SK하이닉스', 185000, 22153, NULL);
INSERT INTO ssds (module_id, form_factor, capacity, read_speed, write_speed) VALUES (LAST_INSERT_ID(), 'M.2 2280', 2000, 3500, 3200);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ssd, 'SK하이닉스 Gold S31 500GB (병행수입)', 'SK하이닉스', 65000, 3588, NULL);
INSERT INTO ssds (module_id, form_factor, capacity, read_speed, write_speed) VALUES (LAST_INSERT_ID(), '2.5인치', 500, 560, 367);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ssd, 'SK하이닉스 Gold S31 1TB (병행수입)', 'SK하이닉스', 102000, 4294, NULL);
INSERT INTO ssds (module_id, form_factor, capacity, read_speed, write_speed) VALUES (LAST_INSERT_ID(), '2.5인치', 1000, 560, 525);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ssd, 'WD Black SN850X 히트싱크 M.2 NVMe 1TB', 'Western Digital', 143000, 45503, NULL);
INSERT INTO ssds (module_id, form_factor, capacity, read_speed, write_speed) VALUES (LAST_INSERT_ID(), 'M.2 2280', 1000, 7300, 6600);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ssd, 'WD Black SN850X M.2 NVMe 1TB (벌크)', 'Western Digital', 115000, 45503, NULL);
INSERT INTO ssds (module_id, form_factor, capacity, read_speed, write_speed) VALUES (LAST_INSERT_ID(), 'M.2 2280', 1000, 7300, 6600);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ssd, 'WD Black SN850X 히트싱크 M.2 NVMe 4TB', 'Western Digital', 517000, 48643, NULL);
INSERT INTO ssds (module_id, form_factor, capacity, read_speed, write_speed) VALUES (LAST_INSERT_ID(), 'M.2 2280', 4000, 7300, 6600);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ssd, 'WD Black SN850X M.2 NVMe 4TB (병행수입)', 'Western Digital', 440000, 48643, NULL);
INSERT INTO ssds (module_id, form_factor, capacity, read_speed, write_speed) VALUES (LAST_INSERT_ID(), 'M.2 2280', 4000, 7300, 6600);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ssd, 'WD Black SN770 M.2 NVMe 500GB (병행수입)', 'Western Digital', 62000, 25649, NULL);
INSERT INTO ssds (module_id, form_factor, capacity, read_speed, write_speed) VALUES (LAST_INSERT_ID(), 'M.2 2280', 500, 4892, 3430);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ssd, 'WD Black SN770 M.2 NVMe 1TB (병행수입)', 'Western Digital', 96000, 31339, NULL);
INSERT INTO ssds (module_id, form_factor, capacity, read_speed, write_speed) VALUES (LAST_INSERT_ID(), 'M.2 2280', 1000, 5150, 4900);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ssd, 'WD Black SN770 M.2 NVMe 2TB (벌크)', 'Western Digital', 180000, 32971, NULL);
INSERT INTO ssds (module_id, form_factor, capacity, read_speed, write_speed) VALUES (LAST_INSERT_ID(), 'M.2 2280', 2000, 5150, 4900);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ssd, 'WD Blue SN580 히트싱크 M.2 NVMe 500GB', 'Western Digital', 67000, 21047, NULL);
INSERT INTO ssds (module_id, form_factor, capacity, read_speed, write_speed) VALUES (LAST_INSERT_ID(), 'M.2 2280', 500, 3942, 2905);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ssd, 'WD Blue SN580 M.2 NVMe 500GB (병행수입)', 'Western Digital', 58000, 21047, NULL);
INSERT INTO ssds (module_id, form_factor, capacity, read_speed, write_speed) VALUES (LAST_INSERT_ID(), 'M.2 2280', 500, 3942, 2905);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ssd, 'WD Blue SN580 M.2 NVMe 500GB (벌크)', 'Western Digital', 57000, 21047, NULL);
INSERT INTO ssds (module_id, form_factor, capacity, read_speed, write_speed) VALUES (LAST_INSERT_ID(), 'M.2 2280', 500, 3942, 2905);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ssd, 'WD Blue SN580 M.2 NVMe 1TB (병행수입)', 'Western Digital', 84000, 26647, NULL);
INSERT INTO ssds (module_id, form_factor, capacity, read_speed, write_speed) VALUES (LAST_INSERT_ID(), 'M.2 2280', 1000, 4150, 4150);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ssd, 'WD Blue SN580 히트싱크 M.2 NVMe 2TB', 'Western Digital', 192000, 26956, NULL);
INSERT INTO ssds (module_id, form_factor, capacity, read_speed, write_speed) VALUES (LAST_INSERT_ID(), 'M.2 2280', 2000, 4150, 4150);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ssd, 'WD Blue SN580 M.2 NVMe 2TB (벌크)', 'Western Digital', 156000, 26956, NULL);
INSERT INTO ssds (module_id, form_factor, capacity, read_speed, write_speed) VALUES (LAST_INSERT_ID(), 'M.2 2280', 2000, 4150, 4150);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ssd, 'WD Blue SA510 500GB (병행수입)', 'Western Digital', 59000, 3702, NULL);
INSERT INTO ssds (module_id, form_factor, capacity, read_speed, write_speed) VALUES (LAST_INSERT_ID(), '2.5인치', 500, 560, 357);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ssd, 'WD Blue SA510 1TB (병행수입)', 'Western Digital', 93000, 4203, NULL);
INSERT INTO ssds (module_id, form_factor, capacity, read_speed, write_speed) VALUES (LAST_INSERT_ID(), '2.5인치', 1000, 560, 510);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ssd, 'WD Blue SA510 2TB (병행수입)', 'Western Digital', 168000, 4569, NULL);
INSERT INTO ssds (module_id, form_factor, capacity, read_speed, write_speed) VALUES (LAST_INSERT_ID(), '2.5인치', 2000, 560, 510);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ssd, 'Crucial P3 Plus 히트싱크 M.2 NVMe 1TB', '마이크론', 101000, 28840, NULL);
INSERT INTO ssds (module_id, form_factor, capacity, read_speed, write_speed) VALUES (LAST_INSERT_ID(), 'M.2 2280', 1000, 5000, 4200);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ssd, 'Crucial P3 Plus M.2 NVMe 1TB (병행수입)', '마이크론', 88000, 28840, NULL);
INSERT INTO ssds (module_id, form_factor, capacity, read_speed, write_speed) VALUES (LAST_INSERT_ID(), 'M.2 2280', 1000, 5000, 4200);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ssd, 'Crucial P3 Plus M.2 NVMe 2TB (병행수입)', '마이크론', 160000, 29870, NULL);
INSERT INTO ssds (module_id, form_factor, capacity, read_speed, write_speed) VALUES (LAST_INSERT_ID(), 'M.2 2280', 2000, 5000, 4200);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ssd, 'Crucial P3 Plus M.2 NVMe 2TB (벌크)', '마이크론', 159000, 29870, NULL);
INSERT INTO ssds (module_id, form_factor, capacity, read_speed, write_speed) VALUES (LAST_INSERT_ID(), 'M.2 2280', 2000, 5000, 4200);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ssd, 'Crucial P3 Plus 히트싱크 M.2 NVMe 4TB', '마이크론', 358000, 31015, NULL);
INSERT INTO ssds (module_id, form_factor, capacity, read_speed, write_speed) VALUES (LAST_INSERT_ID(), 'M.2 2280', 4000, 5000, 4200);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ssd, 'Crucial P3 Plus M.2 NVMe 4TB (병행수입)', '마이크론', 301000, 31015, NULL);
INSERT INTO ssds (module_id, form_factor, capacity, read_speed, write_speed) VALUES (LAST_INSERT_ID(), 'M.2 2280', 4000, 5000, 4200);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ssd, 'Crucial P3 M.2 NVMe 500GB (병행수입)', '마이크론', 55000, 17335, NULL);
INSERT INTO ssds (module_id, form_factor, capacity, read_speed, write_speed) VALUES (LAST_INSERT_ID(), 'M.2 2280', 500, 3325, 2100);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ssd, 'Crucial P3 M.2 NVMe 500GB (벌크)', '마이크론', 54000, 17335, NULL);
INSERT INTO ssds (module_id, form_factor, capacity, read_speed, write_speed) VALUES (LAST_INSERT_ID(), 'M.2 2280', 500, 3325, 2100);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ssd, 'Crucial P3 히트싱크 M.2 NVMe 1TB', '마이크론', 97000, 20669, NULL);
INSERT INTO ssds (module_id, form_factor, capacity, read_speed, write_speed) VALUES (LAST_INSERT_ID(), 'M.2 2280', 1000, 3500, 3000);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ssd, 'Crucial P3 M.2 NVMe 1TB (병행수입)', '마이크론', 81000, 20669, NULL);
INSERT INTO ssds (module_id, form_factor, capacity, read_speed, write_speed) VALUES (LAST_INSERT_ID(), 'M.2 2280', 1000, 3500, 3000);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ssd, 'Crucial P3 히트싱크 M.2 NVMe 2TB', '마이크론', 180000, 21822, NULL);
INSERT INTO ssds (module_id, form_factor, capacity, read_speed, write_speed) VALUES (LAST_INSERT_ID(), 'M.2 2280', 2000, 3500, 3000);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ssd, 'Crucial P3 M.2 NVMe 2TB (병행수입)', '마이크론', 148000, 21822, NULL);
INSERT INTO ssds (module_id, form_factor, capacity, read_speed, write_speed) VALUES (LAST_INSERT_ID(), 'M.2 2280', 2000, 3500, 3000);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ssd, 'Crucial T500 히트싱크 M.2 NVMe 500GB', '마이크론', 83000, 37019, NULL);
INSERT INTO ssds (module_id, form_factor, capacity, read_speed, write_speed) VALUES (LAST_INSERT_ID(), 'M.2 2280', 500, 7030, 4900);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ssd, 'Crucial T500 히트싱크 M.2 NVMe 1TB', '마이크론', 129000, 46270, NULL);
INSERT INTO ssds (module_id, form_factor, capacity, read_speed, write_speed) VALUES (LAST_INSERT_ID(), 'M.2 2280', 1000, 7400, 7000);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ssd, 'Crucial T500 M.2 NVMe 1TB (벌크)', '마이크론', 110000, 46270, NULL);
INSERT INTO ssds (module_id, form_factor, capacity, read_speed, write_speed) VALUES (LAST_INSERT_ID(), 'M.2 2280', 1000, 7400, 7000);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ssd, 'Crucial T500 M.2 NVMe 2TB (병행수입)', '마이크론', 204000, 46487, NULL);
INSERT INTO ssds (module_id, form_factor, capacity, read_speed, write_speed) VALUES (LAST_INSERT_ID(), 'M.2 2280', 2000, 7400, 7000);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ssd, 'Crucial T500 M.2 NVMe 2TB (벌크)', '마이크론', 203000, 46487, NULL);
INSERT INTO ssds (module_id, form_factor, capacity, read_speed, write_speed) VALUES (LAST_INSERT_ID(), 'M.2 2280', 2000, 7400, 7000);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ssd, 'Crucial T700 히트싱크 M.2 NVMe 1TB', '마이크론', 208000, 76148, NULL);
INSERT INTO ssds (module_id, form_factor, capacity, read_speed, write_speed) VALUES (LAST_INSERT_ID(), 'M.2 2280', 1000, 12400, 11800);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ssd, 'Crucial T700 M.2 NVMe 2TB (병행수입)', '마이크론', 347000, 80910, NULL);
INSERT INTO ssds (module_id, form_factor, capacity, read_speed, write_speed) VALUES (LAST_INSERT_ID(), 'M.2 2280', 2000, 12400, 11800);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ssd, 'Crucial T700 M.2 NVMe 2TB (벌크)', '마이크론', 341000, 80910, NULL);
INSERT INTO ssds (module_id, form_factor, capacity, read_speed, write_speed) VALUES (LAST_INSERT_ID(), 'M.2 2280', 2000, 12400, 11800);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ssd, 'Crucial T700 히트싱크 M.2 NVMe 4TB', '마이크론', 805000, 83177, NULL);
INSERT INTO ssds (module_id, form_factor, capacity, read_speed, write_speed) VALUES (LAST_INSERT_ID(), 'M.2 2280', 4000, 12400, 11800);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ssd, 'Crucial T700 M.2 NVMe 4TB (병행수입)', '마이크론', 689000, 83177, NULL);
INSERT INTO ssds (module_id, form_factor, capacity, read_speed, write_speed) VALUES (LAST_INSERT_ID(), 'M.2 2280', 4000, 12400, 11800);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ssd, 'Crucial MX500 250GB (병행수입)', '마이크론', 39000, 3543, NULL);
INSERT INTO ssds (module_id, form_factor, capacity, read_speed, write_speed) VALUES (LAST_INSERT_ID(), '2.5인치', 250, 560, 357);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ssd, 'Crucial MX500 500GB (병행수입)', '마이크론', 61000, 3614, NULL);
INSERT INTO ssds (module_id, form_factor, capacity, read_speed, write_speed) VALUES (LAST_INSERT_ID(), '2.5인치', 500, 560, 357);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ssd, 'Crucial MX500 1TB (병행수입)', '마이크론', 98000, 4204, NULL);
INSERT INTO ssds (module_id, form_factor, capacity, read_speed, write_speed) VALUES (LAST_INSERT_ID(), '2.5인치', 1000, 560, 510);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ssd, 'Crucial MX500 2TB (병행수입)', '마이크론', 179000, 4400, NULL);
INSERT INTO ssds (module_id, form_factor, capacity, read_speed, write_speed) VALUES (LAST_INSERT_ID(), '2.5인치', 2000, 560, 510);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ssd, 'Crucial MX500 4TB (병행수입)', '마이크론', 343000, 4729, NULL);
INSERT INTO ssds (module_id, form_factor, capacity, read_speed, write_speed) VALUES (LAST_INSERT_ID(), '2.5인치', 4000, 560, 510);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ssd, 'Crucial BX500 240GB (병행수입)', '마이크론', 35000, 3436, NULL);
INSERT INTO ssds (module_id, form_factor, capacity, read_speed, write_speed) VALUES (LAST_INSERT_ID(), '2.5인치', 240, 540, 350);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ssd, 'Crucial BX500 480GB (병행수입)', '마이크론', 53000, 3590, NULL);
INSERT INTO ssds (module_id, form_factor, capacity, read_speed, write_speed) VALUES (LAST_INSERT_ID(), '2.5인치', 480, 540, 350);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ssd, 'Crucial BX500 1TB (병행수입)', '마이크론', 80000, 4243, NULL);
INSERT INTO ssds (module_id, form_factor, capacity, read_speed, write_speed) VALUES (LAST_INSERT_ID(), '2.5인치', 1000, 540, 500);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ssd, 'Crucial BX500 2TB (병행수입)', '마이크론', 150000, 4339, NULL);
INSERT INTO ssds (module_id, form_factor, capacity, read_speed, write_speed) VALUES (LAST_INSERT_ID(), '2.5인치', 2000, 540, 500);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ssd, 'Kingston NV2 히트싱크 M.2 NVMe 500GB', 'Kingston', 63000, 16908, NULL);
INSERT INTO ssds (module_id, form_factor, capacity, read_speed, write_speed) VALUES (LAST_INSERT_ID(), 'M.2 2280', 500, 3325, 1959);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ssd, 'Kingston NV2 M.2 NVMe 1TB (벌크)', 'Kingston', 77000, 19815, NULL);
INSERT INTO ssds (module_id, form_factor, capacity, read_speed, write_speed) VALUES (LAST_INSERT_ID(), 'M.2 2280', 1000, 3500, 2800);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ssd, 'Kingston NV2 M.2 NVMe 2TB (병행수입)', 'Kingston', 141000, 21075, NULL);
INSERT INTO ssds (module_id, form_factor, capacity, read_speed, write_speed) VALUES (LAST_INSERT_ID(), 'M.2 2280', 2000, 3500, 2800);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ssd, 'Kingston NV2 M.2 NVMe 2TB (벌크)', 'Kingston', 141000, 21075, NULL);
INSERT INTO ssds (module_id, form_factor, capacity, read_speed, write_speed) VALUES (LAST_INSERT_ID(), 'M.2 2280', 2000, 3500, 2800);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ssd, 'Kingston NV3 M.2 NVMe 500GB (벌크)', 'Kingston', 56000, 28289, NULL);
INSERT INTO ssds (module_id, form_factor, capacity, read_speed, write_speed) VALUES (LAST_INSERT_ID(), 'M.2 2280', 500, 5700, 3500);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ssd, 'Kingston NV3 M.2 NVMe 1TB (병행수입)', 'Kingston', 85000, 34322, NULL);
INSERT INTO ssds (module_id, form_factor, capacity, read_speed, write_speed) VALUES (LAST_INSERT_ID(), 'M.2 2280', 1000, 6000, 5000);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ssd, 'Kingston NV3 M.2 NVMe 1TB (벌크)', 'Kingston', 87000, 34322, NULL);
INSERT INTO ssds (module_id, form_factor, capacity, read_speed, write_speed) VALUES (LAST_INSERT_ID(), 'M.2 2280', 1000, 6000, 5000);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ssd, 'Kingston NV3 히트싱크 M.2 NVMe 2TB', 'Kingston', 190000, 37769, NULL);
INSERT INTO ssds (module_id, form_factor, capacity, read_speed, write_speed) VALUES (LAST_INSERT_ID(), 'M.2 2280', 2000, 6000, 5000);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ssd, 'Kingston NV3 히트싱크 M.2 NVMe 4TB', 'Kingston', 368000, 38162, NULL);
INSERT INTO ssds (module_id, form_factor, capacity, read_speed, write_speed) VALUES (LAST_INSERT_ID(), 'M.2 2280', 4000, 6000, 5000);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ssd, 'Kingston KC3000 M.2 NVMe 512GB (병행수입)', 'Kingston', 74000, 33865, NULL);
INSERT INTO ssds (module_id, form_factor, capacity, read_speed, write_speed) VALUES (LAST_INSERT_ID(), 'M.2 2280', 512, 6650, 4200);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ssd, 'Kingston KC3000 M.2 NVMe 512GB (벌크)', 'Kingston', 72000, 33865, NULL);
INSERT INTO ssds (module_id, form_factor, capacity, read_speed, write_speed) VALUES (LAST_INSERT_ID(), 'M.2 2280', 512, 6650, 4200);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ssd, 'Kingston KC3000 히트싱크 M.2 NVMe 1TB', 'Kingston', 132000, 41639, NULL);
INSERT INTO ssds (module_id, form_factor, capacity, read_speed, write_speed) VALUES (LAST_INSERT_ID(), 'M.2 2280', 1024, 7000, 6000);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ssd, 'Kingston KC3000 M.2 NVMe 1TB (병행수입)', 'Kingston', 112000, 41639, NULL);
INSERT INTO ssds (module_id, form_factor, capacity, read_speed, write_speed) VALUES (LAST_INSERT_ID(), 'M.2 2280', 1024, 7000, 6000);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ssd, 'Kingston KC3000 M.2 NVMe 1TB (벌크)', 'Kingston', 110000, 41639, NULL);
INSERT INTO ssds (module_id, form_factor, capacity, read_speed, write_speed) VALUES (LAST_INSERT_ID(), 'M.2 2280', 1024, 7000, 6000);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ssd, 'Kingston KC3000 M.2 NVMe 2TB (병행수입)', 'Kingston', 214000, 42635, NULL);
INSERT INTO ssds (module_id, form_factor, capacity, read_speed, write_speed) VALUES (LAST_INSERT_ID(), 'M.2 2280', 2048, 7000, 6000);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ssd, 'Kingston FURY Renegade 히트싱크 M.2 NVMe 1TB', 'Kingston', 144000, 44394, NULL);
INSERT INTO ssds (module_id, form_factor, capacity, read_speed, write_speed) VALUES (LAST_INSERT_ID(), 'M.2 2280', 1000, 7300, 7000);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ssd, 'Kingston FURY Renegade 히트싱크 M.2 NVMe 2TB', 'Kingston', 278000, 46859, NULL);
INSERT INTO ssds (module_id, form_factor, capacity, read_speed, write_speed) VALUES (LAST_INSERT_ID(), 'M.2 2280', 2000, 7300, 7000);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ssd, 'Kingston FURY Renegade M.2 NVMe 2TB (병행수입)', 'Kingston', 225000, 46859, NULL);
INSERT INTO ssds (module_id, form_factor, capacity, read_speed, write_speed) VALUES (LAST_INSERT_ID(), 'M.2 2280', 2000, 7300, 7000);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ssd, 'Kingston FURY Renegade M.2 NVMe 2TB (벌크)', 'Kingston', 230000, 46859, NULL);
INSERT INTO ssds (module_id, form_factor, capacity, read_speed, write_speed) VALUES (LAST_INSERT_ID(), 'M.2 2280', 2000, 7300, 7000);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ssd, 'Kingston FURY Renegade M.2 NVMe 4TB (병행수입)', 'Kingston', 450000, 48530, NULL);
INSERT INTO ssds (module_id, form_factor, capacity, read_speed, write_speed) VALUES (LAST_INSERT_ID(), 'M.2 2280', 4000, 7300, 7000);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ssd, 'Kingston FURY Renegade M.2 NVMe 4TB (벌크)', 'Kingston', 445000, 48530, NULL);
INSERT INTO ssds (module_id, form_factor, capacity, read_speed, write_speed) VALUES (LAST_INSERT_ID(), 'M.2 2280', 4000, 7300, 7000);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ssd, 'Kingston A400 240GB (병행수입)', 'Kingston', 31000, 2987, NULL);
INSERT INTO ssds (module_id, form_factor, capacity, read_speed, write_speed) VALUES (LAST_INSERT_ID(), '2.5인치', 240, 500, 315);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ssd, 'Kingston A400 480GB (병행수입)', 'Kingston', 49000, 3271, NULL);
INSERT INTO ssds (module_id, form_factor, capacity, read_speed, write_speed) VALUES (LAST_INSERT_ID(), '2.5인치', 480, 500, 315);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ssd, 'Kingston A400 1TB (병행수입)', 'Kingston', 74000, 3776, NULL);
INSERT INTO ssds (module_id, form_factor, capacity, read_speed, write_speed) VALUES (LAST_INSERT_ID(), '2.5인치', 960, 500, 450);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ssd, 'SOLIDIGM P44 Pro M.2 NVMe 512GB (병행수입)', 'SOLIDIGM', 71000, 34679, NULL);
INSERT INTO ssds (module_id, form_factor, capacity, read_speed, write_speed) VALUES (LAST_INSERT_ID(), 'M.2 2280', 512, 6650, 4550);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ssd, 'SOLIDIGM P44 Pro M.2 NVMe 512GB (벌크)', 'SOLIDIGM', 74000, 34679, NULL);
INSERT INTO ssds (module_id, form_factor, capacity, read_speed, write_speed) VALUES (LAST_INSERT_ID(), 'M.2 2280', 512, 6650, 4550);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ssd, 'SOLIDIGM P44 Pro M.2 NVMe 1TB (병행수입)', 'SOLIDIGM', 111000, 42667, NULL);
INSERT INTO ssds (module_id, form_factor, capacity, read_speed, write_speed) VALUES (LAST_INSERT_ID(), 'M.2 2280', 1024, 7000, 6500);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ssd, 'SOLIDIGM P44 Pro 히트싱크 M.2 NVMe 2TB', 'SOLIDIGM', 249000, 45509, NULL);
INSERT INTO ssds (module_id, form_factor, capacity, read_speed, write_speed) VALUES (LAST_INSERT_ID(), 'M.2 2280', 2048, 7000, 6500);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ssd, 'SOLIDIGM P41 Plus M.2 NVMe 512GB (병행수입)', 'SOLIDIGM', 56000, 19830, NULL);
INSERT INTO ssds (module_id, form_factor, capacity, read_speed, write_speed) VALUES (LAST_INSERT_ID(), 'M.2 2280', 512, 3918, 2327);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ssd, 'SOLIDIGM P41 Plus M.2 NVMe 512GB (벌크)', 'SOLIDIGM', 55000, 19830, NULL);
INSERT INTO ssds (module_id, form_factor, capacity, read_speed, write_speed) VALUES (LAST_INSERT_ID(), 'M.2 2280', 512, 3918, 2327);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ssd, 'SOLIDIGM P41 Plus 히트싱크 M.2 NVMe 1TB', 'SOLIDIGM', 101000, 24722, NULL);
INSERT INTO ssds (module_id, form_factor, capacity, read_speed, write_speed) VALUES (LAST_INSERT_ID(), 'M.2 2280', 1024, 4125, 3325);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ssd, 'SOLIDIGM P41 Plus M.2 NVMe 2TB (병행수입)', 'SOLIDIGM', 155000, 25029, NULL);
INSERT INTO ssds (module_id, form_factor, capacity, read_speed, write_speed) VALUES (LAST_INSERT_ID(), 'M.2 2280', 2048, 4125, 3325);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ssd, 'ADATA LEGEND 960 MAX 히트싱크 M.2 NVMe 1TB', 'ADATA', 128000, 45457, NULL);
INSERT INTO ssds (module_id, form_factor, capacity, read_speed, write_speed) VALUES (LAST_INSERT_ID(), 'M.2 2280', 1000, 7400, 6800);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ssd, 'ADATA LEGEND 960 MAX M.2 NVMe 1TB (병행수입)', 'ADATA', 109000, 45457, NULL);
INSERT INTO ssds (module_id, form_factor, capacity, read_speed, write_speed) VALUES (LAST_INSERT_ID(), 'M.2 2280', 1000, 7400, 6800);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ssd, 'ADATA LEGEND 960 MAX M.2 NVMe 1TB (벌크)', 'ADATA', 109000, 45457, NULL);
INSERT INTO ssds (module_id, form_factor, capacity, read_speed, write_speed) VALUES (LAST_INSERT_ID(), 'M.2 2280', 1000, 7400, 6800);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ssd, 'ADATA LEGEND 960 MAX 히트싱크 M.2 NVMe 2TB', 'ADATA', 244000, 47665, NULL);
INSERT INTO ssds (module_id, form_factor, capacity, read_speed, write_speed) VALUES (LAST_INSERT_ID(), 'M.2 2280', 2000, 7400, 6800);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ssd, 'ADATA LEGEND 960 MAX 히트싱크 M.2 NVMe 4TB', 'ADATA', 470000, 49199, NULL);
INSERT INTO ssds (module_id, form_factor, capacity, read_speed, write_speed) VALUES (LAST_INSERT_ID(), 'M.2 2280', 4000, 7400, 6800);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ssd, 'ADATA LEGEND 960 MAX M.2 NVMe 4TB (병행수입)', 'ADATA', 403000, 49199, NULL);
INSERT INTO ssds (module_id, form_factor, capacity, read_speed, write_speed) VALUES (LAST_INSERT_ID(), 'M.2 2280', 4000, 7400, 6800);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ssd, 'ADATA LEGEND 960 MAX M.2 NVMe 4TB (벌크)', 'ADATA', 385000, 49199, NULL);
INSERT INTO ssds (module_id, form_factor, capacity, read_speed, write_speed) VALUES (LAST_INSERT_ID(), 'M.2 2280', 4000, 7400, 6800);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ssd, 'ADATA LEGEND 710 M.2 NVMe 512GB (병행수입)', 'ADATA', 50000, 11044, NULL);
INSERT INTO ssds (module_id, form_factor, capacity, read_speed, write_speed) VALUES (LAST_INSERT_ID(), 'M.2 2280', 512, 2280, 1260);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ssd, 'ADATA LEGEND 710 M.2 NVMe 512GB (벌크)', 'ADATA', 48000, 11044, NULL);
INSERT INTO ssds (module_id, form_factor, capacity, read_speed, write_speed) VALUES (LAST_INSERT_ID(), 'M.2 2280', 512, 2280, 1260);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ssd, 'ADATA LEGEND 710 M.2 NVMe 1TB (병행수입)', 'ADATA', 74000, 13703, NULL);
INSERT INTO ssds (module_id, form_factor, capacity, read_speed, write_speed) VALUES (LAST_INSERT_ID(), 'M.2 2280', 1000, 2400, 1800);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ssd, 'ADATA LEGEND 710 M.2 NVMe 1TB (벌크)', 'ADATA', 74000, 13703, NULL);
INSERT INTO ssds (module_id, form_factor, capacity, read_speed, write_speed) VALUES (LAST_INSERT_ID(), 'M.2 2280', 1000, 2400, 1800);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ssd, 'ADATA LEGEND 710 히트싱크 M.2 NVMe 2TB', 'ADATA', 159000, 14187, NULL);
INSERT INTO ssds (module_id, form_factor, capacity, read_speed, write_speed) VALUES (LAST_INSERT_ID(), 'M.2 2280', 2000, 2400, 1800);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ssd, 'ADATA SU650 256GB (병행수입)', 'ADATA', 32000, 3090, NULL);
INSERT INTO ssds (module_id, form_factor, capacity, read_speed, write_speed) VALUES (LAST_INSERT_ID(), '2.5인치', 256, 520, 315);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ssd, 'ADATA SU650 512GB (병행수입)', 'ADATA', 49000, 3238, NULL);
INSERT INTO ssds (module_id, form_factor, capacity, read_speed, write_speed) VALUES (LAST_INSERT_ID(), '2.5인치', 512, 520, 315);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ssd, 'ADATA SU650 1TB (병행수입)', 'ADATA', 71000, 3918, NULL);
INSERT INTO ssds (module_id, form_factor, capacity, read_speed, write_speed) VALUES (LAST_INSERT_ID(), '2.5인치', 1000, 520, 450);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ssd, 'TeamGroup MP44 히트싱크 M.2 NVMe 1TB', 'TeamGroup', 118000, 44460, NULL);
INSERT INTO ssds (module_id, form_factor, capacity, read_speed, write_speed) VALUES (LAST_INSERT_ID(), 'M.2 2280', 1000, 7400, 6500);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ssd, 'TeamGroup MP44 M.2 NVMe 1TB (병행수입)', 'TeamGroup', 103000, 44460, NULL);
INSERT INTO ssds (module_id, form_factor, capacity, read_speed, write_speed) VALUES (LAST_INSERT_ID(), 'M.2 2280', 1000, 7400, 6500);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ssd, 'TeamGroup MP44 M.2 NVMe 1TB (벌크)', 'TeamGroup', 97000, 44460, NULL);
INSERT INTO ssds (module_id, form_factor, capacity, read_speed, write_speed) VALUES (LAST_INSERT_ID(), 'M.2 2280', 1000, 7400, 6500);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ssd, 'TeamGroup MP44 M.2 NVMe 2TB (병행수입)', 'TeamGroup', 184000, 46005, NULL);
INSERT INTO ssds (module_id, form_factor, capacity, read_speed, write_speed) VALUES (LAST_INSERT_ID(), 'M.2 2280', 2000, 7400, 6500);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ssd, 'TeamGroup MP44 M.2 NVMe 4TB (벌크)', 'TeamGroup', 361000, 47524, NULL);
INSERT INTO ssds (module_id, form_factor, capacity, read_speed, write_speed) VALUES (LAST_INSERT_ID(), 'M.2 2280', 4000, 7400, 6500);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ssd, 'TeamGroup MP33 M.2 NVMe 512GB (벌크)', 'TeamGroup', 49000, 8944, NULL);
INSERT INTO ssds (module_id, form_factor, capacity, read_speed, write_speed) VALUES (LAST_INSERT_ID(), 'M.2 2280', 512, 1710, 1050);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ssd, 'TeamGroup MP33 히트싱크 M.2 NVMe 1TB', 'TeamGroup', 87000, 10685, NULL);
INSERT INTO ssds (module_id, form_factor, capacity, read_speed, write_speed) VALUES (LAST_INSERT_ID(), 'M.2 2280', 1000, 1800, 1500);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ssd, 'TeamGroup MP33 히트싱크 M.2 NVMe 2TB', 'TeamGroup', 158000, 10697, NULL);
INSERT INTO ssds (module_id, form_factor, capacity, read_speed, write_speed) VALUES (LAST_INSERT_ID(), 'M.2 2280', 2000, 1800, 1500);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ssd, 'TeamGroup CX2 512GB (병행수입)', 'TeamGroup', 50000, 3422, NULL);
INSERT INTO ssds (module_id, form_factor, capacity, read_speed, write_speed) VALUES (LAST_INSERT_ID(), '2.5인치', 512, 540, 343);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ssd, 'TeamGroup CX2 1TB (병행수입)', 'TeamGroup', 71000, 4062, NULL);
INSERT INTO ssds (module_id, form_factor, capacity, read_speed, write_speed) VALUES (LAST_INSERT_ID(), '2.5인치', 1000, 540, 490);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ssd, 'Lexar NM790 히트싱크 M.2 NVMe 1TB', 'Lexar', 117000, 43288, NULL);
INSERT INTO ssds (module_id, form_factor, capacity, read_speed, write_speed) VALUES (LAST_INSERT_ID(), 'M.2 2280', 1000, 7400, 6500);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ssd, 'Lexar NM790 M.2 NVMe 1TB (병행수입)', 'Lexar', 101000, 43288, NULL);
INSERT INTO ssds (module_id, form_factor, capacity, read_speed, write_speed) VALUES (LAST_INSERT_ID(), 'M.2 2280', 1000, 7400, 6500);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ssd, 'Lexar NM790 M.2 NVMe 1TB (벌크)', 'Lexar', 100000, 43288, NULL);
INSERT INTO ssds (module_id, form_factor, capacity, read_speed, write_speed) VALUES (LAST_INSERT_ID(), 'M.2 2280', 1000, 7400, 6500);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ssd, 'Lexar NM790 히트싱크 M.2 NVMe 2TB', 'Lexar', 223000, 47535, NULL);
INSERT INTO ssds (module_id, form_factor, capacity, read_speed, write_speed) VALUES (LAST_INSERT_ID(), 'M.2 2280', 2000, 7400, 6500);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ssd, 'Lexar NM790 M.2 NVMe 2TB (벌크)', 'Lexar', 186000, 47535, NULL);
INSERT INTO ssds (module_id, form_factor, capacity, read_speed, write_speed) VALUES (LAST_INSERT_ID(), 'M.2 2280', 2000, 7400, 6500);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ssd, 'Lexar NM790 M.2 NVMe 4TB (병행수입)', 'Lexar', 354000, 48900, NULL);
INSERT INTO ssds (module_id, form_factor, capacity, read_speed, write_speed) VALUES (LAST_INSERT_ID(), 'M.2 2280', 4000, 7400, 6500);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ssd, 'Lexar NM790 M.2 NVMe 4TB (벌크)', 'Lexar', 359000, 48900, NULL);
INSERT INTO ssds (module_id, form_factor, capacity, read_speed, write_speed) VALUES (LAST_INSERT_ID(), 'M.2 2280', 4000, 7400, 6500);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ssd, 'Lexar NM620 M.2 NVMe 512GB (병행수입)', 'Lexar', 52000, 16410, NULL);
INSERT INTO ssds (module_id, form_factor, capacity, read_speed, write_speed) VALUES (LAST_INSERT_ID(), 'M.2 2280', 512, 3135, 2100);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ssd, 'Lexar NM620 히트싱크 M.2 NVMe 1TB', 'Lexar', 92000, 20173, NULL);
INSERT INTO ssds (module_id, form_factor, capacity, read_speed, write_speed) VALUES (LAST_INSERT_ID(), 'M.2 2280', 1000, 3300, 3000);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ssd, 'Lexar NM620 M.2 NVMe 1TB (병행수입)', 'Lexar', 79000, 20173, NULL);
INSERT INTO ssds (module_id, form_factor, capacity, read_speed, write_speed) VALUES (LAST_INSERT_ID(), 'M.2 2280', 1000, 3300, 3000);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ssd, 'Lexar NM620 M.2 NVMe 1TB (벌크)', 'Lexar', 77000, 20173, NULL);
INSERT INTO ssds (module_id, form_factor, capacity, read_speed, write_speed) VALUES (LAST_INSERT_ID(), 'M.2 2280', 1000, 3300, 3000);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ssd, 'Lexar NM620 히트싱크 M.2 NVMe 2TB', 'Lexar', 167000, 21116, NULL);
INSERT INTO ssds (module_id, form_factor, capacity, read_speed, write_speed) VALUES (LAST_INSERT_ID(), 'M.2 2280', 2000, 3300, 3000);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ssd, 'Lexar NM620 M.2 NVMe 2TB (병행수입)', 'Lexar', 140000, 21116, NULL);
INSERT INTO ssds (module_id, form_factor, capacity, read_speed, write_speed) VALUES (LAST_INSERT_ID(), 'M.2 2280', 2000, 3300, 3000);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ssd, 'Lexar NS100 512GB (병행수입)', 'Lexar', 50000, 3508, NULL);
INSERT INTO ssds (module_id, form_factor, capacity, read_speed, write_speed) VALUES (LAST_INSERT_ID(), '2.5인치', 512, 550, 315);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ssd, 'Lexar NS100 1TB (병행수입)', 'Lexar', 74000, 3904, NULL);
INSERT INTO ssds (module_id, form_factor, capacity, read_speed, write_speed) VALUES (LAST_INSERT_ID(), '2.5인치', 1000, 550, 450);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ssd, '삼성전자 990 PRO 히트싱크 M.2 NVMe 1TB (병행수입)', '삼성전자', 152000, 45406, NULL);
INSERT INTO ssds (module_id, form_factor, capacity, read_speed, write_speed) VALUES (LAST_INSERT_ID(), 'M.2 2280', 1000, 7450, 6900);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ssd, '삼성전자 990 PRO 히트싱크 M.2 NVMe 2TB (병행수입)', '삼성전자', 288000, 47787, NULL);
INSERT INTO ssds (module_id, form_factor, capacity, read_speed, write_speed) VALUES (LAST_INSERT_ID(), 'M.2 2280', 2000, 7450, 6900);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ssd, '삼성전자 990 PRO 히트싱크 M.2 NVMe 2TB (벌크)', '삼성전자', 279000, 47787, NULL);
INSERT INTO ssds (module_id, form_factor, capacity, read_speed, write_speed) VALUES (LAST_INSERT_ID(), 'M.2 2280', 2000, 7450, 6900);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ssd, '삼성전자 990 PRO 히트싱크 M.2 NVMe 4TB (병행수입)', '삼성전자', 572000, 49912, NULL);
INSERT INTO ssds (module_id, form_factor, capacity, read_speed, write_speed) VALUES (LAST_INSERT_ID(), 'M.2 2280', 4000, 7450, 6900);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ssd, '삼성전자 990 PRO 히트싱크 M.2 NVMe 4TB (벌크)', '삼성전자', 572000, 49912, NULL);
INSERT INTO ssds (module_id, form_factor, capacity, read_speed, write_speed) VALUES (LAST_INSERT_ID(), 'M.2 2280', 4000, 7450, 6900);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ssd, '삼성전자 9100 PRO M.2 NVMe 1TB (병행수입)', '삼성전자', 198000, 87095, NULL);
INSERT INTO ssds (module_id, form_factor, capacity, read_speed, write_speed) VALUES (LAST_INSERT_ID(), 'M.2 2280', 1000, 14700, 13300);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ssd, '삼성전자 9100 PRO 히트싱크 M.2 NVMe 2TB', '삼성전자', 441000, 95424, NULL);
INSERT INTO ssds (module_id, form_factor, capacity, read_speed, write_speed) VALUES (LAST_INSERT_ID(), 'M.2 2280', 2000, 14700, 13300);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ssd, '삼성전자 9100 PRO M.2 NVMe 2TB (벌크)', '삼성전자', 382000, 95424, NULL);
INSERT INTO ssds (module_id, form_factor, capacity, read_speed, write_speed) VALUES (LAST_INSERT_ID(), 'M.2 2280', 2000, 14700, 13300);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ssd, '삼성전자 9100 PRO M.2 NVMe 4TB (병행수입)', '삼성전자', 747000, 95780, NULL);
INSERT INTO ssds (module_id, form_factor, capacity, read_speed, write_speed) VALUES (LAST_INSERT_ID(), 'M.2 2280', 4000, 14700, 13300);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ssd, '삼성전자 9100 PRO M.2 NVMe 4TB (벌크)', '삼성전자', 718000, 95780, NULL);
INSERT INTO ssds (module_id, form_factor, capacity, read_speed, write_speed) VALUES (LAST_INSERT_ID(), 'M.2 2280', 4000, 14700, 13300);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ssd, '삼성전자 PM9A1 M.2 NVMe 512GB (병행수입)', '삼성전자', 68000, 33030, NULL);
INSERT INTO ssds (module_id, form_factor, capacity, read_speed, write_speed) VALUES (LAST_INSERT_ID(), 'M.2 2280', 512, 6650, 3570);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ssd, '삼성전자 PM9A1 M.2 NVMe 512GB (벌크)', '삼성전자', 67000, 33030, NULL);
INSERT INTO ssds (module_id, form_factor, capacity, read_speed, write_speed) VALUES (LAST_INSERT_ID(), 'M.2 2280', 512, 6650, 3570);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ssd, '삼성전자 PM9A1 히트싱크 M.2 NVMe 1TB', '삼성전자', 120000, 39379, NULL);
INSERT INTO ssds (module_id, form_factor, capacity, read_speed, write_speed) VALUES (LAST_INSERT_ID(), 'M.2 2280', 1024, 7000, 5100);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ssd, '삼성전자 PM9A1 M.2 NVMe 1TB (병행수입)', '삼성전자', 99000, 39379, NULL);
INSERT INTO ssds (module_id, form_factor, capacity, read_speed, write_speed) VALUES (LAST_INSERT_ID(), 'M.2 2280', 1024, 7000, 5100);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ssd, '삼성전자 PM9A1 M.2 NVMe 1TB (벌크)', '삼성전자', 99000, 39379, NULL);
INSERT INTO ssds (module_id, form_factor, capacity, read_speed, write_speed) VALUES (LAST_INSERT_ID(), 'M.2 2280', 1024, 7000, 5100);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ssd, '삼성전자 PM9A1 히트싱크 M.2 NVMe 2TB', '삼성전자', 228000, 41747, NULL);
INSERT INTO ssds (module_id, form_factor, capacity, read_speed, write_speed) VALUES (LAST_INSERT_ID(), 'M.2 2280', 2048, 7000, 5100);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ssd, '삼성전자 PM9A1 M.2 NVMe 2TB (병행수입)', '삼성전자', 196000, 41747, NULL);
INSERT INTO ssds (module_id, form_factor, capacity, read_speed, write_speed) VALUES (LAST_INSERT_ID(), 'M.2 2280', 2048, 7000, 5100);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ssd, 'WD Black SN8100 M.2 NVMe 1TB (벌크)', 'Western Digital', 184000, 93691, NULL);
INSERT INTO ssds (module_id, form_factor, capacity, read_speed, write_speed) VALUES (LAST_INSERT_ID(), 'M.2 2280', 1000, 14900, 14000);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ssd, 'WD Black SN8100 히트싱크 M.2 NVMe 2TB', 'Western Digital', 431000, 98002, NULL);
INSERT INTO ssds (module_id, form_factor, capacity, read_speed, write_speed) VALUES (LAST_INSERT_ID(), 'M.2 2280', 2000, 14900, 14000);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ssd, 'WD Black SN8100 M.2 NVMe 2TB (벌크)', 'Western Digital', 360000, 98002, NULL);
INSERT INTO ssds (module_id, form_factor, capacity, read_speed, write_speed) VALUES (LAST_INSERT_ID(), 'M.2 2280', 2000, 14900, 14000);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ssd, 'WD Black SN8100 히트싱크 M.2 NVMe 4TB', 'Western Digital', 847000, 97608, NULL);
INSERT INTO ssds (module_id, form_factor, capacity, read_speed, write_speed) VALUES (LAST_INSERT_ID(), 'M.2 2280', 4000, 14900, 14000);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ssd, 'WD Black SN8100 M.2 NVMe 4TB (병행수입)', 'Western Digital', 684000, 97608, NULL);
INSERT INTO ssds (module_id, form_factor, capacity, read_speed, write_speed) VALUES (LAST_INSERT_ID(), 'M.2 2280', 4000, 14900, 14000);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ssd, 'WD Black SN8100 M.2 NVMe 4TB (벌크)', 'Western Digital', 690000, 97608, NULL);
INSERT INTO ssds (module_id, form_factor, capacity, read_speed, write_speed) VALUES (LAST_INSERT_ID(), 'M.2 2280', 4000, 14900, 14000);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ssd, 'WD Blue SN5000 M.2 NVMe 500GB (벌크)', 'Western Digital', 60000, 27704, NULL);
INSERT INTO ssds (module_id, form_factor, capacity, read_speed, write_speed) VALUES (LAST_INSERT_ID(), 'M.2 2280', 500, 5225, 3500);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ssd, 'WD Blue SN5000 히트싱크 M.2 NVMe 1TB', 'Western Digital', 108000, 34074, NULL);
INSERT INTO ssds (module_id, form_factor, capacity, read_speed, write_speed) VALUES (LAST_INSERT_ID(), 'M.2 2280', 1000, 5500, 5000);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ssd, 'WD Blue SN5000 M.2 NVMe 2TB (병행수입)', 'Western Digital', 169000, 34728, NULL);
INSERT INTO ssds (module_id, form_factor, capacity, read_speed, write_speed) VALUES (LAST_INSERT_ID(), 'M.2 2280', 2000, 5500, 5000);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ssd, 'WD Blue SN5000 M.2 NVMe 4TB (병행수입)', 'Western Digital', 316000, 37030, NULL);
INSERT INTO ssds (module_id, form_factor, capacity, read_speed, write_speed) VALUES (LAST_INSERT_ID(), 'M.2 2280', 4000, 5500, 5000);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ssd, 'WD Blue SN5000 M.2 NVMe 4TB (벌크)', 'Western Digital', 318000, 37030, NULL);
INSERT INTO ssds (module_id, form_factor, capacity, read_speed, write_speed) VALUES (LAST_INSERT_ID(), 'M.2 2280', 4000, 5500, 5000);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ssd, 'WD Green SN350 M.2 NVMe 500GB (병행수입)', 'Western Digital', 50000, 15536, NULL);
INSERT INTO ssds (module_id, form_factor, capacity, read_speed, write_speed) VALUES (LAST_INSERT_ID(), 'M.2 2280', 500, 3040, 1750);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ssd, 'WD Green SN350 M.2 NVMe 500GB (벌크)', 'Western Digital', 48000, 15536, NULL);
INSERT INTO ssds (module_id, form_factor, capacity, read_speed, write_speed) VALUES (LAST_INSERT_ID(), 'M.2 2280', 500, 3040, 1750);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ssd, 'WD Green SN350 M.2 NVMe 1TB (벌크)', 'Western Digital', 72000, 18910, NULL);
INSERT INTO ssds (module_id, form_factor, capacity, read_speed, write_speed) VALUES (LAST_INSERT_ID(), 'M.2 2280', 1000, 3200, 2500);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ssd, 'WD Green SN350 히트싱크 M.2 NVMe 2TB', 'Western Digital', 155000, 18956, NULL);
INSERT INTO ssds (module_id, form_factor, capacity, read_speed, write_speed) VALUES (LAST_INSERT_ID(), 'M.2 2280', 2000, 3200, 2500);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ssd, 'Crucial P310 히트싱크 M.2 NVMe 1TB', '마이크론', 108000, 41638, NULL);
INSERT INTO ssds (module_id, form_factor, capacity, read_speed, write_speed) VALUES (LAST_INSERT_ID(), 'M.2 2280', 1000, 7100, 6000);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ssd, 'Crucial P310 히트싱크 M.2 NVMe 2TB', '마이크론', 198000, 44525, NULL);
INSERT INTO ssds (module_id, form_factor, capacity, read_speed, write_speed) VALUES (LAST_INSERT_ID(), 'M.2 2280', 2000, 7100, 6000);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ssd, 'Crucial P310 M.2 NVMe 2TB (병행수입)', '마이크론', 166000, 44525, NULL);
INSERT INTO ssds (module_id, form_factor, capacity, read_speed, write_speed) VALUES (LAST_INSERT_ID(), 'M.2 2280', 2000, 7100, 6000);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ssd, 'Crucial P310 M.2 NVMe 2TB (벌크)', '마이크론', 163000, 44525, NULL);
INSERT INTO ssds (module_id, form_factor, capacity, read_speed, write_speed) VALUES (LAST_INSERT_ID(), 'M.2 2280', 2000, 7100, 6000);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ssd, 'Crucial T705 M.2 NVMe 1TB (병행수입)', '마이크론', 208000, 86651, NULL);
INSERT INTO ssds (module_id, form_factor, capacity, read_speed, write_speed) VALUES (LAST_INSERT_ID(), 'M.2 2280', 1000, 14500, 12700);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ssd, 'Crucial T705 히트싱크 M.2 NVMe 2TB', '마이크론', 467000, 89655, NULL);
INSERT INTO ssds (module_id, form_factor, capacity, read_speed, write_speed) VALUES (LAST_INSERT_ID(), 'M.2 2280', 2000, 14500, 12700);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ssd, 'Crucial T705 M.2 NVMe 2TB (벌크)', '마이크론', 404000, 89655, NULL);
INSERT INTO ssds (module_id, form_factor, capacity, read_speed, write_speed) VALUES (LAST_INSERT_ID(), 'M.2 2280', 2000, 14500, 12700);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ssd, 'Crucial T705 M.2 NVMe 4TB (병행수입)', '마이크론', 795000, 94430, NULL);
INSERT INTO ssds (module_id, form_factor, capacity, read_speed, write_speed) VALUES (LAST_INSERT_ID(), 'M.2 2280', 4000, 14500, 12700);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ssd, 'Kingston KC3000 히트싱크 M.2 NVMe 4TB', 'Kingston', 488000, 47642, NULL);
INSERT INTO ssds (module_id, form_factor, capacity, read_speed, write_speed) VALUES (LAST_INSERT_ID(), 'M.2 2280', 4096, 7000, 7000);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ssd, 'Kingston KC3000 M.2 NVMe 4TB (벌크)', 'Kingston', 397000, 47642, NULL);
INSERT INTO ssds (module_id, form_factor, capacity, read_speed, write_speed) VALUES (LAST_INSERT_ID(), 'M.2 2280', 4096, 7000, 7000);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ssd, 'Kingston FURY Renegade G5 M.2 NVMe 1TB (벌크)', 'Kingston', 190000, 93966, NULL);
INSERT INTO ssds (module_id, form_factor, capacity, read_speed, write_speed) VALUES (LAST_INSERT_ID(), 'M.2 2280', 1024, 14700, 14000);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ssd, 'Kingston FURY Renegade G5 M.2 NVMe 2TB (병행수입)', 'Kingston', 361000, 95562, NULL);
INSERT INTO ssds (module_id, form_factor, capacity, read_speed, write_speed) VALUES (LAST_INSERT_ID(), 'M.2 2280', 2048, 14700, 14000);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ssd, 'Kingston FURY Renegade G5 히트싱크 M.2 NVMe 4TB', 'Kingston', 864000, 98762, NULL);
INSERT INTO ssds (module_id, form_factor, capacity, read_speed, write_speed) VALUES (LAST_INSERT_ID(), 'M.2 2280', 4096, 14700, 14000);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ssd, 'Kingston FURY Renegade G5 M.2 NVMe 4TB (병행수입)', 'Kingston', 714000, 98762, NULL);
INSERT INTO ssds (module_id, form_factor, capacity, read_speed, write_speed) VALUES (LAST_INSERT_ID(), 'M.2 2280', 4096, 14700, 14000);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ssd, 'ADATA LEGEND 970 히트싱크 M.2 NVMe 1TB', 'ADATA', 190000, 62638, NULL);
INSERT INTO ssds (module_id, form_factor, capacity, read_speed, write_speed) VALUES (LAST_INSERT_ID(), 'M.2 2280', 1000, 10000, 10000);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ssd, 'ADATA LEGEND 970 M.2 NVMe 1TB (병행수입)', 'ADATA', 155000, 62638, NULL);
INSERT INTO ssds (module_id, form_factor, capacity, read_speed, write_speed) VALUES (LAST_INSERT_ID(), 'M.2 2280', 1000, 10000, 10000);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ssd, 'ADATA LEGEND 970 M.2 NVMe 1TB (벌크)', 'ADATA', 154000, 62638, NULL);
INSERT INTO ssds (module_id, form_factor, capacity, read_speed, write_speed) VALUES (LAST_INSERT_ID(), 'M.2 2280', 1000, 10000, 10000);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ssd, 'ADATA LEGEND 970 히트싱크 M.2 NVMe 2TB', 'ADATA', 362000, 67759, NULL);
INSERT INTO ssds (module_id, form_factor, capacity, read_speed, write_speed) VALUES (LAST_INSERT_ID(), 'M.2 2280', 2000, 10000, 10000);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ssd, 'ADATA LEGEND 860 히트싱크 M.2 NVMe 500GB', 'ADATA', 69000, 29661, NULL);
INSERT INTO ssds (module_id, form_factor, capacity, read_speed, write_speed) VALUES (LAST_INSERT_ID(), 'M.2 2280', 500, 5700, 3500);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ssd, 'ADATA LEGEND 860 M.2 NVMe 500GB (병행수입)', 'ADATA', 57000, 29661, NULL);
INSERT INTO ssds (module_id, form_factor, capacity, read_speed, write_speed) VALUES (LAST_INSERT_ID(), 'M.2 2280', 500, 5700, 3500);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ssd, 'ADATA LEGEND 860 M.2 NVMe 1TB (병행수입)', 'ADATA', 89000, 36284, NULL);
INSERT INTO ssds (module_id, form_factor, capacity, read_speed, write_speed) VALUES (LAST_INSERT_ID(), 'M.2 2280', 1000, 6000, 5000);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ssd, 'ADATA LEGEND 860 M.2 NVMe 2TB (벌크)', 'ADATA', 158000, 36427, NULL);
INSERT INTO ssds (module_id, form_factor, capacity, read_speed, write_speed) VALUES (LAST_INSERT_ID(), 'M.2 2280', 2000, 6000, 5000);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ssd, 'TeamGroup MP44L 히트싱크 M.2 NVMe 500GB', 'TeamGroup', 66000, 24246, NULL);
INSERT INTO ssds (module_id, form_factor, capacity, read_speed, write_speed) VALUES (LAST_INSERT_ID(), 'M.2 2280', 500, 4750, 3150);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ssd, 'TeamGroup MP44L M.2 NVMe 500GB (병행수입)', 'TeamGroup', 54000, 24246, NULL);
INSERT INTO ssds (module_id, form_factor, capacity, read_speed, write_speed) VALUES (LAST_INSERT_ID(), 'M.2 2280', 500, 4750, 3150);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ssd, 'TeamGroup MP44L 히트싱크 M.2 NVMe 1TB', 'TeamGroup', 98000, 30270, NULL);
INSERT INTO ssds (module_id, form_factor, capacity, read_speed, write_speed) VALUES (LAST_INSERT_ID(), 'M.2 2280', 1000, 5000, 4500);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ssd, 'TeamGroup MP44L M.2 NVMe 2TB (벌크)', 'TeamGroup', 148000, 31652, NULL);
INSERT INTO ssds (module_id, form_factor, capacity, read_speed, write_speed) VALUES (LAST_INSERT_ID(), 'M.2 2280', 2000, 5000, 4500);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ssd, 'Lexar NM990 M.2 NVMe 1TB (벌크)', 'Lexar', 178000, 81363, NULL);
INSERT INTO ssds (module_id, form_factor, capacity, read_speed, write_speed) VALUES (LAST_INSERT_ID(), 'M.2 2280', 1000, 14000, 11000);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ssd, 'Lexar NM990 M.2 NVMe 2TB (벌크)', 'Lexar', 335000, 84682, NULL);
INSERT INTO ssds (module_id, form_factor, capacity, read_speed, write_speed) VALUES (LAST_INSERT_ID(), 'M.2 2280', 2000, 14000, 11000);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ssd, 'Lexar NM990 히트싱크 M.2 NVMe 4TB', 'Lexar', 782000, 84997, NULL);
INSERT INTO ssds (module_id, form_factor, capacity, read_speed, write_speed) VALUES (LAST_INSERT_ID(), 'M.2 2280', 4000, 14000, 11000);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ssd, 'Lexar NM990 M.2 NVMe 4TB (병행수입)', 'Lexar', 667000, 84997, NULL);
INSERT INTO ssds (module_id, form_factor, capacity, read_speed, write_speed) VALUES (LAST_INSERT_ID(), 'M.2 2280', 4000, 14000, 11000);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@ssd, 'Lexar NM990 M.2 NVMe 4TB (벌크)', 'Lexar', 665000, 84997, NULL);
INSERT INTO ssds (module_id, form_factor, capacity, read_speed, write_speed) VALUES (LAST_INSERT_ID(), 'M.2 2280', 4000, 14000, 11000);


-- HDD (capacity 단위: TB) — 판매 변형
INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@hdd, 'WD Blue 7200/64M 1TB (병행수입)', 'Western Digital', 65000, 1223, NULL);
INSERT INTO hdds (module_id, interface_type, capacity, rpm, buffer_memory) VALUES (LAST_INSERT_ID(), 'SATA3', 1, 7200, 64);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@hdd, 'Seagate BarraCuda 7200/256M 2TB (벌크)', 'Seagate', 76000, 2375, NULL);
INSERT INTO hdds (module_id, interface_type, capacity, rpm, buffer_memory) VALUES (LAST_INSERT_ID(), 'SATA3', 2, 7200, 256);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@hdd, 'Toshiba P300 7200/256M 2TB (병행수입)', 'Toshiba', 76000, 1399, NULL);
INSERT INTO hdds (module_id, interface_type, capacity, rpm, buffer_memory) VALUES (LAST_INSERT_ID(), 'SATA3', 2, 7200, 256);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@hdd, 'Seagate BarraCuda 5400/256M 4TB (벌크)', 'Seagate', 103000, 3014, NULL);
INSERT INTO hdds (module_id, interface_type, capacity, rpm, buffer_memory) VALUES (LAST_INSERT_ID(), 'SATA3', 4, 5400, 256);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@hdd, 'WD Red Plus 5640/256M 8TB (병행수입)', 'Western Digital', 246000, 1389, NULL);
INSERT INTO hdds (module_id, interface_type, capacity, rpm, buffer_memory) VALUES (LAST_INSERT_ID(), 'SATA3', 8, 5640, 256);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@hdd, 'WD Red Plus 5640/256M 8TB (벌크)', 'Western Digital', 254000, 1389, NULL);
INSERT INTO hdds (module_id, interface_type, capacity, rpm, buffer_memory) VALUES (LAST_INSERT_ID(), 'SATA3', 8, 5640, 256);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@hdd, 'Seagate IronWolf 7200/256M 12TB (병행수입)', 'Seagate', 352000, 1549, NULL);
INSERT INTO hdds (module_id, interface_type, capacity, rpm, buffer_memory) VALUES (LAST_INSERT_ID(), 'SATA3', 12, 7200, 256);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@hdd, 'Seagate IronWolf 7200/256M 12TB (벌크)', 'Seagate', 353000, 1549, NULL);
INSERT INTO hdds (module_id, interface_type, capacity, rpm, buffer_memory) VALUES (LAST_INSERT_ID(), 'SATA3', 12, 7200, 256);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@hdd, 'WD Blue 7200/256M 2TB (병행수입)', 'Western Digital', 127000, 1128, NULL);
INSERT INTO hdds (module_id, interface_type, capacity, rpm, buffer_memory) VALUES (LAST_INSERT_ID(), 'SATA3', 2, 7200, 256);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@hdd, 'WD Blue 7200/256M 2TB (벌크)', 'Western Digital', 117000, 1128, NULL);
INSERT INTO hdds (module_id, interface_type, capacity, rpm, buffer_memory) VALUES (LAST_INSERT_ID(), 'SATA3', 2, 7200, 256);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@hdd, 'WD Blue 5400/256M 4TB (벌크)', 'Western Digital', 144000, 1249, NULL);
INSERT INTO hdds (module_id, interface_type, capacity, rpm, buffer_memory) VALUES (LAST_INSERT_ID(), 'SATA3', 4, 5400, 256);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@hdd, 'WD Blue 5400/256M 6TB (병행수입)', 'Western Digital', 206000, 1358, NULL);
INSERT INTO hdds (module_id, interface_type, capacity, rpm, buffer_memory) VALUES (LAST_INSERT_ID(), 'SATA3', 6, 5400, 256);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@hdd, 'WD Blue 5400/256M 6TB (벌크)', 'Western Digital', 200000, 1358, NULL);
INSERT INTO hdds (module_id, interface_type, capacity, rpm, buffer_memory) VALUES (LAST_INSERT_ID(), 'SATA3', 6, 5400, 256);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@hdd, 'WD Blue 5640/256M 8TB (병행수입)', 'Western Digital', 251000, 1583, NULL);
INSERT INTO hdds (module_id, interface_type, capacity, rpm, buffer_memory) VALUES (LAST_INSERT_ID(), 'SATA3', 8, 5640, 256);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@hdd, 'Seagate BarraCuda 7200/64M 1TB (벌크)', 'Seagate', 76000, 1059, NULL);
INSERT INTO hdds (module_id, interface_type, capacity, rpm, buffer_memory) VALUES (LAST_INSERT_ID(), 'SATA3', 1, 7200, 64);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@hdd, 'Seagate BarraCuda 5400/256M 3TB (벌크)', 'Seagate', 108000, 1174, NULL);
INSERT INTO hdds (module_id, interface_type, capacity, rpm, buffer_memory) VALUES (LAST_INSERT_ID(), 'SATA3', 3, 5400, 256);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@hdd, 'Seagate BarraCuda 5400/256M 6TB (병행수입)', 'Seagate', 184000, 1483, NULL);
INSERT INTO hdds (module_id, interface_type, capacity, rpm, buffer_memory) VALUES (LAST_INSERT_ID(), 'SATA3', 6, 5400, 256);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@hdd, 'Seagate BarraCuda 5400/256M 6TB (벌크)', 'Seagate', 191000, 1483, NULL);
INSERT INTO hdds (module_id, interface_type, capacity, rpm, buffer_memory) VALUES (LAST_INSERT_ID(), 'SATA3', 6, 5400, 256);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@hdd, 'Seagate BarraCuda 5400/256M 8TB (병행수입)', 'Seagate', 243000, 1436, NULL);
INSERT INTO hdds (module_id, interface_type, capacity, rpm, buffer_memory) VALUES (LAST_INSERT_ID(), 'SATA3', 8, 5400, 256);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@hdd, 'Toshiba P300 7200/64M 1TB (병행수입)', 'Toshiba', 76000, 1138, NULL);
INSERT INTO hdds (module_id, interface_type, capacity, rpm, buffer_memory) VALUES (LAST_INSERT_ID(), 'SATA3', 1, 7200, 64);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@hdd, 'Toshiba P300 7200/64M 1TB (벌크)', 'Toshiba', 78000, 1138, NULL);
INSERT INTO hdds (module_id, interface_type, capacity, rpm, buffer_memory) VALUES (LAST_INSERT_ID(), 'SATA3', 1, 7200, 64);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@hdd, 'Toshiba P300 7200/64M 3TB (병행수입)', 'Toshiba', 109000, 1264, NULL);
INSERT INTO hdds (module_id, interface_type, capacity, rpm, buffer_memory) VALUES (LAST_INSERT_ID(), 'SATA3', 3, 7200, 64);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@hdd, 'Toshiba P300 7200/64M 3TB (벌크)', 'Toshiba', 109000, 1264, NULL);
INSERT INTO hdds (module_id, interface_type, capacity, rpm, buffer_memory) VALUES (LAST_INSERT_ID(), 'SATA3', 3, 7200, 64);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@hdd, 'Toshiba P300 5400/128M 4TB (병행수입)', 'Toshiba', 136000, 1148, NULL);
INSERT INTO hdds (module_id, interface_type, capacity, rpm, buffer_memory) VALUES (LAST_INSERT_ID(), 'SATA3', 4, 5400, 128);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@hdd, 'Toshiba P300 5400/128M 6TB (벌크)', 'Toshiba', 186000, 1307, NULL);
INSERT INTO hdds (module_id, interface_type, capacity, rpm, buffer_memory) VALUES (LAST_INSERT_ID(), 'SATA3', 6, 5400, 128);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@hdd, 'WD Red Plus 5400/128M 2TB (병행수입)', 'Western Digital', 133000, 1060, NULL);
INSERT INTO hdds (module_id, interface_type, capacity, rpm, buffer_memory) VALUES (LAST_INSERT_ID(), 'SATA3', 2, 5400, 128);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@hdd, 'WD Red Plus 5400/128M 2TB (벌크)', 'Western Digital', 133000, 1060, NULL);
INSERT INTO hdds (module_id, interface_type, capacity, rpm, buffer_memory) VALUES (LAST_INSERT_ID(), 'SATA3', 2, 5400, 128);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@hdd, 'WD Red Plus 5400/256M 3TB (병행수입)', 'Western Digital', 132000, 1047, NULL);
INSERT INTO hdds (module_id, interface_type, capacity, rpm, buffer_memory) VALUES (LAST_INSERT_ID(), 'SATA3', 3, 5400, 256);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@hdd, 'WD Red Plus 5400/256M 3TB (벌크)', 'Western Digital', 124000, 1047, NULL);
INSERT INTO hdds (module_id, interface_type, capacity, rpm, buffer_memory) VALUES (LAST_INSERT_ID(), 'SATA3', 3, 5400, 256);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@hdd, 'WD Red Plus 5400/256M 4TB (병행수입)', 'Western Digital', 159000, 1174, NULL);
INSERT INTO hdds (module_id, interface_type, capacity, rpm, buffer_memory) VALUES (LAST_INSERT_ID(), 'SATA3', 4, 5400, 256);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@hdd, 'WD Red Plus 5400/256M 4TB (벌크)', 'Western Digital', 156000, 1174, NULL);
INSERT INTO hdds (module_id, interface_type, capacity, rpm, buffer_memory) VALUES (LAST_INSERT_ID(), 'SATA3', 4, 5400, 256);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@hdd, 'WD Red Plus 5400/256M 6TB (병행수입)', 'Western Digital', 217000, 1306, NULL);
INSERT INTO hdds (module_id, interface_type, capacity, rpm, buffer_memory) VALUES (LAST_INSERT_ID(), 'SATA3', 6, 5400, 256);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@hdd, 'WD Red Plus 5400/256M 6TB (벌크)', 'Western Digital', 213000, 1306, NULL);
INSERT INTO hdds (module_id, interface_type, capacity, rpm, buffer_memory) VALUES (LAST_INSERT_ID(), 'SATA3', 6, 5400, 256);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@hdd, 'WD Red Plus 7200/256M 10TB (병행수입)', 'Western Digital', 355000, 2024, NULL);
INSERT INTO hdds (module_id, interface_type, capacity, rpm, buffer_memory) VALUES (LAST_INSERT_ID(), 'SATA3', 10, 7200, 256);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@hdd, 'WD Red Plus 7200/256M 10TB (벌크)', 'Western Digital', 343000, 2024, NULL);
INSERT INTO hdds (module_id, interface_type, capacity, rpm, buffer_memory) VALUES (LAST_INSERT_ID(), 'SATA3', 10, 7200, 256);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@hdd, 'WD Red Plus 7200/256M 12TB (병행수입)', 'Western Digital', 414000, 2019, NULL);
INSERT INTO hdds (module_id, interface_type, capacity, rpm, buffer_memory) VALUES (LAST_INSERT_ID(), 'SATA3', 12, 7200, 256);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@hdd, 'WD Red Plus 7200/256M 12TB (벌크)', 'Western Digital', 393000, 2019, NULL);
INSERT INTO hdds (module_id, interface_type, capacity, rpm, buffer_memory) VALUES (LAST_INSERT_ID(), 'SATA3', 12, 7200, 256);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@hdd, 'WD Red Plus 5400/512M 14TB (병행수입)', 'Western Digital', 463000, 1758, NULL);
INSERT INTO hdds (module_id, interface_type, capacity, rpm, buffer_memory) VALUES (LAST_INSERT_ID(), 'SATA3', 14, 5400, 512);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@hdd, 'WD Red Plus 5400/512M 14TB (벌크)', 'Western Digital', 451000, 1758, NULL);
INSERT INTO hdds (module_id, interface_type, capacity, rpm, buffer_memory) VALUES (LAST_INSERT_ID(), 'SATA3', 14, 5400, 512);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@hdd, 'WD Red Pro 7200/256M 4TB (병행수입)', 'Western Digital', 177000, 1261, NULL);
INSERT INTO hdds (module_id, interface_type, capacity, rpm, buffer_memory) VALUES (LAST_INSERT_ID(), 'SATA3', 4, 7200, 256);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@hdd, 'WD Red Pro 7200/256M 6TB (병행수입)', 'Western Digital', 239000, 1432, NULL);
INSERT INTO hdds (module_id, interface_type, capacity, rpm, buffer_memory) VALUES (LAST_INSERT_ID(), 'SATA3', 6, 7200, 256);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@hdd, 'WD Red Pro 7200/256M 6TB (벌크)', 'Western Digital', 238000, 1432, NULL);
INSERT INTO hdds (module_id, interface_type, capacity, rpm, buffer_memory) VALUES (LAST_INSERT_ID(), 'SATA3', 6, 7200, 256);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@hdd, 'WD Red Pro 7200/256M 8TB (병행수입)', 'Western Digital', 308000, 1549, NULL);
INSERT INTO hdds (module_id, interface_type, capacity, rpm, buffer_memory) VALUES (LAST_INSERT_ID(), 'SATA3', 8, 7200, 256);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@hdd, 'WD Red Pro 7200/256M 10TB (병행수입)', 'Western Digital', 385000, 1898, NULL);
INSERT INTO hdds (module_id, interface_type, capacity, rpm, buffer_memory) VALUES (LAST_INSERT_ID(), 'SATA3', 10, 7200, 256);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@hdd, 'WD Red Pro 7200/256M 12TB (병행수입)', 'Western Digital', 439000, 2026, NULL);
INSERT INTO hdds (module_id, interface_type, capacity, rpm, buffer_memory) VALUES (LAST_INSERT_ID(), 'SATA3', 12, 7200, 256);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@hdd, 'WD Red Pro 7200/512M 14TB (벌크)', 'Western Digital', 511000, 2364, NULL);
INSERT INTO hdds (module_id, interface_type, capacity, rpm, buffer_memory) VALUES (LAST_INSERT_ID(), 'SATA3', 14, 7200, 512);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@hdd, 'WD Red Pro 7200/512M 16TB (벌크)', 'Western Digital', 594000, 2272, NULL);
INSERT INTO hdds (module_id, interface_type, capacity, rpm, buffer_memory) VALUES (LAST_INSERT_ID(), 'SATA3', 16, 7200, 512);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@hdd, 'WD Red Pro 7200/512M 18TB (병행수입)', 'Western Digital', 676000, 2559, NULL);
INSERT INTO hdds (module_id, interface_type, capacity, rpm, buffer_memory) VALUES (LAST_INSERT_ID(), 'SATA3', 18, 7200, 512);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@hdd, 'WD Red Pro 7200/512M 18TB (벌크)', 'Western Digital', 652000, 2559, NULL);
INSERT INTO hdds (module_id, interface_type, capacity, rpm, buffer_memory) VALUES (LAST_INSERT_ID(), 'SATA3', 18, 7200, 512);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@hdd, 'WD Red Pro 7200/512M 20TB (병행수입)', 'Western Digital', 709000, 2508, NULL);
INSERT INTO hdds (module_id, interface_type, capacity, rpm, buffer_memory) VALUES (LAST_INSERT_ID(), 'SATA3', 20, 7200, 512);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@hdd, 'WD Red Pro 7200/512M 20TB (벌크)', 'Western Digital', 704000, 2508, NULL);
INSERT INTO hdds (module_id, interface_type, capacity, rpm, buffer_memory) VALUES (LAST_INSERT_ID(), 'SATA3', 20, 7200, 512);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@hdd, 'WD Red Pro 7200/512M 22TB (병행수입)', 'Western Digital', 820000, 2879, NULL);
INSERT INTO hdds (module_id, interface_type, capacity, rpm, buffer_memory) VALUES (LAST_INSERT_ID(), 'SATA3', 22, 7200, 512);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@hdd, 'WD Purple 5400/64M 1TB (병행수입)', 'Western Digital', 84000, 889, NULL);
INSERT INTO hdds (module_id, interface_type, capacity, rpm, buffer_memory) VALUES (LAST_INSERT_ID(), 'SATA3', 1, 5400, 64);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@hdd, 'WD Purple 5400/64M 1TB (벌크)', 'Western Digital', 81000, 889, NULL);
INSERT INTO hdds (module_id, interface_type, capacity, rpm, buffer_memory) VALUES (LAST_INSERT_ID(), 'SATA3', 1, 5400, 64);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@hdd, 'WD Purple 5400/64M 2TB (병행수입)', 'Western Digital', 127000, 1143, NULL);
INSERT INTO hdds (module_id, interface_type, capacity, rpm, buffer_memory) VALUES (LAST_INSERT_ID(), 'SATA3', 2, 5400, 64);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@hdd, 'WD Purple 5400/64M 3TB (병행수입)', 'Western Digital', 120000, 1188, NULL);
INSERT INTO hdds (module_id, interface_type, capacity, rpm, buffer_memory) VALUES (LAST_INSERT_ID(), 'SATA3', 3, 5400, 64);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@hdd, 'WD Purple 5400/64M 3TB (벌크)', 'Western Digital', 118000, 1188, NULL);
INSERT INTO hdds (module_id, interface_type, capacity, rpm, buffer_memory) VALUES (LAST_INSERT_ID(), 'SATA3', 3, 5400, 64);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@hdd, 'WD Purple 5400/256M 4TB (병행수입)', 'Western Digital', 153000, 1273, NULL);
INSERT INTO hdds (module_id, interface_type, capacity, rpm, buffer_memory) VALUES (LAST_INSERT_ID(), 'SATA3', 4, 5400, 256);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@hdd, 'WD Purple 5400/256M 4TB (벌크)', 'Western Digital', 151000, 1273, NULL);
INSERT INTO hdds (module_id, interface_type, capacity, rpm, buffer_memory) VALUES (LAST_INSERT_ID(), 'SATA3', 4, 5400, 256);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@hdd, 'WD Purple 5400/256M 6TB (병행수입)', 'Western Digital', 210000, 1469, NULL);
INSERT INTO hdds (module_id, interface_type, capacity, rpm, buffer_memory) VALUES (LAST_INSERT_ID(), 'SATA3', 6, 5400, 256);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@hdd, 'WD Purple 5400/256M 6TB (벌크)', 'Western Digital', 206000, 1469, NULL);
INSERT INTO hdds (module_id, interface_type, capacity, rpm, buffer_memory) VALUES (LAST_INSERT_ID(), 'SATA3', 6, 5400, 256);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@hdd, 'WD Purple 5640/256M 8TB (벌크)', 'Western Digital', 261000, 1567, NULL);
INSERT INTO hdds (module_id, interface_type, capacity, rpm, buffer_memory) VALUES (LAST_INSERT_ID(), 'SATA3', 8, 5640, 256);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@hdd, 'WD Purple 7200/256M 10TB (벌크)', 'Western Digital', 312000, 2027, NULL);
INSERT INTO hdds (module_id, interface_type, capacity, rpm, buffer_memory) VALUES (LAST_INSERT_ID(), 'SATA3', 10, 7200, 256);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@hdd, 'WD Purple 7200/256M 12TB (병행수입)', 'Western Digital', 370000, 1930, NULL);
INSERT INTO hdds (module_id, interface_type, capacity, rpm, buffer_memory) VALUES (LAST_INSERT_ID(), 'SATA3', 12, 7200, 256);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@hdd, 'WD Purple Pro 7200/256M 8TB (병행수입)', 'Western Digital', 307000, 1534, NULL);
INSERT INTO hdds (module_id, interface_type, capacity, rpm, buffer_memory) VALUES (LAST_INSERT_ID(), 'SATA3', 8, 7200, 256);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@hdd, 'WD Purple Pro 7200/256M 8TB (벌크)', 'Western Digital', 309000, 1534, NULL);
INSERT INTO hdds (module_id, interface_type, capacity, rpm, buffer_memory) VALUES (LAST_INSERT_ID(), 'SATA3', 8, 7200, 256);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@hdd, 'WD Purple Pro 7200/256M 10TB (벌크)', 'Western Digital', 377000, 1790, NULL);
INSERT INTO hdds (module_id, interface_type, capacity, rpm, buffer_memory) VALUES (LAST_INSERT_ID(), 'SATA3', 10, 7200, 256);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@hdd, 'WD Purple Pro 7200/256M 12TB (벌크)', 'Western Digital', 426000, 1957, NULL);
INSERT INTO hdds (module_id, interface_type, capacity, rpm, buffer_memory) VALUES (LAST_INSERT_ID(), 'SATA3', 12, 7200, 256);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@hdd, 'WD Purple Pro 7200/512M 14TB (병행수입)', 'Western Digital', 500000, 2252, NULL);
INSERT INTO hdds (module_id, interface_type, capacity, rpm, buffer_memory) VALUES (LAST_INSERT_ID(), 'SATA3', 14, 7200, 512);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@hdd, 'WD Purple Pro 7200/512M 18TB (병행수입)', 'Western Digital', 625000, 2524, NULL);
INSERT INTO hdds (module_id, interface_type, capacity, rpm, buffer_memory) VALUES (LAST_INSERT_ID(), 'SATA3', 18, 7200, 512);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@hdd, 'WD Purple Pro 7200/512M 22TB (병행수입)', 'Western Digital', 773000, 2995, NULL);
INSERT INTO hdds (module_id, interface_type, capacity, rpm, buffer_memory) VALUES (LAST_INSERT_ID(), 'SATA3', 22, 7200, 512);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@hdd, 'WD Purple Pro 7200/512M 22TB (벌크)', 'Western Digital', 745000, 2995, NULL);
INSERT INTO hdds (module_id, interface_type, capacity, rpm, buffer_memory) VALUES (LAST_INSERT_ID(), 'SATA3', 22, 7200, 512);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@hdd, 'WD Gold 7200/128M 1TB (병행수입)', 'Western Digital', 94000, 1110, NULL);
INSERT INTO hdds (module_id, interface_type, capacity, rpm, buffer_memory) VALUES (LAST_INSERT_ID(), 'SATA3', 1, 7200, 128);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@hdd, 'WD Gold 7200/128M 2TB (벌크)', 'Western Digital', 148000, 1212, NULL);
INSERT INTO hdds (module_id, interface_type, capacity, rpm, buffer_memory) VALUES (LAST_INSERT_ID(), 'SATA3', 2, 7200, 128);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@hdd, 'WD Gold 7200/256M 4TB (병행수입)', 'Western Digital', 182000, 1491, NULL);
INSERT INTO hdds (module_id, interface_type, capacity, rpm, buffer_memory) VALUES (LAST_INSERT_ID(), 'SATA3', 4, 7200, 256);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@hdd, 'WD Gold 7200/256M 4TB (벌크)', 'Western Digital', 174000, 1491, NULL);
INSERT INTO hdds (module_id, interface_type, capacity, rpm, buffer_memory) VALUES (LAST_INSERT_ID(), 'SATA3', 4, 7200, 256);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@hdd, 'WD Gold 7200/256M 6TB (병행수입)', 'Western Digital', 252000, 1435, NULL);
INSERT INTO hdds (module_id, interface_type, capacity, rpm, buffer_memory) VALUES (LAST_INSERT_ID(), 'SATA3', 6, 7200, 256);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@hdd, 'WD Gold 7200/256M 8TB (벌크)', 'Western Digital', 330000, 1582, NULL);
INSERT INTO hdds (module_id, interface_type, capacity, rpm, buffer_memory) VALUES (LAST_INSERT_ID(), 'SATA3', 8, 7200, 256);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@hdd, 'WD Gold 7200/256M 10TB (벌크)', 'Western Digital', 392000, 1872, NULL);
INSERT INTO hdds (module_id, interface_type, capacity, rpm, buffer_memory) VALUES (LAST_INSERT_ID(), 'SATA3', 10, 7200, 256);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@hdd, 'WD Gold 7200/256M 12TB (병행수입)', 'Western Digital', 460000, 2031, NULL);
INSERT INTO hdds (module_id, interface_type, capacity, rpm, buffer_memory) VALUES (LAST_INSERT_ID(), 'SATA3', 12, 7200, 256);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@hdd, 'WD Gold 7200/256M 12TB (벌크)', 'Western Digital', 455000, 2031, NULL);
INSERT INTO hdds (module_id, interface_type, capacity, rpm, buffer_memory) VALUES (LAST_INSERT_ID(), 'SATA3', 12, 7200, 256);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@hdd, 'WD Gold 7200/512M 14TB (병행수입)', 'Western Digital', 538000, 2017, NULL);
INSERT INTO hdds (module_id, interface_type, capacity, rpm, buffer_memory) VALUES (LAST_INSERT_ID(), 'SATA3', 14, 7200, 512);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@hdd, 'WD Gold 7200/512M 14TB (벌크)', 'Western Digital', 536000, 2017, NULL);
INSERT INTO hdds (module_id, interface_type, capacity, rpm, buffer_memory) VALUES (LAST_INSERT_ID(), 'SATA3', 14, 7200, 512);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@hdd, 'WD Gold 7200/512M 16TB (병행수입)', 'Western Digital', 602000, 2438, NULL);
INSERT INTO hdds (module_id, interface_type, capacity, rpm, buffer_memory) VALUES (LAST_INSERT_ID(), 'SATA3', 16, 7200, 512);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@hdd, 'WD Gold 7200/512M 16TB (벌크)', 'Western Digital', 602000, 2438, NULL);
INSERT INTO hdds (module_id, interface_type, capacity, rpm, buffer_memory) VALUES (LAST_INSERT_ID(), 'SATA3', 16, 7200, 512);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@hdd, 'WD Gold 7200/512M 18TB (벌크)', 'Western Digital', 693000, 2580, NULL);
INSERT INTO hdds (module_id, interface_type, capacity, rpm, buffer_memory) VALUES (LAST_INSERT_ID(), 'SATA3', 18, 7200, 512);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@hdd, 'WD Gold 7200/512M 20TB (병행수입)', 'Western Digital', 781000, 2763, NULL);
INSERT INTO hdds (module_id, interface_type, capacity, rpm, buffer_memory) VALUES (LAST_INSERT_ID(), 'SATA3', 20, 7200, 512);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@hdd, 'WD Gold 7200/512M 22TB (병행수입)', 'Western Digital', 828000, 2645, NULL);
INSERT INTO hdds (module_id, interface_type, capacity, rpm, buffer_memory) VALUES (LAST_INSERT_ID(), 'SATA3', 22, 7200, 512);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@hdd, 'WD Gold 7200/512M 22TB (벌크)', 'Western Digital', 806000, 2645, NULL);
INSERT INTO hdds (module_id, interface_type, capacity, rpm, buffer_memory) VALUES (LAST_INSERT_ID(), 'SATA3', 22, 7200, 512);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@hdd, 'WD Black 7200/64M 2TB (병행수입)', 'Western Digital', 158000, 1151, NULL);
INSERT INTO hdds (module_id, interface_type, capacity, rpm, buffer_memory) VALUES (LAST_INSERT_ID(), 'SATA3', 2, 7200, 64);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@hdd, 'WD Black 7200/64M 2TB (벌크)', 'Western Digital', 151000, 1151, NULL);
INSERT INTO hdds (module_id, interface_type, capacity, rpm, buffer_memory) VALUES (LAST_INSERT_ID(), 'SATA3', 2, 7200, 64);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@hdd, 'WD Black 7200/256M 4TB (병행수입)', 'Western Digital', 188000, 1494, NULL);
INSERT INTO hdds (module_id, interface_type, capacity, rpm, buffer_memory) VALUES (LAST_INSERT_ID(), 'SATA3', 4, 7200, 256);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@hdd, 'WD Black 7200/256M 4TB (벌크)', 'Western Digital', 190000, 1494, NULL);
INSERT INTO hdds (module_id, interface_type, capacity, rpm, buffer_memory) VALUES (LAST_INSERT_ID(), 'SATA3', 4, 7200, 256);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@hdd, 'WD Black 7200/256M 6TB (벌크)', 'Western Digital', 252000, 1510, NULL);
INSERT INTO hdds (module_id, interface_type, capacity, rpm, buffer_memory) VALUES (LAST_INSERT_ID(), 'SATA3', 6, 7200, 256);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@hdd, 'WD Black 7200/256M 8TB (병행수입)', 'Western Digital', 342000, 1697, NULL);
INSERT INTO hdds (module_id, interface_type, capacity, rpm, buffer_memory) VALUES (LAST_INSERT_ID(), 'SATA3', 8, 7200, 256);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@hdd, 'Seagate IronWolf 5900/64M 1TB (벌크)', 'Seagate', 79000, 1066, NULL);
INSERT INTO hdds (module_id, interface_type, capacity, rpm, buffer_memory) VALUES (LAST_INSERT_ID(), 'SATA3', 1, 5900, 64);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@hdd, 'Seagate IronWolf 5900/64M 2TB (벌크)', 'Seagate', 131000, 1066, NULL);
INSERT INTO hdds (module_id, interface_type, capacity, rpm, buffer_memory) VALUES (LAST_INSERT_ID(), 'SATA3', 2, 5900, 64);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@hdd, 'Seagate IronWolf 5400/256M 3TB (병행수입)', 'Seagate', 124000, 1216, NULL);
INSERT INTO hdds (module_id, interface_type, capacity, rpm, buffer_memory) VALUES (LAST_INSERT_ID(), 'SATA3', 3, 5400, 256);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@hdd, 'Seagate IronWolf 5400/256M 3TB (벌크)', 'Seagate', 122000, 1216, NULL);
INSERT INTO hdds (module_id, interface_type, capacity, rpm, buffer_memory) VALUES (LAST_INSERT_ID(), 'SATA3', 3, 5400, 256);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@hdd, 'Seagate IronWolf 5400/256M 4TB (벌크)', 'Seagate', 147000, 1115, NULL);
INSERT INTO hdds (module_id, interface_type, capacity, rpm, buffer_memory) VALUES (LAST_INSERT_ID(), 'SATA3', 4, 5400, 256);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@hdd, 'Seagate IronWolf 5400/256M 6TB (병행수입)', 'Seagate', 207000, 1417, NULL);
INSERT INTO hdds (module_id, interface_type, capacity, rpm, buffer_memory) VALUES (LAST_INSERT_ID(), 'SATA3', 6, 5400, 256);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@hdd, 'Seagate IronWolf 5400/256M 6TB (벌크)', 'Seagate', 208000, 1417, NULL);
INSERT INTO hdds (module_id, interface_type, capacity, rpm, buffer_memory) VALUES (LAST_INSERT_ID(), 'SATA3', 6, 5400, 256);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@hdd, 'Seagate IronWolf 7200/256M 8TB (병행수입)', 'Seagate', 271000, 1736, NULL);
INSERT INTO hdds (module_id, interface_type, capacity, rpm, buffer_memory) VALUES (LAST_INSERT_ID(), 'SATA3', 8, 7200, 256);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@hdd, 'Seagate IronWolf 7200/256M 10TB (병행수입)', 'Seagate', 337000, 2031, NULL);
INSERT INTO hdds (module_id, interface_type, capacity, rpm, buffer_memory) VALUES (LAST_INSERT_ID(), 'SATA3', 10, 7200, 256);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@hdd, 'Seagate IronWolf Pro 7200/256M 4TB (병행수입)', 'Seagate', 162000, 1508, NULL);
INSERT INTO hdds (module_id, interface_type, capacity, rpm, buffer_memory) VALUES (LAST_INSERT_ID(), 'SATA3', 4, 7200, 256);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@hdd, 'Seagate IronWolf Pro 7200/256M 6TB (병행수입)', 'Seagate', 225000, 1412, NULL);
INSERT INTO hdds (module_id, interface_type, capacity, rpm, buffer_memory) VALUES (LAST_INSERT_ID(), 'SATA3', 6, 7200, 256);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@hdd, 'Seagate IronWolf Pro 7200/256M 8TB (병행수입)', 'Seagate', 290000, 1676, NULL);
INSERT INTO hdds (module_id, interface_type, capacity, rpm, buffer_memory) VALUES (LAST_INSERT_ID(), 'SATA3', 8, 7200, 256);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@hdd, 'Seagate IronWolf Pro 7200/256M 8TB (벌크)', 'Seagate', 291000, 1676, NULL);
INSERT INTO hdds (module_id, interface_type, capacity, rpm, buffer_memory) VALUES (LAST_INSERT_ID(), 'SATA3', 8, 7200, 256);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@hdd, 'Seagate IronWolf Pro 7200/256M 10TB (병행수입)', 'Seagate', 355000, 1880, NULL);
INSERT INTO hdds (module_id, interface_type, capacity, rpm, buffer_memory) VALUES (LAST_INSERT_ID(), 'SATA3', 10, 7200, 256);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@hdd, 'Seagate IronWolf Pro 7200/256M 10TB (벌크)', 'Seagate', 354000, 1880, NULL);
INSERT INTO hdds (module_id, interface_type, capacity, rpm, buffer_memory) VALUES (LAST_INSERT_ID(), 'SATA3', 10, 7200, 256);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@hdd, 'Seagate IronWolf Pro 7200/256M 12TB (병행수입)', 'Seagate', 436000, 2132, NULL);
INSERT INTO hdds (module_id, interface_type, capacity, rpm, buffer_memory) VALUES (LAST_INSERT_ID(), 'SATA3', 12, 7200, 256);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@hdd, 'Seagate IronWolf Pro 7200/256M 12TB (벌크)', 'Seagate', 433000, 2132, NULL);
INSERT INTO hdds (module_id, interface_type, capacity, rpm, buffer_memory) VALUES (LAST_INSERT_ID(), 'SATA3', 12, 7200, 256);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@hdd, 'Seagate IronWolf Pro 7200/256M 14TB (병행수입)', 'Seagate', 502000, 2122, NULL);
INSERT INTO hdds (module_id, interface_type, capacity, rpm, buffer_memory) VALUES (LAST_INSERT_ID(), 'SATA3', 14, 7200, 256);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@hdd, 'Seagate IronWolf Pro 7200/256M 16TB (병행수입)', 'Seagate', 557000, 2448, NULL);
INSERT INTO hdds (module_id, interface_type, capacity, rpm, buffer_memory) VALUES (LAST_INSERT_ID(), 'SATA3', 16, 7200, 256);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@hdd, 'Seagate IronWolf Pro 7200/256M 16TB (벌크)', 'Seagate', 562000, 2448, NULL);
INSERT INTO hdds (module_id, interface_type, capacity, rpm, buffer_memory) VALUES (LAST_INSERT_ID(), 'SATA3', 16, 7200, 256);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@hdd, 'Seagate IronWolf Pro 7200/256M 18TB (벌크)', 'Seagate', 632000, 2568, NULL);
INSERT INTO hdds (module_id, interface_type, capacity, rpm, buffer_memory) VALUES (LAST_INSERT_ID(), 'SATA3', 18, 7200, 256);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@hdd, 'Seagate IronWolf Pro 7200/256M 20TB (병행수입)', 'Seagate', 676000, 2488, NULL);
INSERT INTO hdds (module_id, interface_type, capacity, rpm, buffer_memory) VALUES (LAST_INSERT_ID(), 'SATA3', 20, 7200, 256);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@hdd, 'Seagate IronWolf Pro 7200/256M 20TB (벌크)', 'Seagate', 686000, 2488, NULL);
INSERT INTO hdds (module_id, interface_type, capacity, rpm, buffer_memory) VALUES (LAST_INSERT_ID(), 'SATA3', 20, 7200, 256);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@hdd, 'Seagate IronWolf Pro 7200/512M 22TB (벌크)', 'Seagate', 718000, 2985, NULL);
INSERT INTO hdds (module_id, interface_type, capacity, rpm, buffer_memory) VALUES (LAST_INSERT_ID(), 'SATA3', 22, 7200, 512);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@hdd, 'Seagate IronWolf Pro 7200/512M 24TB (병행수입)', 'Seagate', 808000, 2997, NULL);
INSERT INTO hdds (module_id, interface_type, capacity, rpm, buffer_memory) VALUES (LAST_INSERT_ID(), 'SATA3', 24, 7200, 512);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@hdd, 'Seagate IronWolf Pro 7200/512M 24TB (벌크)', 'Seagate', 799000, 2997, NULL);
INSERT INTO hdds (module_id, interface_type, capacity, rpm, buffer_memory) VALUES (LAST_INSERT_ID(), 'SATA3', 24, 7200, 512);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@hdd, 'Seagate SkyHawk 5400/64M 1TB (병행수입)', 'Seagate', 79000, 933, NULL);
INSERT INTO hdds (module_id, interface_type, capacity, rpm, buffer_memory) VALUES (LAST_INSERT_ID(), 'SATA3', 1, 5400, 64);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@hdd, 'Seagate SkyHawk 5400/256M 2TB (병행수입)', 'Seagate', 124000, 1056, NULL);
INSERT INTO hdds (module_id, interface_type, capacity, rpm, buffer_memory) VALUES (LAST_INSERT_ID(), 'SATA3', 2, 5400, 256);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@hdd, 'Seagate SkyHawk 5400/256M 2TB (벌크)', 'Seagate', 117000, 1056, NULL);
INSERT INTO hdds (module_id, interface_type, capacity, rpm, buffer_memory) VALUES (LAST_INSERT_ID(), 'SATA3', 2, 5400, 256);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@hdd, 'Seagate SkyHawk 5400/256M 3TB (병행수입)', 'Seagate', 115000, 1162, NULL);
INSERT INTO hdds (module_id, interface_type, capacity, rpm, buffer_memory) VALUES (LAST_INSERT_ID(), 'SATA3', 3, 5400, 256);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@hdd, 'Seagate SkyHawk 5400/256M 4TB (병행수입)', 'Seagate', 143000, 1132, NULL);
INSERT INTO hdds (module_id, interface_type, capacity, rpm, buffer_memory) VALUES (LAST_INSERT_ID(), 'SATA3', 4, 5400, 256);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@hdd, 'Seagate SkyHawk 5400/256M 6TB (병행수입)', 'Seagate', 193000, 1234, NULL);
INSERT INTO hdds (module_id, interface_type, capacity, rpm, buffer_memory) VALUES (LAST_INSERT_ID(), 'SATA3', 6, 5400, 256);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@hdd, 'Seagate SkyHawk 5400/256M 6TB (벌크)', 'Seagate', 187000, 1234, NULL);
INSERT INTO hdds (module_id, interface_type, capacity, rpm, buffer_memory) VALUES (LAST_INSERT_ID(), 'SATA3', 6, 5400, 256);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@hdd, 'Seagate SkyHawk 5400/256M 8TB (병행수입)', 'Seagate', 247000, 1361, NULL);
INSERT INTO hdds (module_id, interface_type, capacity, rpm, buffer_memory) VALUES (LAST_INSERT_ID(), 'SATA3', 8, 5400, 256);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@hdd, 'Seagate SkyHawk 5400/256M 8TB (벌크)', 'Seagate', 237000, 1361, NULL);
INSERT INTO hdds (module_id, interface_type, capacity, rpm, buffer_memory) VALUES (LAST_INSERT_ID(), 'SATA3', 8, 5400, 256);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@hdd, 'Seagate SkyHawk AI 7200/256M 8TB (병행수입)', 'Seagate', 287000, 1747, NULL);
INSERT INTO hdds (module_id, interface_type, capacity, rpm, buffer_memory) VALUES (LAST_INSERT_ID(), 'SATA3', 8, 7200, 256);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@hdd, 'Seagate SkyHawk AI 7200/256M 8TB (벌크)', 'Seagate', 290000, 1747, NULL);
INSERT INTO hdds (module_id, interface_type, capacity, rpm, buffer_memory) VALUES (LAST_INSERT_ID(), 'SATA3', 8, 7200, 256);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@hdd, 'Seagate SkyHawk AI 7200/256M 10TB (병행수입)', 'Seagate', 361000, 1792, NULL);
INSERT INTO hdds (module_id, interface_type, capacity, rpm, buffer_memory) VALUES (LAST_INSERT_ID(), 'SATA3', 10, 7200, 256);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@hdd, 'Seagate SkyHawk AI 7200/256M 10TB (벌크)', 'Seagate', 338000, 1792, NULL);
INSERT INTO hdds (module_id, interface_type, capacity, rpm, buffer_memory) VALUES (LAST_INSERT_ID(), 'SATA3', 10, 7200, 256);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@hdd, 'Seagate SkyHawk AI 7200/256M 12TB (벌크)', 'Seagate', 399000, 2056, NULL);
INSERT INTO hdds (module_id, interface_type, capacity, rpm, buffer_memory) VALUES (LAST_INSERT_ID(), 'SATA3', 12, 7200, 256);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@hdd, 'Seagate SkyHawk AI 7200/256M 16TB (병행수입)', 'Seagate', 534000, 2452, NULL);
INSERT INTO hdds (module_id, interface_type, capacity, rpm, buffer_memory) VALUES (LAST_INSERT_ID(), 'SATA3', 16, 7200, 256);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@hdd, 'Seagate SkyHawk AI 7200/256M 20TB (병행수입)', 'Seagate', 660000, 2384, NULL);
INSERT INTO hdds (module_id, interface_type, capacity, rpm, buffer_memory) VALUES (LAST_INSERT_ID(), 'SATA3', 20, 7200, 256);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@hdd, 'Seagate SkyHawk AI 7200/512M 24TB (병행수입)', 'Seagate', 808000, 2927, NULL);
INSERT INTO hdds (module_id, interface_type, capacity, rpm, buffer_memory) VALUES (LAST_INSERT_ID(), 'SATA3', 24, 7200, 512);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@hdd, 'Seagate SkyHawk AI 7200/512M 24TB (벌크)', 'Seagate', 788000, 2927, NULL);
INSERT INTO hdds (module_id, interface_type, capacity, rpm, buffer_memory) VALUES (LAST_INSERT_ID(), 'SATA3', 24, 7200, 512);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@hdd, 'Seagate Exos X16 7200/256M 14TB (병행수입)', 'Seagate', 411000, 2035, NULL);
INSERT INTO hdds (module_id, interface_type, capacity, rpm, buffer_memory) VALUES (LAST_INSERT_ID(), 'SATA3', 14, 7200, 256);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@hdd, 'Seagate Exos X16 7200/256M 14TB (벌크)', 'Seagate', 398000, 2035, NULL);
INSERT INTO hdds (module_id, interface_type, capacity, rpm, buffer_memory) VALUES (LAST_INSERT_ID(), 'SATA3', 14, 7200, 256);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@hdd, 'Seagate Exos X16 7200/256M 16TB (병행수입)', 'Seagate', 465000, 2411, NULL);
INSERT INTO hdds (module_id, interface_type, capacity, rpm, buffer_memory) VALUES (LAST_INSERT_ID(), 'SATA3', 16, 7200, 256);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@hdd, 'Seagate Exos X16 7200/256M 16TB (벌크)', 'Seagate', 462000, 2411, NULL);
INSERT INTO hdds (module_id, interface_type, capacity, rpm, buffer_memory) VALUES (LAST_INSERT_ID(), 'SATA3', 16, 7200, 256);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@hdd, 'Seagate Exos X18 7200/256M 16TB (병행수입)', 'Seagate', 481000, 2376, NULL);
INSERT INTO hdds (module_id, interface_type, capacity, rpm, buffer_memory) VALUES (LAST_INSERT_ID(), 'SATA3', 16, 7200, 256);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@hdd, 'Seagate Exos X18 7200/256M 16TB (벌크)', 'Seagate', 463000, 2376, NULL);
INSERT INTO hdds (module_id, interface_type, capacity, rpm, buffer_memory) VALUES (LAST_INSERT_ID(), 'SATA3', 16, 7200, 256);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@hdd, 'Seagate Exos X18 7200/256M 18TB (병행수입)', 'Seagate', 518000, 2294, NULL);
INSERT INTO hdds (module_id, interface_type, capacity, rpm, buffer_memory) VALUES (LAST_INSERT_ID(), 'SATA3', 18, 7200, 256);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@hdd, 'Seagate Exos X18 7200/256M 18TB (벌크)', 'Seagate', 513000, 2294, NULL);
INSERT INTO hdds (module_id, interface_type, capacity, rpm, buffer_memory) VALUES (LAST_INSERT_ID(), 'SATA3', 18, 7200, 256);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@hdd, 'Seagate Exos X20 7200/256M 18TB (병행수입)', 'Seagate', 524000, 2599, NULL);
INSERT INTO hdds (module_id, interface_type, capacity, rpm, buffer_memory) VALUES (LAST_INSERT_ID(), 'SATA3', 18, 7200, 256);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@hdd, 'Seagate Exos X20 7200/256M 20TB (병행수입)', 'Seagate', 570000, 2348, NULL);
INSERT INTO hdds (module_id, interface_type, capacity, rpm, buffer_memory) VALUES (LAST_INSERT_ID(), 'SATA3', 20, 7200, 256);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@hdd, 'Seagate Exos X20 7200/256M 20TB (벌크)', 'Seagate', 583000, 2348, NULL);
INSERT INTO hdds (module_id, interface_type, capacity, rpm, buffer_memory) VALUES (LAST_INSERT_ID(), 'SATA3', 20, 7200, 256);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@hdd, 'Seagate Exos X24 7200/512M 20TB (벌크)', 'Seagate', 590000, 2363, NULL);
INSERT INTO hdds (module_id, interface_type, capacity, rpm, buffer_memory) VALUES (LAST_INSERT_ID(), 'SATA3', 20, 7200, 512);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@hdd, 'Seagate Exos X24 7200/512M 24TB (병행수입)', 'Seagate', 714000, 2716, NULL);
INSERT INTO hdds (module_id, interface_type, capacity, rpm, buffer_memory) VALUES (LAST_INSERT_ID(), 'SATA3', 24, 7200, 512);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@hdd, 'Toshiba N300 7200/256M 4TB (병행수입)', 'Toshiba', 152000, 1307, NULL);
INSERT INTO hdds (module_id, interface_type, capacity, rpm, buffer_memory) VALUES (LAST_INSERT_ID(), 'SATA3', 4, 7200, 256);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@hdd, 'Toshiba N300 7200/256M 4TB (벌크)', 'Toshiba', 145000, 1307, NULL);
INSERT INTO hdds (module_id, interface_type, capacity, rpm, buffer_memory) VALUES (LAST_INSERT_ID(), 'SATA3', 4, 7200, 256);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@hdd, 'Toshiba N300 7200/256M 6TB (병행수입)', 'Toshiba', 210000, 1503, NULL);
INSERT INTO hdds (module_id, interface_type, capacity, rpm, buffer_memory) VALUES (LAST_INSERT_ID(), 'SATA3', 6, 7200, 256);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@hdd, 'Toshiba N300 7200/256M 6TB (벌크)', 'Toshiba', 196000, 1503, NULL);
INSERT INTO hdds (module_id, interface_type, capacity, rpm, buffer_memory) VALUES (LAST_INSERT_ID(), 'SATA3', 6, 7200, 256);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@hdd, 'Toshiba N300 7200/256M 8TB (병행수입)', 'Toshiba', 262000, 1560, NULL);
INSERT INTO hdds (module_id, interface_type, capacity, rpm, buffer_memory) VALUES (LAST_INSERT_ID(), 'SATA3', 8, 7200, 256);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@hdd, 'Toshiba N300 7200/256M 10TB (병행수입)', 'Toshiba', 312000, 1990, NULL);
INSERT INTO hdds (module_id, interface_type, capacity, rpm, buffer_memory) VALUES (LAST_INSERT_ID(), 'SATA3', 10, 7200, 256);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@hdd, 'Toshiba N300 7200/256M 12TB (병행수입)', 'Toshiba', 382000, 2163, NULL);
INSERT INTO hdds (module_id, interface_type, capacity, rpm, buffer_memory) VALUES (LAST_INSERT_ID(), 'SATA3', 12, 7200, 256);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@hdd, 'Toshiba N300 7200/256M 14TB (벌크)', 'Toshiba', 421000, 2286, NULL);
INSERT INTO hdds (module_id, interface_type, capacity, rpm, buffer_memory) VALUES (LAST_INSERT_ID(), 'SATA3', 14, 7200, 256);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@hdd, 'Toshiba N300 7200/512M 16TB (병행수입)', 'Toshiba', 489000, 2339, NULL);
INSERT INTO hdds (module_id, interface_type, capacity, rpm, buffer_memory) VALUES (LAST_INSERT_ID(), 'SATA3', 16, 7200, 512);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@hdd, 'Toshiba N300 7200/512M 18TB (병행수입)', 'Toshiba', 560000, 2675, NULL);
INSERT INTO hdds (module_id, interface_type, capacity, rpm, buffer_memory) VALUES (LAST_INSERT_ID(), 'SATA3', 18, 7200, 512);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@hdd, 'Toshiba X300 7200/256M 4TB (병행수입)', 'Toshiba', 153000, 1357, NULL);
INSERT INTO hdds (module_id, interface_type, capacity, rpm, buffer_memory) VALUES (LAST_INSERT_ID(), 'SATA3', 4, 7200, 256);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@hdd, 'Toshiba X300 7200/256M 6TB (벌크)', 'Toshiba', 196000, 1605, NULL);
INSERT INTO hdds (module_id, interface_type, capacity, rpm, buffer_memory) VALUES (LAST_INSERT_ID(), 'SATA3', 6, 7200, 256);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@hdd, 'Toshiba X300 7200/256M 8TB (병행수입)', 'Toshiba', 256000, 1536, NULL);
INSERT INTO hdds (module_id, interface_type, capacity, rpm, buffer_memory) VALUES (LAST_INSERT_ID(), 'SATA3', 8, 7200, 256);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@hdd, 'Toshiba X300 7200/256M 8TB (벌크)', 'Toshiba', 261000, 1536, NULL);
INSERT INTO hdds (module_id, interface_type, capacity, rpm, buffer_memory) VALUES (LAST_INSERT_ID(), 'SATA3', 8, 7200, 256);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@hdd, 'Toshiba X300 7200/256M 10TB (병행수입)', 'Toshiba', 317000, 1712, NULL);
INSERT INTO hdds (module_id, interface_type, capacity, rpm, buffer_memory) VALUES (LAST_INSERT_ID(), 'SATA3', 10, 7200, 256);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@hdd, 'Toshiba X300 7200/256M 12TB (병행수입)', 'Toshiba', 383000, 2030, NULL);
INSERT INTO hdds (module_id, interface_type, capacity, rpm, buffer_memory) VALUES (LAST_INSERT_ID(), 'SATA3', 12, 7200, 256);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@hdd, 'Toshiba X300 7200/256M 14TB (병행수입)', 'Toshiba', 442000, 2017, NULL);
INSERT INTO hdds (module_id, interface_type, capacity, rpm, buffer_memory) VALUES (LAST_INSERT_ID(), 'SATA3', 14, 7200, 256);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@hdd, 'Toshiba X300 7200/512M 16TB (병행수입)', 'Toshiba', 502000, 2504, NULL);
INSERT INTO hdds (module_id, interface_type, capacity, rpm, buffer_memory) VALUES (LAST_INSERT_ID(), 'SATA3', 16, 7200, 512);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@hdd, 'Toshiba X300 7200/512M 16TB (벌크)', 'Toshiba', 470000, 2504, NULL);
INSERT INTO hdds (module_id, interface_type, capacity, rpm, buffer_memory) VALUES (LAST_INSERT_ID(), 'SATA3', 16, 7200, 512);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@hdd, 'Toshiba X300 7200/512M 18TB (병행수입)', 'Toshiba', 534000, 2269, NULL);
INSERT INTO hdds (module_id, interface_type, capacity, rpm, buffer_memory) VALUES (LAST_INSERT_ID(), 'SATA3', 18, 7200, 512);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@hdd, 'Toshiba X300 7200/512M 18TB (벌크)', 'Toshiba', 520000, 2269, NULL);
INSERT INTO hdds (module_id, interface_type, capacity, rpm, buffer_memory) VALUES (LAST_INSERT_ID(), 'SATA3', 18, 7200, 512);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@hdd, 'Toshiba MG10 7200/512M 20TB (병행수입)', 'Toshiba', 570000, 2486, NULL);
INSERT INTO hdds (module_id, interface_type, capacity, rpm, buffer_memory) VALUES (LAST_INSERT_ID(), 'SATA3', 20, 7200, 512);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@hdd, 'Toshiba MG10 7200/512M 20TB (벌크)', 'Toshiba', 566000, 2486, NULL);
INSERT INTO hdds (module_id, interface_type, capacity, rpm, buffer_memory) VALUES (LAST_INSERT_ID(), 'SATA3', 20, 7200, 512);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@hdd, 'Toshiba MG09 7200/512M 18TB (병행수입)', 'Toshiba', 515000, 2639, NULL);
INSERT INTO hdds (module_id, interface_type, capacity, rpm, buffer_memory) VALUES (LAST_INSERT_ID(), 'SATA3', 18, 7200, 512);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@hdd, 'Toshiba MG08 7200/512M 14TB (병행수입)', 'Toshiba', 416000, 2329, NULL);
INSERT INTO hdds (module_id, interface_type, capacity, rpm, buffer_memory) VALUES (LAST_INSERT_ID(), 'SATA3', 14, 7200, 512);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@hdd, 'Toshiba MG08 7200/512M 14TB (벌크)', 'Toshiba', 423000, 2329, NULL);
INSERT INTO hdds (module_id, interface_type, capacity, rpm, buffer_memory) VALUES (LAST_INSERT_ID(), 'SATA3', 14, 7200, 512);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@hdd, 'Toshiba MG08 7200/512M 16TB (병행수입)', 'Toshiba', 476000, 2451, NULL);
INSERT INTO hdds (module_id, interface_type, capacity, rpm, buffer_memory) VALUES (LAST_INSERT_ID(), 'SATA3', 16, 7200, 512);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@hdd, 'Toshiba MG08 7200/512M 16TB (벌크)', 'Toshiba', 461000, 2451, NULL);
INSERT INTO hdds (module_id, interface_type, capacity, rpm, buffer_memory) VALUES (LAST_INSERT_ID(), 'SATA3', 16, 7200, 512);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@hdd, 'Toshiba N300 Pro 7200/256M 4TB (병행수입)', 'Toshiba', 164000, 1268, NULL);
INSERT INTO hdds (module_id, interface_type, capacity, rpm, buffer_memory) VALUES (LAST_INSERT_ID(), 'SATA3', 4, 7200, 256);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@hdd, 'Toshiba N300 Pro 7200/256M 4TB (벌크)', 'Toshiba', 159000, 1268, NULL);
INSERT INTO hdds (module_id, interface_type, capacity, rpm, buffer_memory) VALUES (LAST_INSERT_ID(), 'SATA3', 4, 7200, 256);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@hdd, 'Toshiba N300 Pro 7200/256M 6TB (병행수입)', 'Toshiba', 218000, 1479, NULL);
INSERT INTO hdds (module_id, interface_type, capacity, rpm, buffer_memory) VALUES (LAST_INSERT_ID(), 'SATA3', 6, 7200, 256);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@hdd, 'Toshiba N300 Pro 7200/256M 6TB (벌크)', 'Toshiba', 213000, 1479, NULL);
INSERT INTO hdds (module_id, interface_type, capacity, rpm, buffer_memory) VALUES (LAST_INSERT_ID(), 'SATA3', 6, 7200, 256);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@hdd, 'Toshiba N300 Pro 7200/256M 8TB (병행수입)', 'Toshiba', 289000, 1840, NULL);
INSERT INTO hdds (module_id, interface_type, capacity, rpm, buffer_memory) VALUES (LAST_INSERT_ID(), 'SATA3', 8, 7200, 256);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@hdd, 'Toshiba N300 Pro 7200/256M 8TB (벌크)', 'Toshiba', 283000, 1840, NULL);
INSERT INTO hdds (module_id, interface_type, capacity, rpm, buffer_memory) VALUES (LAST_INSERT_ID(), 'SATA3', 8, 7200, 256);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@hdd, 'Toshiba N300 Pro 7200/256M 10TB (병행수입)', 'Toshiba', 352000, 1948, NULL);
INSERT INTO hdds (module_id, interface_type, capacity, rpm, buffer_memory) VALUES (LAST_INSERT_ID(), 'SATA3', 10, 7200, 256);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@hdd, 'Toshiba N300 Pro 7200/256M 10TB (벌크)', 'Toshiba', 347000, 1948, NULL);
INSERT INTO hdds (module_id, interface_type, capacity, rpm, buffer_memory) VALUES (LAST_INSERT_ID(), 'SATA3', 10, 7200, 256);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@hdd, 'Toshiba N300 Pro 7200/256M 12TB (벌크)', 'Toshiba', 407000, 2015, NULL);
INSERT INTO hdds (module_id, interface_type, capacity, rpm, buffer_memory) VALUES (LAST_INSERT_ID(), 'SATA3', 12, 7200, 256);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@hdd, 'WD Ultrastar DC HC550 7200/512M 16TB (병행수입)', 'Western Digital', 469000, 2264, NULL);
INSERT INTO hdds (module_id, interface_type, capacity, rpm, buffer_memory) VALUES (LAST_INSERT_ID(), 'SATA3', 16, 7200, 512);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@hdd, 'WD Ultrastar DC HC550 7200/512M 16TB (벌크)', 'Western Digital', 457000, 2264, NULL);
INSERT INTO hdds (module_id, interface_type, capacity, rpm, buffer_memory) VALUES (LAST_INSERT_ID(), 'SATA3', 16, 7200, 512);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@hdd, 'WD Ultrastar DC HC550 7200/512M 18TB (병행수입)', 'Western Digital', 544000, 2398, NULL);
INSERT INTO hdds (module_id, interface_type, capacity, rpm, buffer_memory) VALUES (LAST_INSERT_ID(), 'SATA3', 18, 7200, 512);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@hdd, 'WD Ultrastar DC HC550 7200/512M 18TB (벌크)', 'Western Digital', 505000, 2398, NULL);
INSERT INTO hdds (module_id, interface_type, capacity, rpm, buffer_memory) VALUES (LAST_INSERT_ID(), 'SATA3', 18, 7200, 512);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@hdd, 'WD Ultrastar DC HC560 7200/512M 20TB (병행수입)', 'Western Digital', 589000, 2785, NULL);
INSERT INTO hdds (module_id, interface_type, capacity, rpm, buffer_memory) VALUES (LAST_INSERT_ID(), 'SATA3', 20, 7200, 512);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@hdd, 'WD Ultrastar DC HC570 7200/512M 22TB (병행수입)', 'Western Digital', 623000, 2873, NULL);
INSERT INTO hdds (module_id, interface_type, capacity, rpm, buffer_memory) VALUES (LAST_INSERT_ID(), 'SATA3', 22, 7200, 512);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@hdd, 'WD Ultrastar DC HC570 7200/512M 22TB (벌크)', 'Western Digital', 630000, 2873, NULL);
INSERT INTO hdds (module_id, interface_type, capacity, rpm, buffer_memory) VALUES (LAST_INSERT_ID(), 'SATA3', 22, 7200, 512);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@hdd, 'WD Ultrastar DC HC580 7200/512M 24TB (병행수입)', 'Western Digital', 711000, 2669, NULL);
INSERT INTO hdds (module_id, interface_type, capacity, rpm, buffer_memory) VALUES (LAST_INSERT_ID(), 'SATA3', 24, 7200, 512);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@hdd, 'WD Ultrastar DC HC580 7200/512M 24TB (벌크)', 'Western Digital', 697000, 2669, NULL);
INSERT INTO hdds (module_id, interface_type, capacity, rpm, buffer_memory) VALUES (LAST_INSERT_ID(), 'SATA3', 24, 7200, 512);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@hdd, 'Seagate Exos 7E10 7200/256M 2TB (벌크)', 'Seagate', 121000, 1207, NULL);
INSERT INTO hdds (module_id, interface_type, capacity, rpm, buffer_memory) VALUES (LAST_INSERT_ID(), 'SATA3', 2, 7200, 256);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@hdd, 'Seagate Exos 7E10 7200/256M 4TB (병행수입)', 'Seagate', 146000, 1409, NULL);
INSERT INTO hdds (module_id, interface_type, capacity, rpm, buffer_memory) VALUES (LAST_INSERT_ID(), 'SATA3', 4, 7200, 256);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@hdd, 'Seagate Exos 7E10 7200/256M 4TB (벌크)', 'Seagate', 146000, 1409, NULL);
INSERT INTO hdds (module_id, interface_type, capacity, rpm, buffer_memory) VALUES (LAST_INSERT_ID(), 'SATA3', 4, 7200, 256);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@hdd, 'Seagate Exos 7E10 7200/256M 6TB (병행수입)', 'Seagate', 194000, 1490, NULL);
INSERT INTO hdds (module_id, interface_type, capacity, rpm, buffer_memory) VALUES (LAST_INSERT_ID(), 'SATA3', 6, 7200, 256);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@hdd, 'Seagate Exos 7E10 7200/256M 6TB (벌크)', 'Seagate', 200000, 1490, NULL);
INSERT INTO hdds (module_id, interface_type, capacity, rpm, buffer_memory) VALUES (LAST_INSERT_ID(), 'SATA3', 6, 7200, 256);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@hdd, 'Seagate Exos 7E10 7200/256M 8TB (병행수입)', 'Seagate', 248000, 1826, NULL);
INSERT INTO hdds (module_id, interface_type, capacity, rpm, buffer_memory) VALUES (LAST_INSERT_ID(), 'SATA3', 8, 7200, 256);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@hdd, 'Seagate Exos 7E10 7200/256M 8TB (벌크)', 'Seagate', 244000, 1826, NULL);
INSERT INTO hdds (module_id, interface_type, capacity, rpm, buffer_memory) VALUES (LAST_INSERT_ID(), 'SATA3', 8, 7200, 256);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@hdd, 'Seagate Exos 7E10 7200/256M 10TB (병행수입)', 'Seagate', 307000, 1824, NULL);
INSERT INTO hdds (module_id, interface_type, capacity, rpm, buffer_memory) VALUES (LAST_INSERT_ID(), 'SATA3', 10, 7200, 256);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@hdd, 'Seagate Exos 7E10 7200/256M 10TB (벌크)', 'Seagate', 298000, 1824, NULL);
INSERT INTO hdds (module_id, interface_type, capacity, rpm, buffer_memory) VALUES (LAST_INSERT_ID(), 'SATA3', 10, 7200, 256);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@hdd, 'Seagate Exos X18 7200/256M 10TB (병행수입)', 'Seagate', 311000, 1754, NULL);
INSERT INTO hdds (module_id, interface_type, capacity, rpm, buffer_memory) VALUES (LAST_INSERT_ID(), 'SATA3', 10, 7200, 256);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@hdd, 'Seagate Exos X18 7200/256M 12TB (벌크)', 'Seagate', 365000, 2145, NULL);
INSERT INTO hdds (module_id, interface_type, capacity, rpm, buffer_memory) VALUES (LAST_INSERT_ID(), 'SATA3', 12, 7200, 256);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@hdd, 'Seagate Exos X18 7200/256M 14TB (벌크)', 'Seagate', 402000, 2337, NULL);
INSERT INTO hdds (module_id, interface_type, capacity, rpm, buffer_memory) VALUES (LAST_INSERT_ID(), 'SATA3', 14, 7200, 256);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@hdd, 'Toshiba MG07 7200/256M 12TB (병행수입)', 'Toshiba', 351000, 1842, NULL);
INSERT INTO hdds (module_id, interface_type, capacity, rpm, buffer_memory) VALUES (LAST_INSERT_ID(), 'SATA3', 12, 7200, 256);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@hdd, 'Toshiba MG07 7200/256M 14TB (병행수입)', 'Toshiba', 393000, 2329, NULL);
INSERT INTO hdds (module_id, interface_type, capacity, rpm, buffer_memory) VALUES (LAST_INSERT_ID(), 'SATA3', 14, 7200, 256);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@hdd, 'Toshiba MG07 7200/256M 14TB (벌크)', 'Toshiba', 386000, 2329, NULL);
INSERT INTO hdds (module_id, interface_type, capacity, rpm, buffer_memory) VALUES (LAST_INSERT_ID(), 'SATA3', 14, 7200, 256);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@hdd, 'Toshiba MG11 7200/512M 22TB (벌크)', 'Toshiba', 649000, 2719, NULL);
INSERT INTO hdds (module_id, interface_type, capacity, rpm, buffer_memory) VALUES (LAST_INSERT_ID(), 'SATA3', 22, 7200, 512);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@hdd, 'Toshiba MG11 7200/512M 24TB (병행수입)', 'Toshiba', 720000, 3018, NULL);
INSERT INTO hdds (module_id, interface_type, capacity, rpm, buffer_memory) VALUES (LAST_INSERT_ID(), 'SATA3', 24, 7200, 512);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@hdd, 'Toshiba S300 5400/64M 1TB (병행수입)', 'Toshiba', 77000, 914, NULL);
INSERT INTO hdds (module_id, interface_type, capacity, rpm, buffer_memory) VALUES (LAST_INSERT_ID(), 'SATA3', 1, 5400, 64);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@hdd, 'Toshiba S300 5400/64M 1TB (벌크)', 'Toshiba', 77000, 914, NULL);
INSERT INTO hdds (module_id, interface_type, capacity, rpm, buffer_memory) VALUES (LAST_INSERT_ID(), 'SATA3', 1, 5400, 64);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@hdd, 'Toshiba S300 5400/128M 2TB (병행수입)', 'Toshiba', 119000, 1112, NULL);
INSERT INTO hdds (module_id, interface_type, capacity, rpm, buffer_memory) VALUES (LAST_INSERT_ID(), 'SATA3', 2, 5400, 128);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@hdd, 'Toshiba S300 5400/128M 2TB (벌크)', 'Toshiba', 117000, 1112, NULL);
INSERT INTO hdds (module_id, interface_type, capacity, rpm, buffer_memory) VALUES (LAST_INSERT_ID(), 'SATA3', 2, 5400, 128);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@hdd, 'Toshiba S300 5400/128M 4TB (병행수입)', 'Toshiba', 146000, 1163, NULL);
INSERT INTO hdds (module_id, interface_type, capacity, rpm, buffer_memory) VALUES (LAST_INSERT_ID(), 'SATA3', 4, 5400, 128);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@hdd, 'Toshiba S300 5400/128M 4TB (벌크)', 'Toshiba', 135000, 1163, NULL);
INSERT INTO hdds (module_id, interface_type, capacity, rpm, buffer_memory) VALUES (LAST_INSERT_ID(), 'SATA3', 4, 5400, 128);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@hdd, 'Toshiba S300 5400/256M 6TB (병행수입)', 'Toshiba', 196000, 1439, NULL);
INSERT INTO hdds (module_id, interface_type, capacity, rpm, buffer_memory) VALUES (LAST_INSERT_ID(), 'SATA3', 6, 5400, 256);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@hdd, 'Toshiba S300 5400/256M 6TB (벌크)', 'Toshiba', 196000, 1439, NULL);
INSERT INTO hdds (module_id, interface_type, capacity, rpm, buffer_memory) VALUES (LAST_INSERT_ID(), 'SATA3', 6, 5400, 256);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@hdd, 'Toshiba S300 7200/256M 8TB (병행수입)', 'Toshiba', 253000, 1797, NULL);
INSERT INTO hdds (module_id, interface_type, capacity, rpm, buffer_memory) VALUES (LAST_INSERT_ID(), 'SATA3', 8, 7200, 256);

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@hdd, 'Toshiba S300 7200/256M 8TB (벌크)', 'Toshiba', 244000, 1797, NULL);
INSERT INTO hdds (module_id, interface_type, capacity, rpm, buffer_memory) VALUES (LAST_INSERT_ID(), 'SATA3', 8, 7200, 256);


-- MONITOR — 판매 변형
INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@monitor, 'MSI G2412F 화이트', 'MSI', 141000, 373, NULL);
INSERT INTO monitors (module_id, screen_size, resolution, panel_type, refresh_rate, aspect_ratio) VALUES (LAST_INSERT_ID(), 23.8, 'FHD (1920x1080)', 'IPS', 180, '16:9');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@monitor, 'MSI G2412F (높낮이 조절)', 'MSI', 147000, 373, NULL);
INSERT INTO monitors (module_id, screen_size, resolution, panel_type, refresh_rate, aspect_ratio) VALUES (LAST_INSERT_ID(), 23.8, 'FHD (1920x1080)', 'IPS', 180, '16:9');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@monitor, 'LG전자 울트라기어 27GR75Q 화이트', 'LG전자', 374000, 608, NULL);
INSERT INTO monitors (module_id, screen_size, resolution, panel_type, refresh_rate, aspect_ratio) VALUES (LAST_INSERT_ID(), 27.0, 'QHD (2560x1440)', 'IPS', 165, '16:9');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@monitor, 'DELL S2722QC 화이트', 'DELL', 465000, 498, NULL);
INSERT INTO monitors (module_id, screen_size, resolution, panel_type, refresh_rate, aspect_ratio) VALUES (LAST_INSERT_ID(), 27.0, '4K UHD (3840x2160)', 'IPS', 60, '16:9');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@monitor, '삼성전자 오디세이 G5 S32CG510 화이트', '삼성전자', 353000, 608, NULL);
INSERT INTO monitors (module_id, screen_size, resolution, panel_type, refresh_rate, aspect_ratio) VALUES (LAST_INSERT_ID(), 32.0, 'QHD (2560x1440)', 'VA', 165, '16:9');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@monitor, '삼성전자 오디세이 OLED G8 G80SD 화이트', '삼성전자', 1428000, 1991, NULL);
INSERT INTO monitors (module_id, screen_size, resolution, panel_type, refresh_rate, aspect_ratio) VALUES (LAST_INSERT_ID(), 32.0, '4K UHD (3840x2160)', 'OLED', 240, '16:9');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@monitor, '삼성전자 오디세이 OLED G8 G80SD (높낮이 조절)', '삼성전자', 1443000, 1991, NULL);
INSERT INTO monitors (module_id, screen_size, resolution, panel_type, refresh_rate, aspect_ratio) VALUES (LAST_INSERT_ID(), 32.0, '4K UHD (3840x2160)', 'OLED', 240, '16:9');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@monitor, 'LG전자 울트라와이드 34WQ75C 화이트', 'LG전자', 558000, 297, NULL);
INSERT INTO monitors (module_id, screen_size, resolution, panel_type, refresh_rate, aspect_ratio) VALUES (LAST_INSERT_ID(), 34.0, 'WQHD (3440x1440)', 'IPS', 60, '21:9');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@monitor, 'LG전자 울트라와이드 34WQ75C (높낮이 조절)', 'LG전자', 570000, 297, NULL);
INSERT INTO monitors (module_id, screen_size, resolution, panel_type, refresh_rate, aspect_ratio) VALUES (LAST_INSERT_ID(), 34.0, 'WQHD (3440x1440)', 'IPS', 60, '21:9');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@monitor, '삼성전자 오디세이 G3 24인치 FHD VA 180Hz (높낮이 조절)', '삼성전자', 381000, 373, NULL);
INSERT INTO monitors (module_id, screen_size, resolution, panel_type, refresh_rate, aspect_ratio) VALUES (LAST_INSERT_ID(), 24.0, 'FHD (1920x1080)', 'VA', 180, '16:9');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@monitor, '삼성전자 오디세이 G3 27인치 FHD VA 180Hz 무결점', '삼성전자', 363000, 373, NULL);
INSERT INTO monitors (module_id, screen_size, resolution, panel_type, refresh_rate, aspect_ratio) VALUES (LAST_INSERT_ID(), 27.0, 'FHD (1920x1080)', 'VA', 180, '16:9');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@monitor, '삼성전자 오디세이 G5 27인치 QHD VA 165Hz 무결점', '삼성전자', 444000, 608, NULL);
INSERT INTO monitors (module_id, screen_size, resolution, panel_type, refresh_rate, aspect_ratio) VALUES (LAST_INSERT_ID(), 27.0, 'QHD (2560x1440)', 'VA', 165, '16:9');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@monitor, '삼성전자 오디세이 G5 27인치 QHD IPS 180Hz (높낮이 조절)', '삼성전자', 513000, 664, NULL);
INSERT INTO monitors (module_id, screen_size, resolution, panel_type, refresh_rate, aspect_ratio) VALUES (LAST_INSERT_ID(), 27.0, 'QHD (2560x1440)', 'IPS', 180, '16:9');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@monitor, '삼성전자 오디세이 G5 32인치 QHD VA 180Hz 화이트', '삼성전자', 475000, 664, NULL);
INSERT INTO monitors (module_id, screen_size, resolution, panel_type, refresh_rate, aspect_ratio) VALUES (LAST_INSERT_ID(), 32.0, 'QHD (2560x1440)', 'VA', 180, '16:9');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@monitor, '삼성전자 오디세이 G5 34인치 WQHD VA 165Hz 무결점', '삼성전자', 530000, 817, NULL);
INSERT INTO monitors (module_id, screen_size, resolution, panel_type, refresh_rate, aspect_ratio) VALUES (LAST_INSERT_ID(), 34.0, 'WQHD (3440x1440)', 'VA', 165, '21:9');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@monitor, '삼성전자 오디세이 G6 27인치 QHD IPS 240Hz 무결점', '삼성전자', 571000, 885, NULL);
INSERT INTO monitors (module_id, screen_size, resolution, panel_type, refresh_rate, aspect_ratio) VALUES (LAST_INSERT_ID(), 27.0, 'QHD (2560x1440)', 'IPS', 240, '16:9');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@monitor, '삼성전자 오디세이 G6 32인치 QHD VA 240Hz 무결점', '삼성전자', 583000, 885, NULL);
INSERT INTO monitors (module_id, screen_size, resolution, panel_type, refresh_rate, aspect_ratio) VALUES (LAST_INSERT_ID(), 32.0, 'QHD (2560x1440)', 'VA', 240, '16:9');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@monitor, '삼성전자 오디세이 G7 28인치 4K IPS 144Hz 화이트', '삼성전자', 707000, 1194, NULL);
INSERT INTO monitors (module_id, screen_size, resolution, panel_type, refresh_rate, aspect_ratio) VALUES (LAST_INSERT_ID(), 28.0, '4K UHD (3840x2160)', 'IPS', 144, '16:9');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@monitor, '삼성전자 오디세이 G7 28인치 4K IPS 144Hz (높낮이 조절)', '삼성전자', 711000, 1194, NULL);
INSERT INTO monitors (module_id, screen_size, resolution, panel_type, refresh_rate, aspect_ratio) VALUES (LAST_INSERT_ID(), 28.0, '4K UHD (3840x2160)', 'IPS', 144, '16:9');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@monitor, '삼성전자 오디세이 G7 32인치 4K IPS 144Hz 무결점', '삼성전자', 795000, 1194, NULL);
INSERT INTO monitors (module_id, screen_size, resolution, panel_type, refresh_rate, aspect_ratio) VALUES (LAST_INSERT_ID(), 32.0, '4K UHD (3840x2160)', 'IPS', 144, '16:9');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@monitor, '삼성전자 오디세이 G7 32인치 4K IPS 144Hz 화이트', '삼성전자', 782000, 1194, NULL);
INSERT INTO monitors (module_id, screen_size, resolution, panel_type, refresh_rate, aspect_ratio) VALUES (LAST_INSERT_ID(), 32.0, '4K UHD (3840x2160)', 'IPS', 144, '16:9');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@monitor, '삼성전자 오디세이 G7 32인치 4K IPS 144Hz (높낮이 조절)', '삼성전자', 814000, 1194, NULL);
INSERT INTO monitors (module_id, screen_size, resolution, panel_type, refresh_rate, aspect_ratio) VALUES (LAST_INSERT_ID(), 32.0, '4K UHD (3840x2160)', 'IPS', 144, '16:9');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@monitor, '삼성전자 오디세이 OLED G6 27인치 QHD OLED 360Hz 무결점', '삼성전자', 1646000, 1327, NULL);
INSERT INTO monitors (module_id, screen_size, resolution, panel_type, refresh_rate, aspect_ratio) VALUES (LAST_INSERT_ID(), 27.0, 'QHD (2560x1440)', 'OLED', 360, '16:9');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@monitor, '삼성전자 오디세이 OLED G6 27인치 QHD OLED 500Hz 무결점', '삼성전자', 2016000, 1843, NULL);
INSERT INTO monitors (module_id, screen_size, resolution, panel_type, refresh_rate, aspect_ratio) VALUES (LAST_INSERT_ID(), 27.0, 'QHD (2560x1440)', 'OLED', 500, '16:9');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@monitor, '삼성전자 오디세이 OLED G8 27인치 4K OLED 240Hz 화이트', '삼성전자', 1893000, 1991, NULL);
INSERT INTO monitors (module_id, screen_size, resolution, panel_type, refresh_rate, aspect_ratio) VALUES (LAST_INSERT_ID(), 27.0, '4K UHD (3840x2160)', 'OLED', 240, '16:9');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@monitor, '삼성전자 오디세이 OLED G8 27인치 4K OLED 240Hz (높낮이 조절)', '삼성전자', 1947000, 1991, NULL);
INSERT INTO monitors (module_id, screen_size, resolution, panel_type, refresh_rate, aspect_ratio) VALUES (LAST_INSERT_ID(), 27.0, '4K UHD (3840x2160)', 'OLED', 240, '16:9');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@monitor, '삼성전자 오디세이 OLED G8 34인치 WQHD OLED 175Hz (높낮이 조절)', '삼성전자', 1549000, 867, NULL);
INSERT INTO monitors (module_id, screen_size, resolution, panel_type, refresh_rate, aspect_ratio) VALUES (LAST_INSERT_ID(), 34.0, 'WQHD (3440x1440)', 'OLED', 175, '21:9');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@monitor, '삼성전자 오디세이 OLED G9 49인치 DQHD OLED 240Hz 무결점', '삼성전자', 2184000, 1769, NULL);
INSERT INTO monitors (module_id, screen_size, resolution, panel_type, refresh_rate, aspect_ratio) VALUES (LAST_INSERT_ID(), 49.0, 'DQHD (5120x1440)', 'OLED', 240, '32:9');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@monitor, '삼성전자 오디세이 OLED G9 49인치 DQHD OLED 240Hz 화이트', '삼성전자', 2191000, 1769, NULL);
INSERT INTO monitors (module_id, screen_size, resolution, panel_type, refresh_rate, aspect_ratio) VALUES (LAST_INSERT_ID(), 49.0, 'DQHD (5120x1440)', 'OLED', 240, '32:9');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@monitor, '삼성전자 오디세이 OLED G9 49인치 DQHD OLED 240Hz (높낮이 조절)', '삼성전자', 2235000, 1769, NULL);
INSERT INTO monitors (module_id, screen_size, resolution, panel_type, refresh_rate, aspect_ratio) VALUES (LAST_INSERT_ID(), 49.0, 'DQHD (5120x1440)', 'OLED', 240, '32:9');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@monitor, '삼성전자 뷰피니티 S6 27인치 QHD IPS 100Hz 화이트', '삼성전자', 376000, 369, NULL);
INSERT INTO monitors (module_id, screen_size, resolution, panel_type, refresh_rate, aspect_ratio) VALUES (LAST_INSERT_ID(), 27.0, 'QHD (2560x1440)', 'IPS', 100, '16:9');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@monitor, '삼성전자 뷰피니티 S6 27인치 QHD IPS 100Hz (높낮이 조절)', '삼성전자', 385000, 369, NULL);
INSERT INTO monitors (module_id, screen_size, resolution, panel_type, refresh_rate, aspect_ratio) VALUES (LAST_INSERT_ID(), 27.0, 'QHD (2560x1440)', 'IPS', 100, '16:9');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@monitor, '삼성전자 뷰피니티 S6 32인치 4K VA 60Hz 화이트', '삼성전자', 581000, 498, NULL);
INSERT INTO monitors (module_id, screen_size, resolution, panel_type, refresh_rate, aspect_ratio) VALUES (LAST_INSERT_ID(), 32.0, '4K UHD (3840x2160)', 'VA', 60, '16:9');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@monitor, '삼성전자 스마트모니터 M7 32인치 4K VA 60Hz 무결점', '삼성전자', 642000, 498, NULL);
INSERT INTO monitors (module_id, screen_size, resolution, panel_type, refresh_rate, aspect_ratio) VALUES (LAST_INSERT_ID(), 32.0, '4K UHD (3840x2160)', 'VA', 60, '16:9');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@monitor, '삼성전자 스마트모니터 M7 43인치 4K VA 60Hz (높낮이 조절)', '삼성전자', 668000, 498, NULL);
INSERT INTO monitors (module_id, screen_size, resolution, panel_type, refresh_rate, aspect_ratio) VALUES (LAST_INSERT_ID(), 43.0, '4K UHD (3840x2160)', 'VA', 60, '16:9');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@monitor, '삼성전자 에센셜 S3 24인치 FHD IPS 100Hz 무결점', '삼성전자', 270000, 207, NULL);
INSERT INTO monitors (module_id, screen_size, resolution, panel_type, refresh_rate, aspect_ratio) VALUES (LAST_INSERT_ID(), 24.0, 'FHD (1920x1080)', 'IPS', 100, '16:9');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@monitor, '삼성전자 에센셜 S3 24인치 FHD IPS 100Hz (높낮이 조절)', '삼성전자', 278000, 207, NULL);
INSERT INTO monitors (module_id, screen_size, resolution, panel_type, refresh_rate, aspect_ratio) VALUES (LAST_INSERT_ID(), 24.0, 'FHD (1920x1080)', 'IPS', 100, '16:9');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@monitor, '삼성전자 에센셜 S3 27인치 FHD IPS 100Hz 화이트', '삼성전자', 264000, 207, NULL);
INSERT INTO monitors (module_id, screen_size, resolution, panel_type, refresh_rate, aspect_ratio) VALUES (LAST_INSERT_ID(), 27.0, 'FHD (1920x1080)', 'IPS', 100, '16:9');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@monitor, 'LG전자 울트라기어 24인치 FHD IPS 180Hz 화이트', 'LG전자', 389000, 373, NULL);
INSERT INTO monitors (module_id, screen_size, resolution, panel_type, refresh_rate, aspect_ratio) VALUES (LAST_INSERT_ID(), 24.0, 'FHD (1920x1080)', 'IPS', 180, '16:9');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@monitor, 'LG전자 울트라기어 27인치 FHD IPS 180Hz 무결점', 'LG전자', 407000, 373, NULL);
INSERT INTO monitors (module_id, screen_size, resolution, panel_type, refresh_rate, aspect_ratio) VALUES (LAST_INSERT_ID(), 27.0, 'FHD (1920x1080)', 'IPS', 180, '16:9');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@monitor, 'LG전자 울트라기어 27인치 FHD IPS 180Hz (높낮이 조절)', 'LG전자', 413000, 373, NULL);
INSERT INTO monitors (module_id, screen_size, resolution, panel_type, refresh_rate, aspect_ratio) VALUES (LAST_INSERT_ID(), 27.0, 'FHD (1920x1080)', 'IPS', 180, '16:9');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@monitor, 'LG전자 울트라기어 27인치 QHD IPS 180Hz 무결점', 'LG전자', 498000, 664, NULL);
INSERT INTO monitors (module_id, screen_size, resolution, panel_type, refresh_rate, aspect_ratio) VALUES (LAST_INSERT_ID(), 27.0, 'QHD (2560x1440)', 'IPS', 180, '16:9');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@monitor, 'LG전자 울트라기어 27인치 QHD IPS 180Hz 화이트', 'LG전자', 487000, 664, NULL);
INSERT INTO monitors (module_id, screen_size, resolution, panel_type, refresh_rate, aspect_ratio) VALUES (LAST_INSERT_ID(), 27.0, 'QHD (2560x1440)', 'IPS', 180, '16:9');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@monitor, 'LG전자 울트라기어 27인치 QHD IPS 240Hz 화이트', 'LG전자', 531000, 885, NULL);
INSERT INTO monitors (module_id, screen_size, resolution, panel_type, refresh_rate, aspect_ratio) VALUES (LAST_INSERT_ID(), 27.0, 'QHD (2560x1440)', 'IPS', 240, '16:9');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@monitor, 'LG전자 울트라기어 32인치 QHD IPS 165Hz 무결점', 'LG전자', 469000, 608, NULL);
INSERT INTO monitors (module_id, screen_size, resolution, panel_type, refresh_rate, aspect_ratio) VALUES (LAST_INSERT_ID(), 32.0, 'QHD (2560x1440)', 'IPS', 165, '16:9');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@monitor, 'LG전자 울트라기어 32인치 QHD IPS 165Hz (높낮이 조절)', 'LG전자', 473000, 608, NULL);
INSERT INTO monitors (module_id, screen_size, resolution, panel_type, refresh_rate, aspect_ratio) VALUES (LAST_INSERT_ID(), 32.0, 'QHD (2560x1440)', 'IPS', 165, '16:9');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@monitor, 'LG전자 울트라기어 32인치 4K IPS 144Hz 무결점', 'LG전자', 683000, 1194, NULL);
INSERT INTO monitors (module_id, screen_size, resolution, panel_type, refresh_rate, aspect_ratio) VALUES (LAST_INSERT_ID(), 32.0, '4K UHD (3840x2160)', 'IPS', 144, '16:9');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@monitor, 'LG전자 울트라기어 32인치 4K IPS 144Hz 화이트', 'LG전자', 668000, 1194, NULL);
INSERT INTO monitors (module_id, screen_size, resolution, panel_type, refresh_rate, aspect_ratio) VALUES (LAST_INSERT_ID(), 32.0, '4K UHD (3840x2160)', 'IPS', 144, '16:9');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@monitor, 'LG전자 울트라기어 OLED 27인치 QHD OLED 240Hz 무결점', 'LG전자', 1432000, 885, NULL);
INSERT INTO monitors (module_id, screen_size, resolution, panel_type, refresh_rate, aspect_ratio) VALUES (LAST_INSERT_ID(), 27.0, 'QHD (2560x1440)', 'OLED', 240, '16:9');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@monitor, 'LG전자 울트라기어 OLED 27인치 QHD OLED 240Hz 화이트', 'LG전자', 1413000, 885, NULL);
INSERT INTO monitors (module_id, screen_size, resolution, panel_type, refresh_rate, aspect_ratio) VALUES (LAST_INSERT_ID(), 27.0, 'QHD (2560x1440)', 'OLED', 240, '16:9');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@monitor, 'LG전자 울트라기어 OLED 27인치 QHD OLED 480Hz 화이트', 'LG전자', 1936000, 1769, NULL);
INSERT INTO monitors (module_id, screen_size, resolution, panel_type, refresh_rate, aspect_ratio) VALUES (LAST_INSERT_ID(), 27.0, 'QHD (2560x1440)', 'OLED', 480, '16:9');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@monitor, 'LG전자 울트라기어 OLED 27인치 QHD OLED 480Hz (높낮이 조절)', 'LG전자', 1964000, 1769, NULL);
INSERT INTO monitors (module_id, screen_size, resolution, panel_type, refresh_rate, aspect_ratio) VALUES (LAST_INSERT_ID(), 27.0, 'QHD (2560x1440)', 'OLED', 480, '16:9');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@monitor, 'LG전자 울트라기어 OLED 32인치 4K OLED 240Hz 화이트', 'LG전자', 2045000, 1991, NULL);
INSERT INTO monitors (module_id, screen_size, resolution, panel_type, refresh_rate, aspect_ratio) VALUES (LAST_INSERT_ID(), 32.0, '4K UHD (3840x2160)', 'OLED', 240, '16:9');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@monitor, 'LG전자 울트라기어 OLED 45인치 WQHD OLED 240Hz (높낮이 조절)', 'LG전자', 1806000, 1189, NULL);
INSERT INTO monitors (module_id, screen_size, resolution, panel_type, refresh_rate, aspect_ratio) VALUES (LAST_INSERT_ID(), 45.0, 'WQHD (3440x1440)', 'OLED', 240, '21:9');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@monitor, 'LG전자 울트라파인 27인치 4K IPS 60Hz 무결점', 'LG전자', 624000, 498, NULL);
INSERT INTO monitors (module_id, screen_size, resolution, panel_type, refresh_rate, aspect_ratio) VALUES (LAST_INSERT_ID(), 27.0, '4K UHD (3840x2160)', 'IPS', 60, '16:9');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@monitor, 'LG전자 울트라파인 27인치 4K IPS 60Hz 화이트', 'LG전자', 618000, 498, NULL);
INSERT INTO monitors (module_id, screen_size, resolution, panel_type, refresh_rate, aspect_ratio) VALUES (LAST_INSERT_ID(), 27.0, '4K UHD (3840x2160)', 'IPS', 60, '16:9');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@monitor, 'LG전자 울트라파인 32인치 4K IPS 60Hz (높낮이 조절)', 'LG전자', 627000, 498, NULL);
INSERT INTO monitors (module_id, screen_size, resolution, panel_type, refresh_rate, aspect_ratio) VALUES (LAST_INSERT_ID(), 32.0, '4K UHD (3840x2160)', 'IPS', 60, '16:9');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@monitor, 'LG전자 울트라와이드 29인치 WFHD IPS 100Hz 무결점', 'LG전자', 358000, 276, NULL);
INSERT INTO monitors (module_id, screen_size, resolution, panel_type, refresh_rate, aspect_ratio) VALUES (LAST_INSERT_ID(), 29.0, 'WFHD (2560x1080)', 'IPS', 100, '21:9');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@monitor, 'LG전자 울트라와이드 29인치 WFHD IPS 100Hz (높낮이 조절)', 'LG전자', 368000, 276, NULL);
INSERT INTO monitors (module_id, screen_size, resolution, panel_type, refresh_rate, aspect_ratio) VALUES (LAST_INSERT_ID(), 29.0, 'WFHD (2560x1080)', 'IPS', 100, '21:9');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@monitor, 'LG전자 울트라와이드 34인치 WFHD IPS 100Hz 화이트', 'LG전자', 388000, 276, NULL);
INSERT INTO monitors (module_id, screen_size, resolution, panel_type, refresh_rate, aspect_ratio) VALUES (LAST_INSERT_ID(), 34.0, 'WFHD (2560x1080)', 'IPS', 100, '21:9');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@monitor, 'LG전자 울트라와이드 34인치 WQHD IPS 160Hz (높낮이 조절)', 'LG전자', 552000, 793, NULL);
INSERT INTO monitors (module_id, screen_size, resolution, panel_type, refresh_rate, aspect_ratio) VALUES (LAST_INSERT_ID(), 34.0, 'WQHD (3440x1440)', 'IPS', 160, '21:9');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@monitor, 'LG전자 울트라와이드 38인치 WQHD IPS 144Hz 무결점', 'LG전자', 526000, 713, NULL);
INSERT INTO monitors (module_id, screen_size, resolution, panel_type, refresh_rate, aspect_ratio) VALUES (LAST_INSERT_ID(), 38.0, 'WQHD (3440x1440)', 'IPS', 144, '21:9');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@monitor, 'LG전자 울트라와이드 38인치 WQHD IPS 144Hz 화이트', 'LG전자', 525000, 713, NULL);
INSERT INTO monitors (module_id, screen_size, resolution, panel_type, refresh_rate, aspect_ratio) VALUES (LAST_INSERT_ID(), 38.0, 'WQHD (3440x1440)', 'IPS', 144, '21:9');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@monitor, 'LG전자 울트라와이드 38인치 WQHD IPS 144Hz (높낮이 조절)', 'LG전자', 529000, 713, NULL);
INSERT INTO monitors (module_id, screen_size, resolution, panel_type, refresh_rate, aspect_ratio) VALUES (LAST_INSERT_ID(), 38.0, 'WQHD (3440x1440)', 'IPS', 144, '21:9');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@monitor, 'LG전자 모니터 24인치 FHD IPS 100Hz 무결점', 'LG전자', 251000, 207, NULL);
INSERT INTO monitors (module_id, screen_size, resolution, panel_type, refresh_rate, aspect_ratio) VALUES (LAST_INSERT_ID(), 24.0, 'FHD (1920x1080)', 'IPS', 100, '16:9');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@monitor, 'LG전자 모니터 24인치 FHD IPS 100Hz 화이트', 'LG전자', 246000, 207, NULL);
INSERT INTO monitors (module_id, screen_size, resolution, panel_type, refresh_rate, aspect_ratio) VALUES (LAST_INSERT_ID(), 24.0, 'FHD (1920x1080)', 'IPS', 100, '16:9');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@monitor, 'LG전자 모니터 27인치 FHD IPS 100Hz 무결점', 'LG전자', 269000, 207, NULL);
INSERT INTO monitors (module_id, screen_size, resolution, panel_type, refresh_rate, aspect_ratio) VALUES (LAST_INSERT_ID(), 27.0, 'FHD (1920x1080)', 'IPS', 100, '16:9');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@monitor, 'LG전자 모니터 27인치 FHD IPS 100Hz 화이트', 'LG전자', 270000, 207, NULL);
INSERT INTO monitors (module_id, screen_size, resolution, panel_type, refresh_rate, aspect_ratio) VALUES (LAST_INSERT_ID(), 27.0, 'FHD (1920x1080)', 'IPS', 100, '16:9');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@monitor, 'LG전자 모니터 27인치 QHD IPS 100Hz (높낮이 조절)', 'LG전자', 330000, 369, NULL);
INSERT INTO monitors (module_id, screen_size, resolution, panel_type, refresh_rate, aspect_ratio) VALUES (LAST_INSERT_ID(), 27.0, 'QHD (2560x1440)', 'IPS', 100, '16:9');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@monitor, 'MSI MAG 24.5인치 FHD IPS 180Hz 무결점', 'MSI', 368000, 373, NULL);
INSERT INTO monitors (module_id, screen_size, resolution, panel_type, refresh_rate, aspect_ratio) VALUES (LAST_INSERT_ID(), 24.5, 'FHD (1920x1080)', 'IPS', 180, '16:9');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@monitor, 'MSI MAG 24.5인치 FHD IPS 180Hz 화이트', 'MSI', 363000, 373, NULL);
INSERT INTO monitors (module_id, screen_size, resolution, panel_type, refresh_rate, aspect_ratio) VALUES (LAST_INSERT_ID(), 24.5, 'FHD (1920x1080)', 'IPS', 180, '16:9');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@monitor, 'MSI MAG 27인치 QHD IPS 180Hz 화이트', 'MSI', 474000, 664, NULL);
INSERT INTO monitors (module_id, screen_size, resolution, panel_type, refresh_rate, aspect_ratio) VALUES (LAST_INSERT_ID(), 27.0, 'QHD (2560x1440)', 'IPS', 180, '16:9');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@monitor, 'MSI MAG 27인치 QHD IPS 180Hz (높낮이 조절)', 'MSI', 479000, 664, NULL);
INSERT INTO monitors (module_id, screen_size, resolution, panel_type, refresh_rate, aspect_ratio) VALUES (LAST_INSERT_ID(), 27.0, 'QHD (2560x1440)', 'IPS', 180, '16:9');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@monitor, 'MSI MAG 27인치 QHD IPS 240Hz 무결점', 'MSI', 529000, 885, NULL);
INSERT INTO monitors (module_id, screen_size, resolution, panel_type, refresh_rate, aspect_ratio) VALUES (LAST_INSERT_ID(), 27.0, 'QHD (2560x1440)', 'IPS', 240, '16:9');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@monitor, 'MSI MAG 27인치 QHD IPS 240Hz 화이트', 'MSI', 521000, 885, NULL);
INSERT INTO monitors (module_id, screen_size, resolution, panel_type, refresh_rate, aspect_ratio) VALUES (LAST_INSERT_ID(), 27.0, 'QHD (2560x1440)', 'IPS', 240, '16:9');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@monitor, 'MSI MAG 32인치 4K IPS 160Hz 무결점', 'MSI', 683000, 1327, NULL);
INSERT INTO monitors (module_id, screen_size, resolution, panel_type, refresh_rate, aspect_ratio) VALUES (LAST_INSERT_ID(), 32.0, '4K UHD (3840x2160)', 'IPS', 160, '16:9');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@monitor, 'MSI MAG 32인치 4K IPS 160Hz (높낮이 조절)', 'MSI', 687000, 1327, NULL);
INSERT INTO monitors (module_id, screen_size, resolution, panel_type, refresh_rate, aspect_ratio) VALUES (LAST_INSERT_ID(), 32.0, '4K UHD (3840x2160)', 'IPS', 160, '16:9');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@monitor, 'MSI MAG 34인치 WQHD VA 180Hz 무결점', 'MSI', 538000, 892, NULL);
INSERT INTO monitors (module_id, screen_size, resolution, panel_type, refresh_rate, aspect_ratio) VALUES (LAST_INSERT_ID(), 34.0, 'WQHD (3440x1440)', 'VA', 180, '21:9');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@monitor, 'MSI MAG 34인치 WQHD VA 180Hz 화이트', 'MSI', 525000, 892, NULL);
INSERT INTO monitors (module_id, screen_size, resolution, panel_type, refresh_rate, aspect_ratio) VALUES (LAST_INSERT_ID(), 34.0, 'WQHD (3440x1440)', 'VA', 180, '21:9');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@monitor, 'MSI MPG OLED 27인치 QHD OLED 360Hz (높낮이 조절)', 'MSI', 1730000, 1327, NULL);
INSERT INTO monitors (module_id, screen_size, resolution, panel_type, refresh_rate, aspect_ratio) VALUES (LAST_INSERT_ID(), 27.0, 'QHD (2560x1440)', 'OLED', 360, '16:9');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@monitor, 'MSI MPG OLED 32인치 4K OLED 240Hz 무결점', 'MSI', 1986000, 1991, NULL);
INSERT INTO monitors (module_id, screen_size, resolution, panel_type, refresh_rate, aspect_ratio) VALUES (LAST_INSERT_ID(), 32.0, '4K UHD (3840x2160)', 'OLED', 240, '16:9');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@monitor, 'MSI MPG OLED 32인치 4K OLED 240Hz (높낮이 조절)', 'MSI', 2042000, 1991, NULL);
INSERT INTO monitors (module_id, screen_size, resolution, panel_type, refresh_rate, aspect_ratio) VALUES (LAST_INSERT_ID(), 32.0, '4K UHD (3840x2160)', 'OLED', 240, '16:9');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@monitor, 'MSI MPG OLED 49인치 DQHD OLED 240Hz 무결점', 'MSI', 1996000, 1769, NULL);
INSERT INTO monitors (module_id, screen_size, resolution, panel_type, refresh_rate, aspect_ratio) VALUES (LAST_INSERT_ID(), 49.0, 'DQHD (5120x1440)', 'OLED', 240, '32:9');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@monitor, 'MSI PRO 24인치 FHD IPS 100Hz 화이트', 'MSI', 260000, 207, NULL);
INSERT INTO monitors (module_id, screen_size, resolution, panel_type, refresh_rate, aspect_ratio) VALUES (LAST_INSERT_ID(), 24.0, 'FHD (1920x1080)', 'IPS', 100, '16:9');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@monitor, 'MSI PRO 27인치 FHD IPS 100Hz 무결점', 'MSI', 261000, 207, NULL);
INSERT INTO monitors (module_id, screen_size, resolution, panel_type, refresh_rate, aspect_ratio) VALUES (LAST_INSERT_ID(), 27.0, 'FHD (1920x1080)', 'IPS', 100, '16:9');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@monitor, 'MSI PRO 27인치 FHD IPS 100Hz 화이트', 'MSI', 256000, 207, NULL);
INSERT INTO monitors (module_id, screen_size, resolution, panel_type, refresh_rate, aspect_ratio) VALUES (LAST_INSERT_ID(), 27.0, 'FHD (1920x1080)', 'IPS', 100, '16:9');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@monitor, 'MSI PRO 27인치 FHD IPS 100Hz (높낮이 조절)', 'MSI', 263000, 207, NULL);
INSERT INTO monitors (module_id, screen_size, resolution, panel_type, refresh_rate, aspect_ratio) VALUES (LAST_INSERT_ID(), 27.0, 'FHD (1920x1080)', 'IPS', 100, '16:9');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@monitor, 'MSI PRO 27인치 QHD IPS 100Hz 화이트', 'MSI', 327000, 369, NULL);
INSERT INTO monitors (module_id, screen_size, resolution, panel_type, refresh_rate, aspect_ratio) VALUES (LAST_INSERT_ID(), 27.0, 'QHD (2560x1440)', 'IPS', 100, '16:9');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@monitor, 'MSI PRO 27인치 QHD IPS 100Hz (높낮이 조절)', 'MSI', 337000, 369, NULL);
INSERT INTO monitors (module_id, screen_size, resolution, panel_type, refresh_rate, aspect_ratio) VALUES (LAST_INSERT_ID(), 27.0, 'QHD (2560x1440)', 'IPS', 100, '16:9');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@monitor, 'DELL S 24인치 FHD IPS 100Hz 화이트', 'DELL', 282000, 207, NULL);
INSERT INTO monitors (module_id, screen_size, resolution, panel_type, refresh_rate, aspect_ratio) VALUES (LAST_INSERT_ID(), 24.0, 'FHD (1920x1080)', 'IPS', 100, '16:9');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@monitor, 'DELL S 27인치 FHD IPS 100Hz 무결점', 'DELL', 317000, 207, NULL);
INSERT INTO monitors (module_id, screen_size, resolution, panel_type, refresh_rate, aspect_ratio) VALUES (LAST_INSERT_ID(), 27.0, 'FHD (1920x1080)', 'IPS', 100, '16:9');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@monitor, 'DELL S 27인치 QHD IPS 165Hz 화이트', 'DELL', 421000, 608, NULL);
INSERT INTO monitors (module_id, screen_size, resolution, panel_type, refresh_rate, aspect_ratio) VALUES (LAST_INSERT_ID(), 27.0, 'QHD (2560x1440)', 'IPS', 165, '16:9');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@monitor, 'DELL S 32인치 4K VA 60Hz 무결점', 'DELL', 604000, 498, NULL);
INSERT INTO monitors (module_id, screen_size, resolution, panel_type, refresh_rate, aspect_ratio) VALUES (LAST_INSERT_ID(), 32.0, '4K UHD (3840x2160)', 'VA', 60, '16:9');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@monitor, 'DELL S 32인치 4K VA 60Hz 화이트', 'DELL', 597000, 498, NULL);
INSERT INTO monitors (module_id, screen_size, resolution, panel_type, refresh_rate, aspect_ratio) VALUES (LAST_INSERT_ID(), 32.0, '4K UHD (3840x2160)', 'VA', 60, '16:9');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@monitor, 'DELL 울트라샤프 24인치 FHD IPS 120Hz 무결점', 'DELL', 399000, 249, NULL);
INSERT INTO monitors (module_id, screen_size, resolution, panel_type, refresh_rate, aspect_ratio) VALUES (LAST_INSERT_ID(), 24.0, 'FHD (1920x1080)', 'IPS', 120, '16:9');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@monitor, 'DELL 울트라샤프 24인치 FHD IPS 120Hz (높낮이 조절)', 'DELL', 401000, 249, NULL);
INSERT INTO monitors (module_id, screen_size, resolution, panel_type, refresh_rate, aspect_ratio) VALUES (LAST_INSERT_ID(), 24.0, 'FHD (1920x1080)', 'IPS', 120, '16:9');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@monitor, 'DELL 울트라샤프 27인치 QHD IPS 120Hz 화이트', 'DELL', 535000, 442, NULL);
INSERT INTO monitors (module_id, screen_size, resolution, panel_type, refresh_rate, aspect_ratio) VALUES (LAST_INSERT_ID(), 27.0, 'QHD (2560x1440)', 'IPS', 120, '16:9');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@monitor, 'DELL 울트라샤프 27인치 QHD IPS 120Hz (높낮이 조절)', 'DELL', 551000, 442, NULL);
INSERT INTO monitors (module_id, screen_size, resolution, panel_type, refresh_rate, aspect_ratio) VALUES (LAST_INSERT_ID(), 27.0, 'QHD (2560x1440)', 'IPS', 120, '16:9');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@monitor, 'DELL 울트라샤프 27인치 4K IPS 60Hz 화이트', 'DELL', 691000, 498, NULL);
INSERT INTO monitors (module_id, screen_size, resolution, panel_type, refresh_rate, aspect_ratio) VALUES (LAST_INSERT_ID(), 27.0, '4K UHD (3840x2160)', 'IPS', 60, '16:9');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@monitor, 'DELL 울트라샤프 27인치 4K IPS 60Hz (높낮이 조절)', 'DELL', 707000, 498, NULL);
INSERT INTO monitors (module_id, screen_size, resolution, panel_type, refresh_rate, aspect_ratio) VALUES (LAST_INSERT_ID(), 27.0, '4K UHD (3840x2160)', 'IPS', 60, '16:9');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@monitor, 'DELL 울트라샤프 32인치 4K IPS 60Hz 화이트', 'DELL', 715000, 498, NULL);
INSERT INTO monitors (module_id, screen_size, resolution, panel_type, refresh_rate, aspect_ratio) VALUES (LAST_INSERT_ID(), 32.0, '4K UHD (3840x2160)', 'IPS', 60, '16:9');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@monitor, 'DELL 울트라샤프 34인치 WQHD IPS 120Hz 무결점', 'DELL', 634000, 594, NULL);
INSERT INTO monitors (module_id, screen_size, resolution, panel_type, refresh_rate, aspect_ratio) VALUES (LAST_INSERT_ID(), 34.0, 'WQHD (3440x1440)', 'IPS', 120, '21:9');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@monitor, 'DELL 울트라샤프 34인치 WQHD IPS 120Hz (높낮이 조절)', 'DELL', 634000, 594, NULL);
INSERT INTO monitors (module_id, screen_size, resolution, panel_type, refresh_rate, aspect_ratio) VALUES (LAST_INSERT_ID(), 34.0, 'WQHD (3440x1440)', 'IPS', 120, '21:9');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@monitor, 'DELL 에일리언웨어 25인치 FHD IPS 360Hz 무결점', 'DELL', 730000, 746, NULL);
INSERT INTO monitors (module_id, screen_size, resolution, panel_type, refresh_rate, aspect_ratio) VALUES (LAST_INSERT_ID(), 25.0, 'FHD (1920x1080)', 'IPS', 360, '16:9');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@monitor, 'DELL 에일리언웨어 27인치 QHD OLED 360Hz 화이트', 'DELL', 1775000, 1327, NULL);
INSERT INTO monitors (module_id, screen_size, resolution, panel_type, refresh_rate, aspect_ratio) VALUES (LAST_INSERT_ID(), 27.0, 'QHD (2560x1440)', 'OLED', 360, '16:9');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@monitor, 'DELL 에일리언웨어 27인치 QHD OLED 360Hz (높낮이 조절)', 'DELL', 1828000, 1327, NULL);
INSERT INTO monitors (module_id, screen_size, resolution, panel_type, refresh_rate, aspect_ratio) VALUES (LAST_INSERT_ID(), 27.0, 'QHD (2560x1440)', 'OLED', 360, '16:9');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@monitor, 'DELL 에일리언웨어 32인치 4K OLED 240Hz 무결점', 'DELL', 2167000, 1991, NULL);
INSERT INTO monitors (module_id, screen_size, resolution, panel_type, refresh_rate, aspect_ratio) VALUES (LAST_INSERT_ID(), 32.0, '4K UHD (3840x2160)', 'OLED', 240, '16:9');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@monitor, 'DELL 에일리언웨어 34인치 WQHD OLED 165Hz 무결점', 'DELL', 1642000, 817, NULL);
INSERT INTO monitors (module_id, screen_size, resolution, panel_type, refresh_rate, aspect_ratio) VALUES (LAST_INSERT_ID(), 34.0, 'WQHD (3440x1440)', 'OLED', 165, '21:9');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@monitor, 'DELL 에일리언웨어 34인치 WQHD OLED 165Hz 화이트', 'DELL', 1634000, 817, NULL);
INSERT INTO monitors (module_id, screen_size, resolution, panel_type, refresh_rate, aspect_ratio) VALUES (LAST_INSERT_ID(), 34.0, 'WQHD (3440x1440)', 'OLED', 165, '21:9');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@monitor, 'ASUS TUF Gaming 24인치 FHD IPS 180Hz 화이트', 'ASUS', 379000, 373, NULL);
INSERT INTO monitors (module_id, screen_size, resolution, panel_type, refresh_rate, aspect_ratio) VALUES (LAST_INSERT_ID(), 24.0, 'FHD (1920x1080)', 'IPS', 180, '16:9');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@monitor, 'ASUS TUF Gaming 27인치 QHD IPS 180Hz (높낮이 조절)', 'ASUS', 477000, 664, NULL);
INSERT INTO monitors (module_id, screen_size, resolution, panel_type, refresh_rate, aspect_ratio) VALUES (LAST_INSERT_ID(), 27.0, 'QHD (2560x1440)', 'IPS', 180, '16:9');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@monitor, 'ASUS TUF Gaming 27인치 QHD IPS 260Hz 무결점', 'ASUS', 519000, 958, NULL);
INSERT INTO monitors (module_id, screen_size, resolution, panel_type, refresh_rate, aspect_ratio) VALUES (LAST_INSERT_ID(), 27.0, 'QHD (2560x1440)', 'IPS', 260, '16:9');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@monitor, 'ASUS ROG Strix 27인치 QHD IPS 280Hz 무결점', 'ASUS', 653000, 1032, NULL);
INSERT INTO monitors (module_id, screen_size, resolution, panel_type, refresh_rate, aspect_ratio) VALUES (LAST_INSERT_ID(), 27.0, 'QHD (2560x1440)', 'IPS', 280, '16:9');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@monitor, 'ASUS ROG Strix 27인치 QHD IPS 280Hz (높낮이 조절)', 'ASUS', 659000, 1032, NULL);
INSERT INTO monitors (module_id, screen_size, resolution, panel_type, refresh_rate, aspect_ratio) VALUES (LAST_INSERT_ID(), 27.0, 'QHD (2560x1440)', 'IPS', 280, '16:9');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@monitor, 'ASUS ROG Strix 27인치 QHD OLED 240Hz 화이트', 'ASUS', 1437000, 885, NULL);
INSERT INTO monitors (module_id, screen_size, resolution, panel_type, refresh_rate, aspect_ratio) VALUES (LAST_INSERT_ID(), 27.0, 'QHD (2560x1440)', 'OLED', 240, '16:9');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@monitor, 'ASUS ROG Strix 32인치 4K OLED 240Hz 화이트', 'ASUS', 2000000, 1991, NULL);
INSERT INTO monitors (module_id, screen_size, resolution, panel_type, refresh_rate, aspect_ratio) VALUES (LAST_INSERT_ID(), 32.0, '4K UHD (3840x2160)', 'OLED', 240, '16:9');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@monitor, 'ASUS ROG Strix 32인치 4K OLED 240Hz (높낮이 조절)', 'ASUS', 2043000, 1991, NULL);
INSERT INTO monitors (module_id, screen_size, resolution, panel_type, refresh_rate, aspect_ratio) VALUES (LAST_INSERT_ID(), 32.0, '4K UHD (3840x2160)', 'OLED', 240, '16:9');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@monitor, 'ASUS ProArt 27인치 QHD IPS 75Hz (높낮이 조절)', 'ASUS', 453000, 276, NULL);
INSERT INTO monitors (module_id, screen_size, resolution, panel_type, refresh_rate, aspect_ratio) VALUES (LAST_INSERT_ID(), 27.0, 'QHD (2560x1440)', 'IPS', 75, '16:9');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@monitor, 'ASUS ProArt 27인치 4K IPS 60Hz 무결점', 'ASUS', 752000, 498, NULL);
INSERT INTO monitors (module_id, screen_size, resolution, panel_type, refresh_rate, aspect_ratio) VALUES (LAST_INSERT_ID(), 27.0, '4K UHD (3840x2160)', 'IPS', 60, '16:9');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@monitor, 'ASUS ProArt 32인치 4K IPS 60Hz 무결점', 'ASUS', 777000, 498, NULL);
INSERT INTO monitors (module_id, screen_size, resolution, panel_type, refresh_rate, aspect_ratio) VALUES (LAST_INSERT_ID(), 32.0, '4K UHD (3840x2160)', 'IPS', 60, '16:9');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@monitor, 'ASUS ProArt 32인치 4K IPS 60Hz (높낮이 조절)', 'ASUS', 775000, 498, NULL);
INSERT INTO monitors (module_id, screen_size, resolution, panel_type, refresh_rate, aspect_ratio) VALUES (LAST_INSERT_ID(), 32.0, '4K UHD (3840x2160)', 'IPS', 60, '16:9');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@monitor, 'BenQ MOBIUZ 27인치 QHD IPS 165Hz (높낮이 조절)', 'BenQ', 496000, 608, NULL);
INSERT INTO monitors (module_id, screen_size, resolution, panel_type, refresh_rate, aspect_ratio) VALUES (LAST_INSERT_ID(), 27.0, 'QHD (2560x1440)', 'IPS', 165, '16:9');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@monitor, 'BenQ MOBIUZ 32인치 4K IPS 144Hz (높낮이 조절)', 'BenQ', 783000, 1194, NULL);
INSERT INTO monitors (module_id, screen_size, resolution, panel_type, refresh_rate, aspect_ratio) VALUES (LAST_INSERT_ID(), 32.0, '4K UHD (3840x2160)', 'IPS', 144, '16:9');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@monitor, 'BenQ ZOWIE 24.5인치 FHD TN 240Hz 화이트', 'BenQ', 859000, 498, NULL);
INSERT INTO monitors (module_id, screen_size, resolution, panel_type, refresh_rate, aspect_ratio) VALUES (LAST_INSERT_ID(), 24.5, 'FHD (1920x1080)', 'TN', 240, '16:9');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@monitor, 'BenQ ZOWIE 24.5인치 FHD TN 240Hz (높낮이 조절)', 'BenQ', 880000, 498, NULL);
INSERT INTO monitors (module_id, screen_size, resolution, panel_type, refresh_rate, aspect_ratio) VALUES (LAST_INSERT_ID(), 24.5, 'FHD (1920x1080)', 'TN', 240, '16:9');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@monitor, 'BenQ ZOWIE 24.5인치 FHD TN 360Hz (높낮이 조절)', 'BenQ', 1108000, 746, NULL);
INSERT INTO monitors (module_id, screen_size, resolution, panel_type, refresh_rate, aspect_ratio) VALUES (LAST_INSERT_ID(), 24.5, 'FHD (1920x1080)', 'TN', 360, '16:9');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@monitor, 'BenQ GW 24인치 FHD IPS 100Hz 무결점', 'BenQ', 254000, 207, NULL);
INSERT INTO monitors (module_id, screen_size, resolution, panel_type, refresh_rate, aspect_ratio) VALUES (LAST_INSERT_ID(), 24.0, 'FHD (1920x1080)', 'IPS', 100, '16:9');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@monitor, 'BenQ GW 24인치 FHD IPS 100Hz 화이트', 'BenQ', 251000, 207, NULL);
INSERT INTO monitors (module_id, screen_size, resolution, panel_type, refresh_rate, aspect_ratio) VALUES (LAST_INSERT_ID(), 24.0, 'FHD (1920x1080)', 'IPS', 100, '16:9');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@monitor, 'BenQ GW 24인치 FHD IPS 100Hz (높낮이 조절)', 'BenQ', 255000, 207, NULL);
INSERT INTO monitors (module_id, screen_size, resolution, panel_type, refresh_rate, aspect_ratio) VALUES (LAST_INSERT_ID(), 24.0, 'FHD (1920x1080)', 'IPS', 100, '16:9');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@monitor, 'BenQ GW 27인치 FHD IPS 100Hz (높낮이 조절)', 'BenQ', 269000, 207, NULL);
INSERT INTO monitors (module_id, screen_size, resolution, panel_type, refresh_rate, aspect_ratio) VALUES (LAST_INSERT_ID(), 27.0, 'FHD (1920x1080)', 'IPS', 100, '16:9');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@monitor, 'GIGABYTE AORUS 27인치 QHD OLED 360Hz (높낮이 조절)', 'GIGABYTE', 1664000, 1327, NULL);
INSERT INTO monitors (module_id, screen_size, resolution, panel_type, refresh_rate, aspect_ratio) VALUES (LAST_INSERT_ID(), 27.0, 'QHD (2560x1440)', 'OLED', 360, '16:9');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@monitor, 'GIGABYTE AORUS 32인치 4K OLED 240Hz 무결점', 'GIGABYTE', 2018000, 1991, NULL);
INSERT INTO monitors (module_id, screen_size, resolution, panel_type, refresh_rate, aspect_ratio) VALUES (LAST_INSERT_ID(), 32.0, '4K UHD (3840x2160)', 'OLED', 240, '16:9');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@monitor, 'GIGABYTE AORUS 32인치 4K OLED 240Hz 화이트', 'GIGABYTE', 1980000, 1991, NULL);
INSERT INTO monitors (module_id, screen_size, resolution, panel_type, refresh_rate, aspect_ratio) VALUES (LAST_INSERT_ID(), 32.0, '4K UHD (3840x2160)', 'OLED', 240, '16:9');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@monitor, 'GIGABYTE AORUS 32인치 4K OLED 240Hz (높낮이 조절)', 'GIGABYTE', 2044000, 1991, NULL);
INSERT INTO monitors (module_id, screen_size, resolution, panel_type, refresh_rate, aspect_ratio) VALUES (LAST_INSERT_ID(), 32.0, '4K UHD (3840x2160)', 'OLED', 240, '16:9');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@monitor, 'GIGABYTE 27인치 QHD IPS 180Hz 화이트', 'GIGABYTE', 434000, 664, NULL);
INSERT INTO monitors (module_id, screen_size, resolution, panel_type, refresh_rate, aspect_ratio) VALUES (LAST_INSERT_ID(), 27.0, 'QHD (2560x1440)', 'IPS', 180, '16:9');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@monitor, 'GIGABYTE 34인치 WQHD VA 180Hz 무결점', 'GIGABYTE', 515000, 892, NULL);
INSERT INTO monitors (module_id, screen_size, resolution, panel_type, refresh_rate, aspect_ratio) VALUES (LAST_INSERT_ID(), 34.0, 'WQHD (3440x1440)', 'VA', 180, '21:9');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@monitor, '주연테크 게이밍 24인치 FHD IPS 180Hz (높낮이 조절)', '주연테크', 312000, 373, NULL);
INSERT INTO monitors (module_id, screen_size, resolution, panel_type, refresh_rate, aspect_ratio) VALUES (LAST_INSERT_ID(), 24.0, 'FHD (1920x1080)', 'IPS', 180, '16:9');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@monitor, '주연테크 게이밍 27인치 FHD IPS 180Hz 무결점', '주연테크', 311000, 373, NULL);
INSERT INTO monitors (module_id, screen_size, resolution, panel_type, refresh_rate, aspect_ratio) VALUES (LAST_INSERT_ID(), 27.0, 'FHD (1920x1080)', 'IPS', 180, '16:9');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@monitor, '주연테크 게이밍 27인치 FHD IPS 180Hz 화이트', '주연테크', 305000, 373, NULL);
INSERT INTO monitors (module_id, screen_size, resolution, panel_type, refresh_rate, aspect_ratio) VALUES (LAST_INSERT_ID(), 27.0, 'FHD (1920x1080)', 'IPS', 180, '16:9');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@monitor, '주연테크 게이밍 27인치 QHD IPS 180Hz (높낮이 조절)', '주연테크', 361000, 664, NULL);
INSERT INTO monitors (module_id, screen_size, resolution, panel_type, refresh_rate, aspect_ratio) VALUES (LAST_INSERT_ID(), 27.0, 'QHD (2560x1440)', 'IPS', 180, '16:9');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@monitor, '주연테크 게이밍 32인치 QHD VA 165Hz 화이트', '주연테크', 354000, 608, NULL);
INSERT INTO monitors (module_id, screen_size, resolution, panel_type, refresh_rate, aspect_ratio) VALUES (LAST_INSERT_ID(), 32.0, 'QHD (2560x1440)', 'VA', 165, '16:9');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@monitor, '주연테크 사무용 24인치 FHD IPS 100Hz (높낮이 조절)', '주연테크', 211000, 207, NULL);
INSERT INTO monitors (module_id, screen_size, resolution, panel_type, refresh_rate, aspect_ratio) VALUES (LAST_INSERT_ID(), 24.0, 'FHD (1920x1080)', 'IPS', 100, '16:9');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@monitor, '주연테크 사무용 27인치 FHD IPS 100Hz 화이트', '주연테크', 221000, 207, NULL);
INSERT INTO monitors (module_id, screen_size, resolution, panel_type, refresh_rate, aspect_ratio) VALUES (LAST_INSERT_ID(), 27.0, 'FHD (1920x1080)', 'IPS', 100, '16:9');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@monitor, '한성컴퓨터 TFG 24인치 FHD IPS 180Hz 화이트', '한성컴퓨터', 288000, 373, NULL);
INSERT INTO monitors (module_id, screen_size, resolution, panel_type, refresh_rate, aspect_ratio) VALUES (LAST_INSERT_ID(), 24.0, 'FHD (1920x1080)', 'IPS', 180, '16:9');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@monitor, '한성컴퓨터 TFG 24인치 FHD IPS 180Hz (높낮이 조절)', '한성컴퓨터', 292000, 373, NULL);
INSERT INTO monitors (module_id, screen_size, resolution, panel_type, refresh_rate, aspect_ratio) VALUES (LAST_INSERT_ID(), 24.0, 'FHD (1920x1080)', 'IPS', 180, '16:9');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@monitor, '한성컴퓨터 TFG 27인치 QHD IPS 180Hz 화이트', '한성컴퓨터', 370000, 664, NULL);
INSERT INTO monitors (module_id, screen_size, resolution, panel_type, refresh_rate, aspect_ratio) VALUES (LAST_INSERT_ID(), 27.0, 'QHD (2560x1440)', 'IPS', 180, '16:9');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@monitor, '한성컴퓨터 TFG 27인치 QHD IPS 240Hz 무결점', '한성컴퓨터', 422000, 885, NULL);
INSERT INTO monitors (module_id, screen_size, resolution, panel_type, refresh_rate, aspect_ratio) VALUES (LAST_INSERT_ID(), 27.0, 'QHD (2560x1440)', 'IPS', 240, '16:9');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@monitor, '한성컴퓨터 TFG 32인치 4K IPS 160Hz 무결점', '한성컴퓨터', 513000, 1327, NULL);
INSERT INTO monitors (module_id, screen_size, resolution, panel_type, refresh_rate, aspect_ratio) VALUES (LAST_INSERT_ID(), 32.0, '4K UHD (3840x2160)', 'IPS', 160, '16:9');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@monitor, '한성컴퓨터 ULTRON 27인치 FHD IPS 100Hz 화이트', '한성컴퓨터', 208000, 207, NULL);
INSERT INTO monitors (module_id, screen_size, resolution, panel_type, refresh_rate, aspect_ratio) VALUES (LAST_INSERT_ID(), 27.0, 'FHD (1920x1080)', 'IPS', 100, '16:9');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@monitor, '한성컴퓨터 ULTRON 27인치 QHD IPS 100Hz 화이트', '한성컴퓨터', 260000, 369, NULL);
INSERT INTO monitors (module_id, screen_size, resolution, panel_type, refresh_rate, aspect_ratio) VALUES (LAST_INSERT_ID(), 27.0, 'QHD (2560x1440)', 'IPS', 100, '16:9');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@monitor, '한성컴퓨터 ULTRON 32인치 QHD VA 100Hz (높낮이 조절)', '한성컴퓨터', 288000, 369, NULL);
INSERT INTO monitors (module_id, screen_size, resolution, panel_type, refresh_rate, aspect_ratio) VALUES (LAST_INSERT_ID(), 32.0, 'QHD (2560x1440)', 'VA', 100, '16:9');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@monitor, '크로스오버 게이밍 24.5인치 FHD IPS 180Hz 무결점', '크로스오버', 281000, 373, NULL);
INSERT INTO monitors (module_id, screen_size, resolution, panel_type, refresh_rate, aspect_ratio) VALUES (LAST_INSERT_ID(), 24.5, 'FHD (1920x1080)', 'IPS', 180, '16:9');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@monitor, '크로스오버 게이밍 24.5인치 FHD IPS 180Hz 화이트', '크로스오버', 279000, 373, NULL);
INSERT INTO monitors (module_id, screen_size, resolution, panel_type, refresh_rate, aspect_ratio) VALUES (LAST_INSERT_ID(), 24.5, 'FHD (1920x1080)', 'IPS', 180, '16:9');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@monitor, '크로스오버 게이밍 27인치 QHD IPS 180Hz 무결점', '크로스오버', 333000, 664, NULL);
INSERT INTO monitors (module_id, screen_size, resolution, panel_type, refresh_rate, aspect_ratio) VALUES (LAST_INSERT_ID(), 27.0, 'QHD (2560x1440)', 'IPS', 180, '16:9');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@monitor, '크로스오버 게이밍 32인치 4K IPS 144Hz 화이트', '크로스오버', 503000, 1194, NULL);
INSERT INTO monitors (module_id, screen_size, resolution, panel_type, refresh_rate, aspect_ratio) VALUES (LAST_INSERT_ID(), 32.0, '4K UHD (3840x2160)', 'IPS', 144, '16:9');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@monitor, '알파스캔 AOC 게이밍 24인치 FHD IPS 180Hz 무결점', '알파스캔', 302000, 373, NULL);
INSERT INTO monitors (module_id, screen_size, resolution, panel_type, refresh_rate, aspect_ratio) VALUES (LAST_INSERT_ID(), 24.0, 'FHD (1920x1080)', 'IPS', 180, '16:9');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@monitor, '알파스캔 AOC 게이밍 27인치 FHD VA 240Hz 무결점', '알파스캔', 356000, 498, NULL);
INSERT INTO monitors (module_id, screen_size, resolution, panel_type, refresh_rate, aspect_ratio) VALUES (LAST_INSERT_ID(), 27.0, 'FHD (1920x1080)', 'VA', 240, '16:9');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@monitor, '알파스캔 AOC 게이밍 27인치 FHD VA 240Hz 화이트', '알파스캔', 350000, 498, NULL);
INSERT INTO monitors (module_id, screen_size, resolution, panel_type, refresh_rate, aspect_ratio) VALUES (LAST_INSERT_ID(), 27.0, 'FHD (1920x1080)', 'VA', 240, '16:9');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@monitor, '알파스캔 AOC 게이밍 27인치 FHD VA 240Hz (높낮이 조절)', '알파스캔', 362000, 498, NULL);
INSERT INTO monitors (module_id, screen_size, resolution, panel_type, refresh_rate, aspect_ratio) VALUES (LAST_INSERT_ID(), 27.0, 'FHD (1920x1080)', 'VA', 240, '16:9');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@monitor, '알파스캔 AOC 게이밍 27인치 QHD IPS 180Hz 무결점', '알파스캔', 361000, 664, NULL);
INSERT INTO monitors (module_id, screen_size, resolution, panel_type, refresh_rate, aspect_ratio) VALUES (LAST_INSERT_ID(), 27.0, 'QHD (2560x1440)', 'IPS', 180, '16:9');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@monitor, '알파스캔 AOC 게이밍 27인치 QHD IPS 180Hz (높낮이 조절)', '알파스캔', 364000, 664, NULL);
INSERT INTO monitors (module_id, screen_size, resolution, panel_type, refresh_rate, aspect_ratio) VALUES (LAST_INSERT_ID(), 27.0, 'QHD (2560x1440)', 'IPS', 180, '16:9');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@monitor, '알파스캔 AOC 게이밍 34인치 WQHD VA 180Hz (높낮이 조절)', '알파스캔', 452000, 892, NULL);
INSERT INTO monitors (module_id, screen_size, resolution, panel_type, refresh_rate, aspect_ratio) VALUES (LAST_INSERT_ID(), 34.0, 'WQHD (3440x1440)', 'VA', 180, '21:9');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@monitor, '알파스캔 AOC 사무용 24인치 FHD IPS 100Hz 화이트', '알파스캔', 200000, 207, NULL);
INSERT INTO monitors (module_id, screen_size, resolution, panel_type, refresh_rate, aspect_ratio) VALUES (LAST_INSERT_ID(), 24.0, 'FHD (1920x1080)', 'IPS', 100, '16:9');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@monitor, '알파스캔 AOC 사무용 24인치 FHD IPS 100Hz (높낮이 조절)', '알파스캔', 204000, 207, NULL);
INSERT INTO monitors (module_id, screen_size, resolution, panel_type, refresh_rate, aspect_ratio) VALUES (LAST_INSERT_ID(), 24.0, 'FHD (1920x1080)', 'IPS', 100, '16:9');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@monitor, '알파스캔 AOC 사무용 27인치 QHD IPS 75Hz 무결점', '알파스캔', 253000, 276, NULL);
INSERT INTO monitors (module_id, screen_size, resolution, panel_type, refresh_rate, aspect_ratio) VALUES (LAST_INSERT_ID(), 27.0, 'QHD (2560x1440)', 'IPS', 75, '16:9');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@monitor, '알파스캔 AOC 사무용 27인치 QHD IPS 75Hz 화이트', '알파스캔', 255000, 276, NULL);
INSERT INTO monitors (module_id, screen_size, resolution, panel_type, refresh_rate, aspect_ratio) VALUES (LAST_INSERT_ID(), 27.0, 'QHD (2560x1440)', 'IPS', 75, '16:9');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@monitor, '비트엠 Newsync 24인치 FHD IPS 180Hz 무결점', '비트엠', 268000, 373, NULL);
INSERT INTO monitors (module_id, screen_size, resolution, panel_type, refresh_rate, aspect_ratio) VALUES (LAST_INSERT_ID(), 24.0, 'FHD (1920x1080)', 'IPS', 180, '16:9');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@monitor, '비트엠 Newsync 24인치 FHD IPS 180Hz 화이트', '비트엠', 266000, 373, NULL);
INSERT INTO monitors (module_id, screen_size, resolution, panel_type, refresh_rate, aspect_ratio) VALUES (LAST_INSERT_ID(), 24.0, 'FHD (1920x1080)', 'IPS', 180, '16:9');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@monitor, '비트엠 Newsync 24인치 FHD IPS 180Hz (높낮이 조절)', '비트엠', 274000, 373, NULL);
INSERT INTO monitors (module_id, screen_size, resolution, panel_type, refresh_rate, aspect_ratio) VALUES (LAST_INSERT_ID(), 24.0, 'FHD (1920x1080)', 'IPS', 180, '16:9');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@monitor, '비트엠 Newsync 27인치 QHD IPS 180Hz 무결점', '비트엠', 317000, 664, NULL);
INSERT INTO monitors (module_id, screen_size, resolution, panel_type, refresh_rate, aspect_ratio) VALUES (LAST_INSERT_ID(), 27.0, 'QHD (2560x1440)', 'IPS', 180, '16:9');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@monitor, '비트엠 Newsync 32인치 QHD VA 165Hz 무결점', '비트엠', 323000, 608, NULL);
INSERT INTO monitors (module_id, screen_size, resolution, panel_type, refresh_rate, aspect_ratio) VALUES (LAST_INSERT_ID(), 32.0, 'QHD (2560x1440)', 'VA', 165, '16:9');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@monitor, '비트엠 Newsync 32인치 QHD VA 165Hz 화이트', '비트엠', 321000, 608, NULL);
INSERT INTO monitors (module_id, screen_size, resolution, panel_type, refresh_rate, aspect_ratio) VALUES (LAST_INSERT_ID(), 32.0, 'QHD (2560x1440)', 'VA', 165, '16:9');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@monitor, '비트엠 Newsync 32인치 QHD VA 165Hz (높낮이 조절)', '비트엠', 322000, 608, NULL);
INSERT INTO monitors (module_id, screen_size, resolution, panel_type, refresh_rate, aspect_ratio) VALUES (LAST_INSERT_ID(), 32.0, 'QHD (2560x1440)', 'VA', 165, '16:9');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@monitor, '삼성전자 오디세이 G4 25인치 FHD IPS 240Hz 화이트', '삼성전자', 431000, 498, NULL);
INSERT INTO monitors (module_id, screen_size, resolution, panel_type, refresh_rate, aspect_ratio) VALUES (LAST_INSERT_ID(), 25.0, 'FHD (1920x1080)', 'IPS', 240, '16:9');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@monitor, '삼성전자 오디세이 G4 25인치 FHD IPS 240Hz (높낮이 조절)', '삼성전자', 447000, 498, NULL);
INSERT INTO monitors (module_id, screen_size, resolution, panel_type, refresh_rate, aspect_ratio) VALUES (LAST_INSERT_ID(), 25.0, 'FHD (1920x1080)', 'IPS', 240, '16:9');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@monitor, '삼성전자 오디세이 G4 27인치 FHD IPS 240Hz 무결점', '삼성전자', 447000, 498, NULL);
INSERT INTO monitors (module_id, screen_size, resolution, panel_type, refresh_rate, aspect_ratio) VALUES (LAST_INSERT_ID(), 27.0, 'FHD (1920x1080)', 'IPS', 240, '16:9');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@monitor, '삼성전자 오디세이 아크 55인치 4K VA 165Hz (높낮이 조절)', '삼성전자', 1032000, 1369, NULL);
INSERT INTO monitors (module_id, screen_size, resolution, panel_type, refresh_rate, aspect_ratio) VALUES (LAST_INSERT_ID(), 55.0, '4K UHD (3840x2160)', 'VA', 165, '16:9');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@monitor, '삼성전자 뷰피니티 S8 27인치 4K IPS 60Hz 화이트', '삼성전자', 602000, 498, NULL);
INSERT INTO monitors (module_id, screen_size, resolution, panel_type, refresh_rate, aspect_ratio) VALUES (LAST_INSERT_ID(), 27.0, '4K UHD (3840x2160)', 'IPS', 60, '16:9');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@monitor, '삼성전자 뷰피니티 S8 32인치 4K IPS 60Hz 무결점', '삼성전자', 622000, 498, NULL);
INSERT INTO monitors (module_id, screen_size, resolution, panel_type, refresh_rate, aspect_ratio) VALUES (LAST_INSERT_ID(), 32.0, '4K UHD (3840x2160)', 'IPS', 60, '16:9');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@monitor, '삼성전자 뷰피니티 S8 32인치 4K IPS 60Hz 화이트', '삼성전자', 613000, 498, NULL);
INSERT INTO monitors (module_id, screen_size, resolution, panel_type, refresh_rate, aspect_ratio) VALUES (LAST_INSERT_ID(), 32.0, '4K UHD (3840x2160)', 'IPS', 60, '16:9');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@monitor, 'LG전자 울트라기어 24.5인치 FHD IPS 240Hz 무결점', 'LG전자', 436000, 498, NULL);
INSERT INTO monitors (module_id, screen_size, resolution, panel_type, refresh_rate, aspect_ratio) VALUES (LAST_INSERT_ID(), 24.5, 'FHD (1920x1080)', 'IPS', 240, '16:9');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@monitor, 'LG전자 울트라기어 27인치 4K IPS 160Hz (높낮이 조절)', 'LG전자', 692000, 1327, NULL);
INSERT INTO monitors (module_id, screen_size, resolution, panel_type, refresh_rate, aspect_ratio) VALUES (LAST_INSERT_ID(), 27.0, '4K UHD (3840x2160)', 'IPS', 160, '16:9');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@monitor, 'LG전자 스마트모니터 27인치 4K IPS 60Hz 무결점', 'LG전자', 557000, 498, NULL);
INSERT INTO monitors (module_id, screen_size, resolution, panel_type, refresh_rate, aspect_ratio) VALUES (LAST_INSERT_ID(), 27.0, '4K UHD (3840x2160)', 'IPS', 60, '16:9');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@monitor, 'LG전자 스마트모니터 27인치 4K IPS 60Hz 화이트', 'LG전자', 552000, 498, NULL);
INSERT INTO monitors (module_id, screen_size, resolution, panel_type, refresh_rate, aspect_ratio) VALUES (LAST_INSERT_ID(), 27.0, '4K UHD (3840x2160)', 'IPS', 60, '16:9');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@monitor, 'LG전자 스마트모니터 27인치 4K IPS 60Hz (높낮이 조절)', 'LG전자', 558000, 498, NULL);
INSERT INTO monitors (module_id, screen_size, resolution, panel_type, refresh_rate, aspect_ratio) VALUES (LAST_INSERT_ID(), 27.0, '4K UHD (3840x2160)', 'IPS', 60, '16:9');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@monitor, 'LG전자 스마트모니터 32인치 4K IPS 60Hz (높낮이 조절)', 'LG전자', 567000, 498, NULL);
INSERT INTO monitors (module_id, screen_size, resolution, panel_type, refresh_rate, aspect_ratio) VALUES (LAST_INSERT_ID(), 32.0, '4K UHD (3840x2160)', 'IPS', 60, '16:9');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@monitor, 'MSI G 24인치 FHD IPS 180Hz 무결점', 'MSI', 322000, 373, NULL);
INSERT INTO monitors (module_id, screen_size, resolution, panel_type, refresh_rate, aspect_ratio) VALUES (LAST_INSERT_ID(), 24.0, 'FHD (1920x1080)', 'IPS', 180, '16:9');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@monitor, 'MSI G 24인치 FHD IPS 180Hz 화이트', 'MSI', 316000, 373, NULL);
INSERT INTO monitors (module_id, screen_size, resolution, panel_type, refresh_rate, aspect_ratio) VALUES (LAST_INSERT_ID(), 24.0, 'FHD (1920x1080)', 'IPS', 180, '16:9');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@monitor, 'MSI G 27인치 FHD IPS 180Hz 화이트', 'MSI', 327000, 373, NULL);
INSERT INTO monitors (module_id, screen_size, resolution, panel_type, refresh_rate, aspect_ratio) VALUES (LAST_INSERT_ID(), 27.0, 'FHD (1920x1080)', 'IPS', 180, '16:9');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@monitor, 'MSI G 27인치 FHD IPS 180Hz (높낮이 조절)', 'MSI', 340000, 373, NULL);
INSERT INTO monitors (module_id, screen_size, resolution, panel_type, refresh_rate, aspect_ratio) VALUES (LAST_INSERT_ID(), 27.0, 'FHD (1920x1080)', 'IPS', 180, '16:9');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@monitor, 'MSI G 27인치 QHD IPS 180Hz (높낮이 조절)', 'MSI', 439000, 664, NULL);
INSERT INTO monitors (module_id, screen_size, resolution, panel_type, refresh_rate, aspect_ratio) VALUES (LAST_INSERT_ID(), 27.0, 'QHD (2560x1440)', 'IPS', 180, '16:9');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@monitor, 'MSI G 32인치 QHD VA 170Hz 무결점', 'MSI', 407000, 627, NULL);
INSERT INTO monitors (module_id, screen_size, resolution, panel_type, refresh_rate, aspect_ratio) VALUES (LAST_INSERT_ID(), 32.0, 'QHD (2560x1440)', 'VA', 170, '16:9');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@monitor, 'MSI G 32인치 QHD VA 170Hz 화이트', 'MSI', 407000, 627, NULL);
INSERT INTO monitors (module_id, screen_size, resolution, panel_type, refresh_rate, aspect_ratio) VALUES (LAST_INSERT_ID(), 32.0, 'QHD (2560x1440)', 'VA', 170, '16:9');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@monitor, 'MSI MAG OLED 27인치 QHD OLED 240Hz 무결점', 'MSI', 1274000, 885, NULL);
INSERT INTO monitors (module_id, screen_size, resolution, panel_type, refresh_rate, aspect_ratio) VALUES (LAST_INSERT_ID(), 27.0, 'QHD (2560x1440)', 'OLED', 240, '16:9');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@monitor, 'MSI MAG OLED 27인치 QHD OLED 240Hz (높낮이 조절)', 'MSI', 1281000, 885, NULL);
INSERT INTO monitors (module_id, screen_size, resolution, panel_type, refresh_rate, aspect_ratio) VALUES (LAST_INSERT_ID(), 27.0, 'QHD (2560x1440)', 'OLED', 240, '16:9');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@monitor, 'MSI MAG OLED 34인치 WQHD OLED 175Hz 화이트', 'MSI', 1280000, 867, NULL);
INSERT INTO monitors (module_id, screen_size, resolution, panel_type, refresh_rate, aspect_ratio) VALUES (LAST_INSERT_ID(), 34.0, 'WQHD (3440x1440)', 'OLED', 175, '21:9');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@monitor, 'DELL P 24인치 FHD IPS 100Hz 무결점', 'DELL', 319000, 207, NULL);
INSERT INTO monitors (module_id, screen_size, resolution, panel_type, refresh_rate, aspect_ratio) VALUES (LAST_INSERT_ID(), 24.0, 'FHD (1920x1080)', 'IPS', 100, '16:9');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@monitor, 'DELL P 27인치 FHD IPS 100Hz (높낮이 조절)', 'DELL', 325000, 207, NULL);
INSERT INTO monitors (module_id, screen_size, resolution, panel_type, refresh_rate, aspect_ratio) VALUES (LAST_INSERT_ID(), 27.0, 'FHD (1920x1080)', 'IPS', 100, '16:9');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@monitor, 'DELL P 27인치 QHD IPS 100Hz 무결점', 'DELL', 389000, 369, NULL);
INSERT INTO monitors (module_id, screen_size, resolution, panel_type, refresh_rate, aspect_ratio) VALUES (LAST_INSERT_ID(), 27.0, 'QHD (2560x1440)', 'IPS', 100, '16:9');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@monitor, 'DELL G 27인치 QHD IPS 180Hz (높낮이 조절)', 'DELL', 471000, 664, NULL);
INSERT INTO monitors (module_id, screen_size, resolution, panel_type, refresh_rate, aspect_ratio) VALUES (LAST_INSERT_ID(), 27.0, 'QHD (2560x1440)', 'IPS', 180, '16:9');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@monitor, 'DELL G 25인치 FHD IPS 280Hz 화이트', 'DELL', 453000, 581, NULL);
INSERT INTO monitors (module_id, screen_size, resolution, panel_type, refresh_rate, aspect_ratio) VALUES (LAST_INSERT_ID(), 25.0, 'FHD (1920x1080)', 'IPS', 280, '16:9');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@monitor, 'ASUS VA 24인치 FHD IPS 100Hz 무결점', 'ASUS', 263000, 207, NULL);
INSERT INTO monitors (module_id, screen_size, resolution, panel_type, refresh_rate, aspect_ratio) VALUES (LAST_INSERT_ID(), 24.0, 'FHD (1920x1080)', 'IPS', 100, '16:9');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@monitor, 'ASUS VA 24인치 FHD IPS 100Hz 화이트', 'ASUS', 259000, 207, NULL);
INSERT INTO monitors (module_id, screen_size, resolution, panel_type, refresh_rate, aspect_ratio) VALUES (LAST_INSERT_ID(), 24.0, 'FHD (1920x1080)', 'IPS', 100, '16:9');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@monitor, 'ASUS VA 24인치 FHD IPS 100Hz (높낮이 조절)', 'ASUS', 262000, 207, NULL);
INSERT INTO monitors (module_id, screen_size, resolution, panel_type, refresh_rate, aspect_ratio) VALUES (LAST_INSERT_ID(), 24.0, 'FHD (1920x1080)', 'IPS', 100, '16:9');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@monitor, 'ASUS VA 27인치 FHD IPS 100Hz 무결점', 'ASUS', 246000, 207, NULL);
INSERT INTO monitors (module_id, screen_size, resolution, panel_type, refresh_rate, aspect_ratio) VALUES (LAST_INSERT_ID(), 27.0, 'FHD (1920x1080)', 'IPS', 100, '16:9');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@monitor, 'ASUS VA 27인치 FHD IPS 100Hz (높낮이 조절)', 'ASUS', 249000, 207, NULL);
INSERT INTO monitors (module_id, screen_size, resolution, panel_type, refresh_rate, aspect_ratio) VALUES (LAST_INSERT_ID(), 27.0, 'FHD (1920x1080)', 'IPS', 100, '16:9');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@monitor, 'ASUS VA 27인치 QHD IPS 100Hz 무결점', 'ASUS', 328000, 369, NULL);
INSERT INTO monitors (module_id, screen_size, resolution, panel_type, refresh_rate, aspect_ratio) VALUES (LAST_INSERT_ID(), 27.0, 'QHD (2560x1440)', 'IPS', 100, '16:9');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@monitor, 'ASUS ROG Swift OLED 27인치 QHD OLED 480Hz 무결점', 'ASUS', 2254000, 1769, NULL);
INSERT INTO monitors (module_id, screen_size, resolution, panel_type, refresh_rate, aspect_ratio) VALUES (LAST_INSERT_ID(), 27.0, 'QHD (2560x1440)', 'OLED', 480, '16:9');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@monitor, 'ASUS ROG Swift OLED 27인치 QHD OLED 480Hz (높낮이 조절)', 'ASUS', 2312000, 1769, NULL);
INSERT INTO monitors (module_id, screen_size, resolution, panel_type, refresh_rate, aspect_ratio) VALUES (LAST_INSERT_ID(), 27.0, 'QHD (2560x1440)', 'OLED', 480, '16:9');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@monitor, 'ASUS ROG Swift OLED 32인치 4K OLED 240Hz 화이트', 'ASUS', 2184000, 1991, NULL);
INSERT INTO monitors (module_id, screen_size, resolution, panel_type, refresh_rate, aspect_ratio) VALUES (LAST_INSERT_ID(), 32.0, '4K UHD (3840x2160)', 'OLED', 240, '16:9');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@monitor, 'ASUS ROG Swift OLED 34인치 WQHD OLED 240Hz 화이트', 'ASUS', 1842000, 1189, NULL);
INSERT INTO monitors (module_id, screen_size, resolution, panel_type, refresh_rate, aspect_ratio) VALUES (LAST_INSERT_ID(), 34.0, 'WQHD (3440x1440)', 'OLED', 240, '21:9');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@monitor, 'BenQ PD 27인치 QHD IPS 60Hz 무결점', 'BenQ', 465000, 221, NULL);
INSERT INTO monitors (module_id, screen_size, resolution, panel_type, refresh_rate, aspect_ratio) VALUES (LAST_INSERT_ID(), 27.0, 'QHD (2560x1440)', 'IPS', 60, '16:9');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@monitor, 'BenQ PD 27인치 4K IPS 60Hz 화이트', 'BenQ', 730000, 498, NULL);
INSERT INTO monitors (module_id, screen_size, resolution, panel_type, refresh_rate, aspect_ratio) VALUES (LAST_INSERT_ID(), 27.0, '4K UHD (3840x2160)', 'IPS', 60, '16:9');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@monitor, 'BenQ PD 27인치 4K IPS 60Hz (높낮이 조절)', 'BenQ', 747000, 498, NULL);
INSERT INTO monitors (module_id, screen_size, resolution, panel_type, refresh_rate, aspect_ratio) VALUES (LAST_INSERT_ID(), 27.0, '4K UHD (3840x2160)', 'IPS', 60, '16:9');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@monitor, 'BenQ PD 32인치 4K IPS 60Hz (높낮이 조절)', 'BenQ', 765000, 498, NULL);
INSERT INTO monitors (module_id, screen_size, resolution, panel_type, refresh_rate, aspect_ratio) VALUES (LAST_INSERT_ID(), 32.0, '4K UHD (3840x2160)', 'IPS', 60, '16:9');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@monitor, 'BenQ MOBIUZ 27인치 QHD OLED 240Hz 무결점', 'BenQ', 1387000, 885, NULL);
INSERT INTO monitors (module_id, screen_size, resolution, panel_type, refresh_rate, aspect_ratio) VALUES (LAST_INSERT_ID(), 27.0, 'QHD (2560x1440)', 'OLED', 240, '16:9');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@monitor, 'BenQ MOBIUZ 27인치 QHD OLED 240Hz (높낮이 조절)', 'BenQ', 1381000, 885, NULL);
INSERT INTO monitors (module_id, screen_size, resolution, panel_type, refresh_rate, aspect_ratio) VALUES (LAST_INSERT_ID(), 27.0, 'QHD (2560x1440)', 'OLED', 240, '16:9');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@monitor, '필립스 Evnia 27인치 QHD IPS 180Hz 무결점', '필립스', 464000, 664, NULL);
INSERT INTO monitors (module_id, screen_size, resolution, panel_type, refresh_rate, aspect_ratio) VALUES (LAST_INSERT_ID(), 27.0, 'QHD (2560x1440)', 'IPS', 180, '16:9');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@monitor, '필립스 Evnia 27인치 QHD OLED 240Hz 무결점', '필립스', 1160000, 885, NULL);
INSERT INTO monitors (module_id, screen_size, resolution, panel_type, refresh_rate, aspect_ratio) VALUES (LAST_INSERT_ID(), 27.0, 'QHD (2560x1440)', 'OLED', 240, '16:9');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@monitor, '필립스 Evnia 34인치 WQHD OLED 175Hz (높낮이 조절)', '필립스', 1313000, 867, NULL);
INSERT INTO monitors (module_id, screen_size, resolution, panel_type, refresh_rate, aspect_ratio) VALUES (LAST_INSERT_ID(), 34.0, 'WQHD (3440x1440)', 'OLED', 175, '21:9');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@monitor, '필립스 사무용 24인치 FHD IPS 100Hz 무결점', '필립스', 221000, 207, NULL);
INSERT INTO monitors (module_id, screen_size, resolution, panel_type, refresh_rate, aspect_ratio) VALUES (LAST_INSERT_ID(), 24.0, 'FHD (1920x1080)', 'IPS', 100, '16:9');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@monitor, '필립스 사무용 24인치 FHD IPS 100Hz 화이트', '필립스', 217000, 207, NULL);
INSERT INTO monitors (module_id, screen_size, resolution, panel_type, refresh_rate, aspect_ratio) VALUES (LAST_INSERT_ID(), 24.0, 'FHD (1920x1080)', 'IPS', 100, '16:9');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@monitor, '필립스 사무용 24인치 FHD IPS 100Hz (높낮이 조절)', '필립스', 221000, 207, NULL);
INSERT INTO monitors (module_id, screen_size, resolution, panel_type, refresh_rate, aspect_ratio) VALUES (LAST_INSERT_ID(), 24.0, 'FHD (1920x1080)', 'IPS', 100, '16:9');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@monitor, '필립스 사무용 27인치 FHD IPS 100Hz 무결점', '필립스', 220000, 207, NULL);
INSERT INTO monitors (module_id, screen_size, resolution, panel_type, refresh_rate, aspect_ratio) VALUES (LAST_INSERT_ID(), 27.0, 'FHD (1920x1080)', 'IPS', 100, '16:9');

INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) VALUES (@monitor, '주연테크 사무용 27인치 4K IPS 60Hz 화이트', '주연테크', 378000, 498, NULL);
INSERT INTO monitors (module_id, screen_size, resolution, panel_type, refresh_rate, aspect_ratio) VALUES (LAST_INSERT_ID(), 27.0, '4K UHD (3840x2160)', 'IPS', 60, '16:9');

COMMIT;
