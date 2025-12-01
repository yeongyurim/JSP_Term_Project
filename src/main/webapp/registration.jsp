<%@ page contentType="text/html; charset=utf-8" %>
<html>
<head>
    <meta charset="utf-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>회원가입</title>
	<link href="./resources/css/bootstrap.min.css" rel="stylesheet">
	<script type="text/javascript" src="./resources/js/birthdate_options.js"></script>
	<script type="text/javascript" src="./resources/js/validation.js"></script>
</head>
<body>
<%@ include file="menu.jsp" %>
<form name= "addMember" action="registration_process.jsp" method="POST">
<div class="container mt-5 mb-5">
    <div class="row justify-content-center">
        <div class="col-lg-7 col-md-9">
            <div class="card p-5 shadow-lg">
                <h2 class="card-title text-center mb-4 text-primary"><fmt:message key="register.register"/></h2>

                <form>
                    <div class="mb-3">
                        <label for="inputName" class="form-label"><fmt:message key="register.name"/></label>
                        <input type="text" class="form-control" id="inputName" name="name" placeholder="<fmt:message key="register.name.placeholder"/>" required>
                    </div>
                    
                    <div class="mb-3">
						<label class="form-label mb-3"><fmt:message key="register.birthdate"/></label>
            			<div class="row g-2">
                			<div class="col-md-4">
                    			<select class="form-select" id="birthYear" name="year" required>
                        			<option value="">-- <fmt:message key="register.year"/> --</option>
                        		</select>
                			</div>
                			<div class="col-md-4">
                    			<select class="form-select" id="birthMonth" name="month" required>
                        			<option value="">-- <fmt:message key="register.month"/> --</option>
                        			<% for(int i=1; i<=12; i++) { %>
                            			<option value="<%= i %>"><%= i %></option>
                        			<% } %>
                    			</select>
                			</div>
                			<div class="col-md-4">
                    			<select class="form-select" id="birthDay" name="day" data-next-step="Three" required>
                        			<option value="">-- <fmt:message key="register.day"/> --</option>
                        		</select>
                			</div>
            			</div>
            			<div class="invalid-feedback mt-2" id="birthFeedback">생년월일을 모두 선택해 주세요.</div>
					</div>

                    <div class="mb-3">
                        <label for="inputID" class="form-label"><fmt:message key="register.id"/></label>
                        <input type="text" class="form-control" id="inputID" name="id" placeholder=<fmt:message key="register.id.placeholder"/> required>
                    </div>

                    <div class="mb-3">
                        <label for="inputPassword" class="form-label"><fmt:message key="register.password"/></label>
                        <input type="password" class="form-control" id="inputPassword" name="password" placeholder=<fmt:message key="register.password.placeholder"/> required>
                    </div>

                    <div class="mb-3">
                        <label for="inputConfirmPassword" class="form-label"><fmt:message key="register.passwordcheck"/></label>
                        <input type="password" class="form-control" id="inputConfirmPassword" name="password_check" required>
                    </div>

                    <hr class="my-4">

                    <button type="button" class="btn btn-success btn-lg w-100" onclick="CheckAddMember()"><fmt:message key="register.btn"/></button>

                    <p class="text-center mt-3">
                        이미 계정이 있으신가요? <a href="./login.jsp"><fmt:message key="login.btn"/></a>
                    </p>
                </form>
                </div>
        </div>
    </div>
</div>
</form>
</body>
</html>