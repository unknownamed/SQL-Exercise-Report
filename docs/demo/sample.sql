-- 보고서 5번 문제용 작은 합성 데이터입니다. 비어 있는 SQLite DB에서 실행합니다.
CREATE TABLE 강사 (강사번호 INTEGER PRIMARY KEY, 강사이름 TEXT NOT NULL);
CREATE TABLE 과목 (과목코드 TEXT PRIMARY KEY, 과목명 TEXT NOT NULL, 강사번호 INTEGER REFERENCES 강사);
CREATE TABLE 수강신청 (학번 INTEGER, 과목코드 TEXT REFERENCES 과목, PRIMARY KEY (학번, 과목코드));

INSERT INTO 강사 VALUES (1, '강사 A'), (2, '강사 B');
INSERT INTO 과목 VALUES ('DB', '데이터베이스', 1), ('OS', '운영체제', 2);
INSERT INTO 수강신청 VALUES (1, 'DB'), (2, 'DB'), (3, 'DB'), (1, 'OS'), (2, 'OS');
