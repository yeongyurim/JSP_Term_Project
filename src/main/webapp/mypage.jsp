<%@ page contentType="text/html; charset=utf-8" %>
<%@ page import="java.sql.*" %>
<%@ page import="java.io.File" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!DOCTYPE html>
<html>
<head>
    <title>마이페이지</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <style>
        .profile-img-container {
            width: 100px;
            height: 100px;
            border-radius: 50%;
            overflow: hidden;
            background-color: #e9ecef;
            display: inline-flex;
            align-items: center;
            justify-content: center;
            margin-right: 15px;
            box-shadow: 0 0 5px rgba(0,0,0,0.1);
        }
        .profile-img {
            width: 100%;
            height: 100%;
            object-fit: cover;
        }
    </style>
</head>
<body>
    <%@ include file="menu.jsp" %>
    <%@ include file="dbconn.jsp" %>

    <%
        if (userId == null) {
            out.println("<script>alert('로그인이 필요합니다.'); location.href='login.jsp';</script>");
            return;
        }
        String finalImagePath = "resources/images/default_profile.png"; // 기본 이미지
        String imageDirectory = application.getRealPath("resources/images");
        
        String[] extensions = {".png", ".jpg", ".jpeg", ".gif"};
        
        for (String ext : extensions) {
            File profileFile = new File(imageDirectory, userId + ext);
            if (profileFile.exists()) {
                finalImagePath = "resources/images/" + userId + ext;
                break;
            }
        }
    %>
    
    <div class="container py-5">
        
        <div class="bg-white p-4 rounded mb-5 shadow-sm">
            <div class="d-flex align-items-center">
                
                <div class="profile-img-container">
                    <img src="<%= finalImagePath %>" class="profile-img" alt="프로필 사진">
                </div>
                
                <div>
                    <p class="h5 mb-1">
                        <strong><fmt:message key="mypage.name"/>:</strong> <%= userName != null ? userName : "Guest" %>
                    </p>
                    <p class="text-muted mb-3">
                        <strong><fmt:message key="mypage.id"/>:</strong> <%= userId %>
                    </p>
                    <a href="upload_photo.jsp" class="btn btn-sm btn-outline-primary">사진 추가/변경</a>
                </div>
            </div>
        </div>

        <h4 class="mb-3">🎟️ <fmt:message key="mypage.bookinglist"/></h4>
        
        <table class="table table-hover table-bordered align-middle text-center">
            <thead class="table-dark">
                <tr>
                    <th><fmt:message key="mypage.date"/></th>
                    <th><fmt:message key="mypage.moviename"/></th>
                    <th><fmt:message key="mypage.screen"/></th>
                    <th><fmt:message key="mypage.seat"/></th>
                    <th><fmt:message key="mypage.manage"/></th>
                </tr>
            </thead>
            <tbody>
            <%
                PreparedStatement pstmt = null;
                ResultSet rs = null;
                boolean hasBookings = false; 
                try {
                    // SQL 로직은 기존대로 유지 (예약 목록은 DB가 필요하므로)
                    String sql = "SELECT T.티켓ID, T.예매일시, " +
                                 "       T.지점명, T.상영관번호, T.행, T.열, " +
                                 "       M.영화이름, S.상영시간 " +
                                 "FROM 티켓 T " +
                                 "JOIN 상영 S ON T.상영ID = S.상영ID " +
                                 "JOIN 영화 M ON S.영화코드 = M.영화코드 " +
                                 "WHERE T.아이디 = ? " +
                                 "ORDER BY T.예매일시 DESC";

                    pstmt = conn.prepareStatement(sql);
                    pstmt.setString(1, userId);
                    rs = pstmt.executeQuery();

                    while (rs.next()) {
                        hasBookings = true;
                        String ticketId = rs.getString("티켓ID");
                        String date = rs.getString("예매일시").substring(0, 16);
                        String title = rs.getString("영화이름");
                        String branch = rs.getString("지점명");
                        int screen = rs.getInt("상영관번호");
                        String showTime = rs.getString("상영시간").substring(0, 5); 
                        String seat = rs.getString("행") + rs.getInt("열") + "번";
            %>
                <tr>
                    <td><small class="text-muted"><%= date %></small></td>
                    <td class="fw-bold text-start ps-4"><%= title %></td>
                    <td>
                        <span class="d-block"><%= branch %> <%= screen %>관</span>
                        <small class="text-primary"><%= showTime %></small>
                    </td>
                    <td><span class="badge bg-secondary"><%= seat %></span></td>
                    <td>
                        <button onclick="cancelTicket('<%= ticketId %>')" class="btn btn-sm btn-outline-danger"><fmt:message key="mypage.cancel"/></button>
                    </td>
                </tr>
            <%
                    }

                    if (!hasBookings) {
            %>
                        <tr>
                            <td colspan="5" class="p-4 text-muted">예매된 티켓이 없습니다.</td>
                        </tr>
            <%
                    }
                } catch (SQLException e) {
                    out.println("<tr><td colspan='5'>데이터 조회 중 오류: " + e.getMessage() + "</td></tr>");
                } finally {
                    // 예매 목록 조회를 위한 자원 해제
                    if (rs != null) rs.close();
                    if (pstmt != null) pstmt.close();
                    // conn은 dbconn.jsp에서 관리
                }
            %>
            </tbody>
        </table>
    </div>

    <script>
        function cancelTicket(ticketId) {
            if (confirm("정말로 이 예매를 취소하시겠습니까?")) {
                location.href = "process_cancel.jsp?id=" + ticketId;
            }
        }
    </script>
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>