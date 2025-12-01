<%@ page contentType="text/html; charset=utf-8" %>
<%@ include file="dbconn.jsp" %>
<%
    String showId = request.getParameter("showId");
    if (showId == null) {
        response.sendRedirect("main.jsp");
        return;
    }
    
    String branchName = "";
    int screenNo = 0;
    
    java.util.ArrayList<String> bookedSeats = new java.util.ArrayList<>();
    
    PreparedStatement pstmt = null;
    ResultSet rs = null;
    
    try {
        String sqlInfo = "SELECT 지점명, 상영관번호 FROM 상영 WHERE 상영ID = ?";
        pstmt = conn.prepareStatement(sqlInfo);
        pstmt.setString(1, showId);
        rs = pstmt.executeQuery();
        if (rs.next()) {
            branchName = rs.getString("지점명");
            screenNo = rs.getInt("상영관번호");
        }
        rs.close(); pstmt.close();

        String sqlBooked = "SELECT 행, 열 FROM 티켓 WHERE 상영ID = ?";
        pstmt = conn.prepareStatement(sqlBooked);
        pstmt.setString(1, showId);
        rs = pstmt.executeQuery();
        while(rs.next()) {
            bookedSeats.add(rs.getString("행") + "-" + rs.getInt("열"));
        }
    } catch(Exception e) { e.printStackTrace(); }
%>
<!DOCTYPE html>
<html>
<head>
	<link href="./resources/css/bootstrap.min.css" rel="stylesheet">
    <style>
        .seat-btn { width: 50px; height: 50px; margin: 5px; }
    </style>
</head>
<body>
<%@ include file="menu.jsp" %>
<%
	if (userId == null) {
		out.println("<script>alert('로그인이 필요합니다.'); location.href='login.jsp';</script>");
		return;
	}
%>
<div class="container mt-5 text-center">
    <h2>💺 <fmt:message key="select.seat"/></h2>
    <p><%= branchName %> <%= screenNo %>관 / <span class="badge bg-secondary">SCREEN</span></p>
    <hr>

    <form action="process_booking.jsp" method="post">
        <input type="hidden" name="showId" value="<%= showId %>">
        <input type="hidden" name="branch" value="<%= branchName %>">
        <input type="hidden" name="screen" value="<%= screenNo %>">
        
        <div class="d-flex justify-content-center flex-wrap" style="max-width: 600px; margin: 0 auto;">
        <%
            // 3. 해당 상영관의 전체 좌석을 가져와서 뿌리기
            try {
                // 좌석을 행, 열 순서대로 정렬해서 가져옴
                String sqlSeats = "SELECT 행, 열 FROM 좌석 WHERE 지점명=? AND 상영관번호=? ORDER BY 행, 열";
                pstmt = conn.prepareStatement(sqlSeats);
                pstmt.setString(1, branchName);
                pstmt.setInt(2, screenNo);
                rs = pstmt.executeQuery();
                
                String currentRow = "";
                
                while(rs.next()) {
                    String row = rs.getString("행");
                    int col = rs.getInt("열");
                    String seatKey = row + "-" + col; // "A-1" 형태
                    
                    // 행이 바뀔 때마다 줄바꿈용 div 추가 (UI 정렬용)
                    if (!row.equals(currentRow)) {
                        if (!currentRow.equals("")) out.println("<div class='w-100'></div>");
                        currentRow = row;
                    }
                    
                    // 예약 여부 확인
                    boolean isBooked = bookedSeats.contains(seatKey);
                    
                    if (isBooked) {
        %>
                        <button type="button" class="btn btn-secondary seat-btn" disabled><%= row %><%= col %></button>
        <%
                    } else {
        %>
                        <input type="radio" class="btn-check" name="selectedSeat" id="seat<%= seatKey %>" value="<%= seatKey %>" required>
                        <label class="btn btn-outline-primary seat-btn" for="seat<%= seatKey %>"><%= row %><%= col %></label>
        <%
                    }
                }
            } catch(Exception e) { e.printStackTrace(); }
            finally { if(rs!=null) rs.close(); if(pstmt!=null) pstmt.close(); if(conn!=null) conn.close(); }
        %>
        </div>
        
        <div class="mt-4">
            <button type="submit" class="btn btn-success btn-lg"><fmt:message key="select.done"/></button>
        </div>
    </form>
</div>
</body>
</html>