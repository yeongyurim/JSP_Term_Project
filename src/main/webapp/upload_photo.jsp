<%@ page contentType="text/html; charset=utf-8" %>
<html>
<head>
    <meta charset="utf-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>프로필 사진 추가</title>
    <link href="./resources/css/bootstrap.min.css" rel="stylesheet">
</head>
<body>
<div class="container py-4">
    <%@ include file="menu.jsp" %>

    <div class="row justify-content-center mt-5">
        <div class="col-md-6">
            <div class="card shadow-lg p-4">
                <h3 class="card-title text-center mb-4">🖼️ 프로필 사진 업로드</h3>
                <hr>
                
                <form action="upload_photo_process.jsp" method="post" enctype="multipart/form-data">
                    <div class="mb-4">
                        <label for="profileImage" class="form-label">**새 프로필 이미지 선택**</label>
                        <input class="form-control" type="file" id="profileImage" name="profileImage" accept="image/*" required>
                        <div id="fileHelp" class="form-text">
                            JPG, PNG 형식의 이미지 파일을 선택해 주세요. (최대 5MB)
                        </div>
                    </div>

                    <div class="d-grid gap-2">
                        <button type="submit" class="btn btn-success btn-lg">업로드 및 저장</button>
                        <a href="mypage.jsp" class="btn btn-outline-secondary">마이페이지로 돌아가기</a>
                    </div>
                </form>
                </div>
        </div>
    </div>
    
    <%-- <%@ include file="footer.jsp" %> --%>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>