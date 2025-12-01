<%@ page contentType="text/html; charset=utf-8" %>
<%@ include file="dbconn.jsp" %>
<%
	request.setCharacterEncoding("utf-8");

	String user_id = request.getParameter("id");
	String user_pw = request.getParameter("password");
	
	PreparedStatement pstmt = null;
	ResultSet rs = null;
	
	try {
		String sql = "SELECT * FROM 회원 WHERE 아이디=?";
		pstmt = conn.prepareStatement(sql);
		pstmt.setString(1, user_id);
		rs = pstmt.executeQuery();	
		
		if (rs.next()) {
			String db_pw = rs.getString("비밀번호");
			String name = rs.getString("이름");

			if (user_pw != null && db_pw.equals(user_pw)) {
				session.setAttribute("userId", user_id); 
				session.setAttribute("userName", name);
				
				response.sendRedirect("main.jsp");
			} else {
				out.println("<script>");
				out.println("alert('비밀번호가 일치하지 않습니다.');");
				out.println("history.back();");
				out.println("</script>");
			}
		} else {
			out.println("<script>");
			out.println("alert('존재하지 않는 아이디입니다.');");
			out.println("history.back();");
			out.println("</script>");
		}
		
	} catch (SQLException ex) {
		out.println("<script>");
		out.println("alert('로그인 처리 중 오류가 발생했습니다: " + ex.getMessage() + "');");
		out.println("history.back();");
		out.println("</script>");
	} finally {
		if (rs != null) try { rs.close(); } catch(SQLException ex) {}
		if (pstmt != null) try { pstmt.close(); } catch(SQLException ex) {}
		if (conn != null) try { conn.close(); } catch(SQLException ex) {}
	}
%>