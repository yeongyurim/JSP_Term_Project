<%@ page contentType="text/html; charset=utf-8" %>
<%@ page import="java.sql.*" %>
<%@ page import="java.time.LocalDate" %>

<html>
<head>
<title>회원가입 처리</title>
</head>
<body>
	<%@ include file="dbconn.jsp" %>
	<%
		request.setCharacterEncoding("utf-8");
		
		String id = request.getParameter("id");
		String userPassword = request.getParameter("password");
		String name = request.getParameter("name");
		String year = request.getParameter("year");
		String month = request.getParameter("month");
		String day = request.getParameter("day");
		
		PreparedStatement pstmt = null;
		
		try {
			java.time.LocalDate birthLocalDate = java.time.LocalDate.of(
				    Integer.parseInt(year), 
				    Integer.parseInt(month), 
				    Integer.parseInt(day)
			);
			java.sql.Date sqlDate = java.sql.Date.valueOf(birthLocalDate);

			String sql = "INSERT INTO 회원 VALUES(?,?,?,?)";
			pstmt = conn.prepareStatement(sql);
			pstmt.setString(1, id);
			pstmt.setString(2, userPassword);
			pstmt.setDate(3, sqlDate);
			pstmt.setString(4, name);
			pstmt.executeUpdate();
			
			session.setAttribute("userId", id);
			session.setAttribute("userName", name);
			
			out.println("<script>");
			out.println("alert('" + name + "님 회원가입을 축하합니다!');");
			out.println("location.href='main.jsp';"); 
			out.println("</script>");
			
		} catch (SQLException ex) {
			out.println("<script>");
			out.println("alert('회원가입에 실패했습니다: " + ex.getMessage() + "');");
			out.println("history.back();");
			out.println("</script>");
		} finally {
			if (pstmt != null) pstmt.close();
			if (conn != null) conn.close();
		}
	%>
</body>
</html>