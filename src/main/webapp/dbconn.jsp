<%@ page import="java.sql.*" %>
<%
	Connection conn=null;
	
	String url="jdbc:mysql://localhost:3306/Cinema?characterEncoding=euckr";
	String user="root";
	String password="1234qwer";
	
	Class.forName("com.mysql.jdbc.Driver");
	conn=DriverManager.getConnection(url, user, password);
%>