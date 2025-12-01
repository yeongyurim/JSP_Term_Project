<%@page import="java.io.IOException"%>
<%@ page contentType="text/html; charset=utf-8" %>
<%@ page import="com.oreilly.servlet.*" %>
<%@ page import="com.oreilly.servlet.multipart.*" %>
<%@ page import="java.io.File" %>
<%@ page import="java.util.Enumeration" %>
<%@ page import="java.sql.*" %>  
<%@ page import="dao.MyRenamePolicy" %>
<%
	String userId = (String) session.getAttribute("userId");
	
	if (userId == null) {
    	out.println("<script>alert('로그인이 필요합니다.'); location.href='login.jsp';</script>");
    	return;
	}
	String saveDirectory = "/Users/yeongyurim/eclipse-workspace/JSPTermProject/src/main/webapp/resources/images"; 
	int maxPostSize = 5 * 1024 * 1024; // 5MB
	
    boolean uploadSuccess = false;
    
    File saveDir = new File(saveDirectory);
    if (!saveDir.exists()) {
        saveDir.mkdirs();
    }
    
	try {
		MyRenamePolicy policy = new MyRenamePolicy(userId); 
		MultipartRequest multi = new MultipartRequest(request, saveDirectory, 
				maxPostSize, "utf-8", policy);
		Enumeration files = multi.getFileNames();
        String fileInputName = (String) files.nextElement(); 
		String storedFileName = multi.getFilesystemName(fileInputName); // 저장된 최종 파일명
		if (storedFileName != null) {
			uploadSuccess = true;
		} else {
            uploadSuccess = false; 
        }
    } catch (IOException e) {
        out.println("<script>alert('파일 처리 중 오류가 발생했습니다: " + e.getMessage().replace("'", "\\'") + "'); location.href='mypage.jsp';</script>");
    } catch (Exception e) {
        out.println("<script>alert('업로드 처리 중 알 수 없는 오류가 발생했습니다: " + e.getMessage().replace("'", "\\'") + "'); location.href='mypage.jsp';</script>");
    } 
    if (uploadSuccess) {
        out.println("<script>alert('프로필 사진이 성공적으로 업데이트되었습니다.'); location.href='mypage.jsp';</script>");
    } else {
        out.println("<script>alert('파일 업로드에 실패했거나 파일이 선택되지 않았습니다.'); location.href='mypage.jsp';</script>");
    }
%>