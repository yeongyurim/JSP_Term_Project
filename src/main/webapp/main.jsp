<%@ page contentType="text/html; charset=utf-8" %>
<%@ page import="java.sql.*" %>
<%@ page import="java.util.ArrayList" %>
<html>
<head>
<link href="./resources/css/bootstrap.min.css" rel="stylesheet">
<style>
.movie-poster {
    width: 100%;
    height: 380px;
    object-fit: cover;
}
.movie-card {
    border: 1px solid #dee2e6;
    height: 100%;
    margin: 0 5px; /* 카드 사이 간격 */
}
.carousel-inner .row {
    display: flex;
}
.carousel-inner .carousel-item {
    padding: 0 40px; /* 좌우 화살표 공간 확보 */
}
</style>
</head>
<body>
<div class="container py-4">
    <%@ include file="menu.jsp" %>
    
    <div class="p-5 mb-4 bg-dark text-white rounded-3 shadow">
        <h1 class="display-5 fw-bold"><fmt:message key="main.title"/> 🍿</h1>
    </div>
    
    <%@ include file="dbconn.jsp" %>
    
    <div id="movieCarousel" class="carousel slide" data-bs-ride="carousel" data-bs-interval="5000">
        <div class="carousel-inner">
        <%
            PreparedStatement pstmt = null;
            ResultSet rs = null;
            int count = 0; // 영화 수를 세기 위한 카운터
            boolean isFirstItem = true; // 첫 번째 캐러셀 아이템을 'active'로 설정하기 위한 플래그
            
            try {
                String sql = "SELECT * FROM 영화 ORDER BY 영화코드";
                pstmt = conn.prepareStatement(sql);
                rs = pstmt.executeQuery();
                
                while (rs.next()) {
                    if (count % 3 == 0) {
                        if (count > 0) {
                            out.println("</div></div>"); // 이전 carousel-item 닫기
                        }
                        String activeClass = isFirstItem ? " active" : "";
                        out.println("<div class='carousel-item" + activeClass + "'>");
                        out.println("<div class='row'>"); // 3개 영화 카드를 담을 row 시작
                        isFirstItem = false;
                    }
        %>
                    <div class="col-lg-4 col-md-4 mb-4">
                        <div class="card h-100 movie-card">
                            <img src="./resources/images/<%= rs.getString("영화코드") %>.jpg" class="card-img-top movie-poster" alt="<%= rs.getString("영화이름") %> 포스터">
                            <div class="card-body d-flex flex-column">
                                <h5 class="card-title text-truncate"><b><%= rs.getString("영화이름") %></b></h5>
                                <p class="text-muted small mb-1"><%= rs.getString("감독") %></p>
                                <p class="mb-2"><span class="badge bg-secondary"><%= rs.getString("장르") %></span></p>
                                <div class="mt-auto">
                                    <a href="./book.jsp?id=<%= rs.getString("영화코드") %>"
                                        class="btn btn-primary btn-sm w-100" role="button">
                                        🎫 <fmt:message key="book.btn"/>
                                    </a>
                                </div>
                            </div>
                        </div>
                    </div>
        <%
                    count++;
                } // end while
                if (count > 0) {
                    out.println("</div></div>");
                }
                
            } catch (SQLException ex) {
                out.println("<div class='alert alert-danger' role='alert'>데이터베이스 오류: " + ex.getMessage() + "</div>");
            } finally {
                try {
                    if (rs != null) rs.close();
                    if (pstmt != null) pstmt.close();
                    if (conn != null) conn.close(); 
                } catch (SQLException ex) {
                    out.println("<div class='alert alert-warning' role='alert'>자원 해제 중 오류 발생: " + ex.getMessage() + "</div>");
                }
            }
        %>
        </div>
        
        <button class="carousel-control-prev" type="button" data-bs-target="#movieCarousel" data-bs-slide="prev">
            <span class="carousel-control-prev-icon" aria-hidden="true"></span>
            <span class="visually-hidden">Previous</span>
        </button>
        <button class="carousel-control-next" type="button" data-bs-target="#movieCarousel" data-bs-slide="next">
            <span class="carousel-control-next-icon" aria-hidden="true"></span>
            <span class="visually-hidden">Next</span>
        </button>
    </div>
    
    <%@ include file="footer.jsp" %>
</div>
</body>
</html>