<%@ page contentType="text/html; charset=utf-8" %>
<%@ include file="dbconn.jsp" %>
<%
    String userId = (String) session.getAttribute("userId");
    String ticketId = request.getParameter("id");

    if (userId == null || ticketId == null) {
        response.sendRedirect("main.jsp");
        return;
    }

    PreparedStatement pstmt = null;
    try {
        String sql = "DELETE FROM 티켓 WHERE 티켓ID = ? AND 아이디 = ?";
        
        pstmt = conn.prepareStatement(sql);
        pstmt.setString(1, ticketId);
        pstmt.setString(2, userId);
        
        int result = pstmt.executeUpdate();

        if (result > 0) {
            out.println("<script>alert('예매가 정상적으로 취소되었습니다.'); location.href='mypage.jsp';</script>");
        } else {
            out.println("<script>alert('예매 취소에 실패했습니다. (유효하지 않은 티켓)'); history.back();</script>");
        }

    } catch (SQLException e) {
        e.printStackTrace();
        out.println("<script>alert('오류 발생'); history.back();</script>");
    } finally {
        if (pstmt != null) pstmt.close();
        if (conn != null) conn.close();
    }
%>