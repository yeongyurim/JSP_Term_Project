-- 1. 영화관 데이터
INSERT INTO 영화관 VALUES ('CGV 평촌점', '안양', '안양시 동안구 부림동', '031-1234-5678', '윤대표');
INSERT INTO 영화관 VALUES ('CGV 범계점', '안양', '안양시 동안구 호계동', '031-4321-8765', '이대표');

-- 2. 회원 데이터 (TO_DATE 제거)
INSERT INTO 회원 VALUES ('user001', 'pass001', '2000-01-01', '홍길동');
INSERT INTO 회원 VALUES ('user002', 'pass002', '1995-05-05', '김철수');

-- 3. 영화 데이터
INSERT INTO 영화 VALUES ('M001', '극장판:체인소맨 레제편', '요시하라 타츠야', '다크 판타지', 100, '15');
INSERT INTO 영화 VALUES ('M002', '저수지의 개들', '쿠앤틴 타란티노', '범죄', 96, '19');
INSERT INTO 영화 VALUES ('M003', '헤어질 결심', '박찬욱', '멜로', 138, '15');
INSERT INTO 영화 VALUES ('M004', '에이리언:로물루스', '리들리 스콧', 'SF', 119, '15');
INSERT INTO 영화 VALUES ('M005', '올드보이', '박찬욱', '복수극', 120, '19');
INSERT INTO 영화 VALUES ('M006', '인터스텔라', '크리스토퍼 놀란', 'SF', 169, '12');

-- 4. 상영관 데이터
INSERT INTO 상영관 VALUES ('CGV 평촌점', 1, 10);
INSERT INTO 상영관 VALUES ('CGV 평촌점', 2, 10);
INSERT INTO 상영관 VALUES ('CGV 범계점', 1, 10);

-- 5. 상영 데이터 (스마트 따옴표 수정, TO_DATE 제거)
INSERT INTO 상영 VALUES ('A001', 'CGV 범계점', 1, 'M001', '2025-12-25 10:00:00');
INSERT INTO 상영 VALUES ('A002', 'CGV 평촌점', 2, 'M002', '2025-12-25 11:30:00');

-- 평촌 1관: 헤어질 결심 -> 에이리언
INSERT INTO 상영 VALUES ('A003', 'CGV 평촌점', 1, 'M003', '2025-12-25 14:00:00'); -- 헤어질 결심
INSERT INTO 상영 VALUES ('A004', 'CGV 평촌점', 1, 'M004', '2025-12-25 17:00:00'); -- 에이리언:로물루스

-- 평촌 2관: 올드보이 -> 인터스텔라 (심야)
INSERT INTO 상영 VALUES ('A005', 'CGV 평촌점', 2, 'M005', '2025-12-25 14:30:00'); -- 올드보이
INSERT INTO 상영 VALUES ('A006', 'CGV 평촌점', 2, 'M006', '2025-12-25 23:00:00'); -- 인터스텔라

-- 범계 1관: 인터스텔라 -> 헤어질 결심
INSERT INTO 상영 VALUES ('A007', 'CGV 범계점', 1, 'M006', '2025-12-25 13:00:00'); -- 인터스텔라
INSERT INTO 상영 VALUES ('A008', 'CGV 범계점', 1, 'M003', '2025-12-25 16:30:00'); -- 헤어질 결심

-- [12월 26일 다음날 스케줄]
INSERT INTO 상영 VALUES ('A009', 'CGV 평촌점', 1, 'M001', '2025-12-26 10:00:00'); -- 체인소맨
INSERT INTO 상영 VALUES ('A010', 'CGV 범계점', 1, 'M004', '2025-12-26 19:30:00'); -- 에이리언:로물루스

-- 6. 좌석 데이터
-- CGV 평촌점 1관
INSERT INTO 좌석 VALUES ('CGV 평촌점', 1, 'A', 1);
INSERT INTO 좌석 VALUES ('CGV 평촌점', 1, 'A', 2);
INSERT INTO 좌석 VALUES ('CGV 평촌점', 1, 'B', 1); 
INSERT INTO 좌석 VALUES ('CGV 평촌점', 1, 'B', 2); 
INSERT INTO 좌석 VALUES ('CGV 평촌점', 1, 'C', 1);

-- CGV 평촌점 2관
INSERT INTO 좌석 VALUES ('CGV 평촌점', 2, 'A', 1);
INSERT INTO 좌석 VALUES ('CGV 평촌점', 2, 'A', 2);
INSERT INTO 좌석 VALUES ('CGV 평촌점', 2, 'B', 1);
INSERT INTO 좌석 VALUES ('CGV 평촌점', 2, 'B', 2);
INSERT INTO 좌석 VALUES ('CGV 평촌점', 2, 'C', 1);

