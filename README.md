# SQL 실습 보고서

**창원대학교 데이터베이스 개론 수업에서 진행한 MariaDB SQL 실습 보고서입니다.**

학생·강사·과목·수강신청 테이블을 만들고, 데이터 삽입부터 조회·집계·수정·삭제까지 쿼리와 실행 결과를 기록했습니다.

## 실행 예시 · 세 명 이상 신청한 과목 찾기

데이터베이스 과목에 3명, 운영체제 과목에 2명이 신청한 예시입니다. 보고서 5번의 쿼리는 과목별 인원을 세고, 기준을 만족한 과목만 강사와 연결합니다. 아래 명령은 Python 표준 라이브러리의 임시 SQLite DB에서 같은 SELECT를 실행합니다.

```sh
python docs/demo/run.py
```

```text
데이터베이스 | 강사 A
```

[실행할 SELECT](docs/demo/query.sql) · [합성 입력 데이터](docs/demo/sample.sql) · [MariaDB 원래 실행 결과](docs/sql-report.md)

`MariaDB` · `SQL` · `HeidiSQL`

[쿼리와 실행 결과 전체](LEARNING-NOTES.md) · [제출 보고서 PDF](docs/보고서.pdf)

## 신청 한 건이 추가되면 조회 결과는 언제 바뀔까요?

기준은 **신청 세 건 이상인 과목과 그 강사**입니다. 예제 데이터에는 데이터베이스 과목 신청이 세 건, 운영체제 신청이 두 건 있습니다. 실행 결과가 `데이터베이스 | 강사 A` 한 줄인 이유는 안쪽 쿼리가 먼저 수강신청을 과목 코드별로 묶어 `HAVING COUNT(*) >= 3`을 적용하기 때문입니다. 바깥 쿼리는 통과한 과목의 강사번호를 강사 테이블과 연결합니다.

같은 임시 DB에 운영체제 신청을 한 건 추가하면 운영체제도 기준에 도달해 **운영체제 | 강사 B**가 결과에 포함됩니다. 이 실험은 행을 걸러내는 조건과 그룹을 집계한 뒤 적용하는 조건의 차이를 보여줍니다. 신청자와 과목 코드가 같은 행을 중복 삽입하는 경우는 두 열의 복합 기본 키가 막습니다. [합성 데이터와 키 정의](docs/demo/sample.sql) · [조회문](docs/demo/query.sql) · [임시 DB 실행기](docs/demo/run.py)

## 데이터 구조

```mermaid
erDiagram
    INSTRUCTOR ||--o{ COURSE : teaches
    STUDENT ||--o{ ENROLLMENT : enrolls
    COURSE ||--o{ ENROLLMENT : contains
    STUDENT {
        int student_id PK
        varchar name
        varchar major
        int year
    }
    INSTRUCTOR {
        int instructor_id PK
        varchar name
    }
    COURSE {
        varchar course_code PK
        int instructor_id FK
        int credits
    }
    ENROLLMENT {
        int enrollment_id PK
        int student_id FK
        varchar course_code FK
        char grade
    }
```

다이어그램의 `STUDENT`, `INSTRUCTOR`, `COURSE`, `ENROLLMENT`는 보고서의 `학생`, `강사`, `과목`, `수강신청`에 대응합니다.

## 실습 내용

| 단계 | 확인할 내용 |
| --- | --- |
| 테이블 생성 | PK, FK, NOT NULL, CHECK, DEFAULT |
| 데이터 준비 | 각 테이블의 INSERT 문과 입력 결과 |
| 조건 조회 | WHERE와 ORDER BY |
| 중복·서브쿼리 | DISTINCT와 하위 쿼리 |
| 집계 | GROUP BY와 HAVING |
| 수정 | NULL 조건에 따른 UPDATE |
| 관계 조회 | 과목·강사·수강 인원 연결 |
| 삭제 | 수강하지 않은 학생을 찾는 DELETE |

## 읽고 재현하는 순서

1. [보고서](LEARNING-NOTES.md)의 DDL에서 스키마를 확인합니다.
2. DML 예시로 실습 데이터를 준비합니다.
3. 각 문제의 쿼리와 결과 표를 비교합니다.

보고서는 학습 과정 중 변경된 스키마와 쿼리를 함께 기록한 문서입니다. 최종 DDL에는 `성적` 필드가 이미 있으므로, 뒤의 `ALTER TABLE` 추가 단계까지 그대로 중복 실행하지 않도록 확인합니다.

## 조회 예시

```sql
SELECT 학번, 이름, 전공, 학년
FROM 학생
WHERE 학년 = 3
ORDER BY 학번;
```

실제 과제 쿼리와 결과는 [전체 보고서](LEARNING-NOTES.md)에서 확인할 수 있습니다.
