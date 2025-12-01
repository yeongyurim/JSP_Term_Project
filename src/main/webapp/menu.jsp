<%@ page contentType="text/html; charset=utf-8" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%
    String lang = request.getParameter("lang");
    if (lang != null && !lang.isEmpty()) {
        session.setAttribute("language", lang);
    }

    String sessionLang = (String) session.getAttribute("language");
    if (sessionLang == null) {
        sessionLang = "ko";
        session.setAttribute("language", "ko");
    }
    
    String userId = (String) session.getAttribute("userId");
    String userName = (String) session.getAttribute("userName");
%>

<fmt:setLocale value="<%= sessionLang %>" />
<fmt:setBundle basename="bundle.message" />

<header class="d-flex flex-wrap justify-content-between py-3 mb-4 border-bottom">
    <a href="./main.jsp" class="d-flex align-items-center mb-3 mb-md-0 me-md-auto text-dark text-decoration-none">
        <span class="fs-4">🎬 <fmt:message key="site.title"/></span>
    </a>
    <ul class="nav nav-pills align-items-center">
        <li class="nav-item dropdown me-3">
            <a class="nav-link dropdown-toggle text-secondary" href="#" role="button" data-bs-toggle="dropdown">
                <fmt:message key="menu.language"/>
            </a>
            <ul class="dropdown-menu">
                <li><a class="dropdown-item" href="?lang=ko">한국어</a></li>
                <li><a class="dropdown-item" href="?lang=en">English</a></li>
            </ul>
        </li>

        <% 
            if (userId == null) { 
        %>
            <li class="nav-item"><a href="login.jsp" class="nav-link"><fmt:message key="menu.login"/></a></li>
            <li class="nav-item"><a href="registration.jsp" class="nav-link active"><fmt:message key="menu.signup"/></a></li>
        <% 
            } else { 
        %>
            <li class="nav-item me-3">
                <span class="fw-bold">
                    <fmt:message key="menu.welcome">
                        <fmt:param value="<%= userName %>"/>
                    </fmt:message>
                </span>
            </li>
            
            <li class="nav-item">
                <a href="mypage.jsp" class="nav-link"><fmt:message key="menu.mypage"/></a>
            </li>
            <li class="nav-item">
                <a href="logout.jsp" class="nav-link link-danger"><fmt:message key="menu.logout"/></a>
            </li>
        <% 
            } 
        %>
    </ul>
</header>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>