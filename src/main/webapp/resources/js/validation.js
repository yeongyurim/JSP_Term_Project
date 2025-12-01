function CheckAddMember() {
    
    var form = document.addMember;
	
    // - 4~12자의 영문 대소문자와 숫자만 가능
    var id = form.id.value;
    var idRegExp = /^[a-zA-Z0-9]{4,12}$/; // 정규표현식

    if (id.length == 0 || id == "") {
        alert("아이디를 입력해주세요.");
        form.id.select();
        form.id.focus();
        return false;
    }
    
    if (!idRegExp.test(id)) {
        alert("아이디는 4~12자의 영문 대소문자와 숫자만 가능합니다.");
        form.id.select();
        form.id.focus();
        return false;
    }

	// - 8자 이상, 영문/숫자 혼용 필수
	var password = form.password.value;
	var passwordCheck = form.password_check.value; // 비밀번호 확인 필드가 있다고 가정
	var passwordRegExp = /^(?=.*[A-Za-z])(?=.*\d)[A-Za-z\d]{8,}$/; // 최소 8자, 하나 이상의 문자 및 하나의 숫자

	if (password.length == 0 || password == "") {
	   	alert("비밀번호를 입력해주세요.");
	    form.password.select();
	    form.password.focus();
	    return false;
	}

	if (!passwordRegExp.test(password)) {
	    alert("비밀번호는 영문과 숫자를 포함하여 8자 이상이어야 합니다.");
	    form.password.select();
	    form.password.focus();
	    return false;
	}
	    
	// 비밀번호 확인 검사
	if (password != passwordCheck) {
	   	alert("비밀번호가 일치하지 않습니다.");
	    form.password_check.select();
	    form.password_check.focus();
	    return false;
	}

    // - 한글 또는 영문만 허용 (특수문자, 숫자 불가)
    var name = form.name.value;
    var nameRegExp = /^[가-힣a-zA-Z]+$/;

    if (name.length == 0 || name == "") {
        alert("이름을 입력해주세요.");
        form.name.select();
        form.name.focus();
        return false;
    }

    if (!nameRegExp.test(name)) {
        alert("이름은 한글 또는 영문만 입력 가능합니다.");
        form.name.select();
        form.name.focus();
        return false;
    }

    // - select 태그나 input 태그의 값이 비어있는지 확인
    var year = form.year.value;
    var month = form.month.value;
    var day = form.day.value;

    if (year == "" || month == "" || day == "") {
        alert("생년월일을 모두 선택해주세요.");
        return false;
    }

    form.submit();
}