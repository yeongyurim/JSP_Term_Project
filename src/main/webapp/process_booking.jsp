<%@ page contentType="text/html; charset=utf-8" %>
<%@ include file="dbconn.jsp" %>
<%
    request.setCharacterEncoding("utf-8");

    // 세션에서 로그인한 사용자 ID 가져오기
    String userId = (String) session.getAttribute("userId");
    if (userId == null) {
        response.sendRedirect("login.jsp");
        return;
    }

    String showId = request.getParameter("showId");
    String branch = request.getParameter("branch");
    String screen = request.getParameter("screen");
    String seatKey = request.getParameter("selectedSeat"); // "A-1" 형태

    if (seatKey == null) {
        out.println("<script>alert('좌석을 선택해주세요.'); history.back();</script>");
        return;
    }

    // "A-1"을 분리해서 행("A")과 열(1)로 나눔
    String[] parts = seatKey.split("-");
    String row = parts[0];
    int col = Integer.parseInt(parts[1]);

    // 티켓 ID 생성 (간단하게 현재 시간 사용, 실무에선 UUID나 시퀀스 사용)
    String ticketId = "T" + System.currentTimeMillis();

    PreparedStatement pstmt = null;
    
    try {
        // 티켓 테이블에 저장
        String sql = "INSERT INTO 티켓 (티켓ID, 영화코드, 상영ID, 지점명, 상영관번호, 행, 열, 아이디) " +
                     "VALUES (?, (SELECT 영화코드 FROM 상영 WHERE 상영ID=?), ?, ?, ?, ?, ?, ?)";
        
        pstmt = conn.prepareStatement(sql);
        pstmt.setString(1, ticketId);
        pstmt.setString(2, showId); // 서브쿼리용 파라미터
        pstmt.setString(3, showId);
        pstmt.setString(4, branch);
        pstmt.setInt(5, Integer.parseInt(screen));
        pstmt.setString(6, row);
        pstmt.setInt(7, col);
        pstmt.setString(8, userId);
        
        pstmt.executeUpdate();
        
        // 예매 성공 후 마이페이지나 메인으로 이동
        out.println("<script>alert('예매가 완료되었습니다!'); location.href='mypage.jsp';</script>");
        
    } catch (SQLException e) {
        // 이미 누가 1초 차이로 먼저 예매했을 경우 에러 처리 (Duplicate Key)
        out.println("<script>alert('이미 예약된 좌석이거나 오류가 발생했습니다.'); history.back();</script>");
        e.printStackTrace();
    } finally {
        if (pstmt != null) pstmt.close();
        if (conn != null) conn.close();
    }
%>