-- 1. 영화관 테이블
CREATE TABLE 영화관 (
    지점명 VARCHAR(100) PRIMARY KEY,
    지역 VARCHAR(100),
    주소 VARCHAR(100),
    전화번호 VARCHAR(20),
    대표자명 VARCHAR(50)  -- 10은 너무 짧아 50으로 수정
);

-- 2. 상영관 테이블
CREATE TABLE 상영관 (
    지점명 VARCHAR(100),
    상영관번호 INT,          -- NUMBER -> INT
    좌석수 INT,              -- NUMBER -> INT
    PRIMARY KEY (지점명, 상영관번호),
    FOREIGN KEY (지점명) REFERENCES 영화관(지점명)
);

-- 3. 회원 테이블
CREATE TABLE 회원 (
    아이디 VARCHAR(50) PRIMARY KEY,
    비밀번호 VARCHAR(50),
    생년월일 DATE,           -- 생일은 시분초가 필요 없으니 DATE 유지
    이름 VARCHAR(50)         -- 10은 너무 짧아 50으로 수정
);

-- 4. 영화 테이블
CREATE TABLE 영화 (
    영화코드 VARCHAR(10) PRIMARY KEY, -- 코드가 길어질 수 있으니 5->10
    영화이름 VARCHAR(100),
    감독 VARCHAR(50),
    장르 VARCHAR(30),
    러닝타임 INT,            -- NUMBER -> INT
    관람등급 VARCHAR(10)     -- '15세 관람가' 등 텍스트를 고려해 10으로 수정
);

-- 5. 상영 테이블 (중요: 영화, 상영관이 먼저 있어야 함)
CREATE TABLE 상영 (
    상영ID VARCHAR(10),
    지점명 VARCHAR(100),
    상영관번호 INT,
    영화코드 VARCHAR(10),
    상영시간 DATETIME,       -- 날짜+시간이므로 DATETIME 사용
    PRIMARY KEY (상영ID),
    FOREIGN KEY (지점명, 상영관번호) REFERENCES 상영관(지점명, 상영관번호),
    FOREIGN KEY (영화코드) REFERENCES 영화(영화코드)
);

-- 6. 좌석 테이블 (중요: 상영관이 먼저 있어야 함)
CREATE TABLE 좌석 (
    지점명 VARCHAR(100),
    상영관번호 INT,
    행 VARCHAR(10),
    열 INT,
    PRIMARY KEY (지점명, 상영관번호, 행, 열),
    FOREIGN KEY (지점명, 상영관번호) REFERENCES 상영관(지점명, 상영관번호)
);

-- 7. 티켓 테이블 (가장 마지막에 생성)
CREATE TABLE 티켓 (
    티켓ID VARCHAR(30) PRIMARY KEY,
    영화코드 VARCHAR(10), 
    상영ID VARCHAR(10),
    지점명 VARCHAR(100),
    상영관번호 INT,
    행 VARCHAR(10),
    열 INT,
    아이디 VARCHAR(50),
    예매일시 DATETIME DEFAULT NOW(),
    
    FOREIGN KEY (지점명, 상영관번호, 행, 열) REFERENCES 좌석(지점명, 상영관번호, 행, 열),
    FOREIGN KEY (상영ID) REFERENCES 상영(상영ID),
    FOREIGN KEY (아이디) REFERENCES 회원(아이디)
);