-- CGV 범계점 1관
INSERT INTO 좌석 VALUES ('CGV 범계점', 1, 'A', 1);
INSERT INTO 좌석 VALUES ('CGV 범계점', 1, 'A', 2);
INSERT INTO 좌석 VALUES ('CGV 범계점', 1, 'B', 1);
INSERT INTO 좌석 VALUES ('CGV 범계점', 1, 'B', 2);
INSERT INTO 좌석 VALUES ('CGV 범계점', 1, 'C', 1); 

-- [CGV 평촌점 1관] 좌석 추가
INSERT INTO 좌석 VALUES ('CGV 평촌점', 1, 'C', 2);
INSERT INTO 좌석 VALUES ('CGV 평촌점', 1, 'C', 3);
INSERT INTO 좌석 VALUES ('CGV 평촌점', 1, 'D', 1);
INSERT INTO 좌석 VALUES ('CGV 평촌점', 1, 'D', 2);
INSERT INTO 좌석 VALUES ('CGV 평촌점', 1, 'D', 3);

-- [CGV 평촌점 2관] 좌석 추가
INSERT INTO 좌석 VALUES ('CGV 평촌점', 2, 'C', 2);
INSERT INTO 좌석 VALUES ('CGV 평촌점', 2, 'C', 3);
INSERT INTO 좌석 VALUES ('CGV 평촌점', 2, 'D', 1);
INSERT INTO 좌석 VALUES ('CGV 평촌점', 2, 'D', 2);
INSERT INTO 좌석 VALUES ('CGV 평촌점', 2, 'D', 3);

-- [CGV 범계점 1관] 좌석 추가
INSERT INTO 좌석 VALUES ('CGV 범계점', 1, 'C', 2);
INSERT INTO 좌석 VALUES ('CGV 범계점', 1, 'C', 3);
INSERT INTO 좌석 VALUES ('CGV 범계점', 1, 'D', 1);
INSERT INTO 좌석 VALUES ('CGV 범계점', 1, 'D', 2);
INSERT INTO 좌석 VALUES ('CGV 범계점', 1, 'D', 3);

-- ==========================================
-- 7. 티켓(예매) 데이터 입력
-- 구조: (티켓ID, 영화코드, 상영ID, 지점명, 상영관번호, 행, 열, 아이디, [결제금액], [예매일시])
-- ==========================================

-- T001, T002: 범계점 1관, 체인소맨 (user001) - 12월 20일에 미리 예매했다고 가정
INSERT INTO 티켓 VALUES('T001', 'M001', 'A001', 'CGV 범계점', 1, 'A', 1, 'user001', '2025-12-20 10:00:00');
INSERT INTO 티켓 VALUES('T002', 'M001', 'A001', 'CGV 범계점', 1, 'A', 2, 'user001', '2025-12-20 10:00:00');

-- T003, T004: 평촌점 2관, 저수지의 개들 (user002) - 12월 21일에 예매
INSERT INTO 티켓 VALUES('T003', 'M002', 'A002', 'CGV 평촌점', 2, 'A', 1, 'user002', '2025-12-21 14:00:00');
INSERT INTO 티켓 VALUES('T004', 'M002', 'A002', 'CGV 평촌점', 2, 'A', 2, 'user002', '2025-12-21 14:00:00');

-- T005, T006: 평촌점 1관, 헤어질 결심 (user001) - 지금(NOW) 예매
INSERT INTO 티켓 VALUES('T005', 'M003', 'A003', 'CGV 평촌점', 1, 'C', 1, 'user001', NOW());
INSERT INTO 티켓 VALUES('T006', 'M003', 'A003', 'CGV 평촌점', 1, 'C', 2, 'user001', NOW());

-- T007~T009: 평촌점 2관, 인터스텔라 (user002) - 러닝타임 길어서 16000원 책정
INSERT INTO 티켓 VALUES('T007', 'M006', 'A006', 'CGV 평촌점', 2, 'D', 1, 'user002', NOW());
INSERT INTO 티켓 VALUES('T008', 'M006', 'A006', 'CGV 평촌점', 2, 'D', 2, 'user002', NOW());
INSERT INTO 티켓 VALUES('T009', 'M006', 'A006', 'CGV 평촌점', 2, 'D', 3, 'user002', NOW());

-- T010, T011: 범계점 1관, 인터스텔라 (섞어서 예매)
INSERT INTO 티켓 VALUES('T010', 'M006', 'A007', 'CGV 범계점', 1, 'A', 1, 'user001', NOW());
INSERT INTO 티켓 VALUES('T011', 'M006', 'A007', 'CGV 범계점', 1, 'D', 3, 'user002', NOW());

COMMIT;