SELECT t1.과목명 AS 과목명, t2.강사이름 AS 강사이름
FROM 과목 AS t1, 강사 AS t2
WHERE t1.과목코드 IN(
    SELECT 과목코드
    FROM 수강신청
    GROUP BY 과목코드 HAVING COUNT(*) >= 3
) AND t1.강사번호 = t2.강사번호;
