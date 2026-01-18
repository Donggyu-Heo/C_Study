-- 기존에 연습용으로 만든 게 있다면 지우고 새로 시작
DROP TABLE IF EXISTS Portfolio;

-- 포트폴리오 테이블 생성
CREATE TABLE Portfolio (
    ticker TEXT PRIMARY KEY,
    amount INTEGER,
    avg_price REAL
);

-- 데이터 삽입 (나의 매수 기록)
INSERT INTO Portfolio VALUES ('AAPL', 10, 150.5);
INSERT INTO Portfolio VALUES ('TSLA', 5, 240.0);
INSERT INTO Portfolio VALUES ('NVDA', 20, 480.2);

-- 확인
SELECT * FROM Portfolio;