<%@ page contentType="text/html; charset=utf-8" %>
<%@ include file="dbconn.jsp" %>

<!DOCTYPE html>
<html>
<head>
    <link href="./resources/css/bootstrap.min.css" rel="stylesheet">
</head>
<body>
	<%@ include file="menu.jsp" %>
	<%
		if (userId == null) {
			out.println("<script>alert('로그인이 필요합니다.'); location.href='login.jsp';</script>");
			return;
		}
    	String movieCode = request.getParameter("id");
    	if (movieCode == null) {
        	out.println("<script>alert('영화 코드가 없습니다.'); history.back();</script>");
        	return;
    	}
	%>
    <div class="container mt-5">
        <h2>📅 <fmt:message key="book.select"/></h2>
        <p><fmt:message key="book.moviecode"/>: <%= movieCode %></p>
        <hr>
        
        <div class="list-group">
        <%
            PreparedStatement pstmt = null;
            ResultSet rs = null;
            try {
                // 이 영화의 상영 스케줄 조회 (현재 시간 이후의 상영만)
                String sql = "SELECT S.상영ID, S.지점명, S.상영관번호, S.상영시간, T.좌석수 " +
                             "FROM 상영 S " +
                             "JOIN 상영관 T ON S.지점명 = T.지점명 AND S.상영관번호 = T.상영관번호 " +
                             "WHERE S.영화코드 = ? AND S.상영시간 > NOW() " +
                             "ORDER BY S.상영시간";
                
                pstmt = conn.prepareStatement(sql);
                pstmt.setString(1, movieCode);
                rs = pstmt.executeQuery();
                
                if (!rs.isBeforeFirst()) {
                    out.println("<div class='alert alert-warning'>현재 예매 가능한 상영 스케줄이 없습니다.</div>");
                }

                while (rs.next()) {
                    String showId = rs.getString("상영ID");
                    String branch = rs.getString("지점명");
                    int screenNo = rs.getInt("상영관번호");
                    String time = rs.getString("상영시간");
                    int totalSeats = rs.getInt("좌석수");
        %>
            <a href="seat_selection.jsp?showId=<%= showId %>" class="list-group-item list-group-item-action d-flex justify-content-between align-items-center">
                <div>
                    <h5 class="mb-1"><%= branch %> - <%= screenNo %>관</h5>
                    <small class="text-muted"><%= time %></small>
                </div>
                <span class="badge bg-primary rounded-pill"><fmt:message key="book.selectseat"/></span>
            </a>
        <%
                }
            } catch (SQLException e) {
                out.println(e.getMessage());
            } finally {
                if (rs != null) rs.close();
                if (pstmt != null) pstmt.close();
                // conn은 include된 dbconn.jsp에서 관리한다고 가정하고 닫지 않음 (혹은 닫아도 됨)
            }
        %>
        </div>
    </div>
</body>
</html>