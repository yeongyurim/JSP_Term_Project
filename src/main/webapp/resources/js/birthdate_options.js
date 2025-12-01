document.addEventListener('DOMContentLoaded', function() {
    
    // --- 1. 연도 및 일자 드롭다운 채우기 로직 ---
    const yearSelect = document.getElementById('birthYear');
    const daySelect = document.getElementById('birthDay');
    const monthSelect = document.getElementById('birthMonth');
    const currentYear = new Date().getFullYear();
    const minYear = currentYear - 100; // 100년 전까지 표시
    
    // 연도 채우기
    for (let year = currentYear; year >= minYear; year--) {
        const option = new Option(year, year);
        yearSelect.add(option);
    }
    
    // 월/연도 변경 시 일자 업데이트 함수
    function updateDays() {
        daySelect.innerHTML = '<option value="">-- 일 --</option>'; // 일자 초기화
        const year = yearSelect.value;
        const month = monthSelect.value;
        
        if (year && month) {
            // 해당 월의 마지막 날짜 계산 (Date 객체 사용)
            const daysInMonth = new Date(year, month, 0).getDate();
            for (let day = 1; day <= daysInMonth; day++) {
                const option = new Option(day + "일", day);
                daySelect.add(option);
            }
        }
    }
    
    yearSelect.addEventListener('change', updateDays);
    monthSelect.addEventListener('change', updateDays);


    // --- 2. 단계 전환 로직 (기존 코드 수정) ---
    document.querySelectorAll('.step-next-btn').forEach(button => {
        button.addEventListener('click', function() {
            const currentId = this.getAttribute('data-current-id');
            const targetId = this.getAttribute('data-target-id');
            
            // 현재 단계의 유효성 검사
            let isValid = true;
            
            if (currentId === 'collapseTwoHalf') {
                // 생년월일 단계의 유효성 검사
                if (!yearSelect.value || !monthSelect.value || !daySelect.value) {
                    isValid = false;
                    document.getElementById('birthFeedback').style.display = 'block';
                } else {
                    document.getElementById('birthFeedback').style.display = 'none';
                }
            } else {
                // 이름/이메일/비밀번호 등 기존 단계의 유효성 검사
                const currentInput = document.getElementById(currentId).querySelector('input, select');
                isValid = validateInput(currentInput);
            }

            if (isValid) {
                // 현재 단계를 접고 다음 단계를 펼칩니다. (부트스트랩 Collapse 기능 사용)
                const currentCollapse = new bootstrap.Collapse(document.getElementById(currentId), { toggle: true });
                currentCollapse.hide(); 
                
                const nextCollapse = new bootstrap.Collapse(document.getElementById(targetId), { toggle: true });
                nextCollapse.show();
                
                const nextInput = document.getElementById(targetId).querySelector('input, select');
                if (nextInput) {
                    nextInput.focus();
                }
            } 
            // 다른 단계의 validateInput 함수도 여기에 정의되거나 별도로 포함되어야 합니다.
        });
    });
    
    // (기존의 validateInput 함수도 그대로 필요합니다.)
    function validateInput(inputElement) {
        // ... 기존의 유효성 검사 로직 (생략) ...
        // 예: 이름 2자 이상, 이메일 형식 등
        const value = inputElement.value.trim();
        if (!value) return false;
        // 다른 유효성 검사 로직 추가...
        return true;
    }
});