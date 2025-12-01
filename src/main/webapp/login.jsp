<%@ page contentType="text/html; charset=utf-8" %>
<html>
<head>
    <meta charset="utf-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <link href="./resources/css/bootstrap.min.css" rel="stylesheet">
</head>
<body>
<%@ include file="menu.jsp" %>
<form action="login_process.jsp" method="POST">
<div class="container mt-5">
    <div class="row justify-content-center">
        <div class="col-md-6">
            <div class="card p-4 shadow">
                <h3 class="card-title text-center mb-4"><fmt:message key="login.title"/></h3>
                <form>
                    <div class="mb-3">
                        <label for="inputID" class="form-label"><fmt:message key="login.id"/></label>
                        <input type="text" class="form-control" id="inputID" name="id" required>
                    </div>
                    <div class="mb-3">
                        <label for="inputPassword" class="form-label"><fmt:message key="login.password"/></label>
                        <input type="password" class="form-control" id="inputPassword" name="password" required>
                    </div>
                    <button type="submit" class="btn btn-primary w-100"><fmt:message key="login.btn"/></button>
                    <hr>
                    <p class="text-center mt-3">
                        <a href="./registration.jsp"><fmt:message key="login.register"/></a>
                    </p>
                </form>
                </div>
        </div>
    </div>
</div>
</form>
</body>
</html>