<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>AI 식단 분석기</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <style>
        body { background-color: #f8f9fa; padding-top: 50px; }
        .container { max-width: 600px; background: white; padding: 30px; border-radius: 15px; box-shadow: 0 0 15px rgba(0,0,0,0.1); }
        #preview { max-width: 100%; margin: 20px 0; border-radius: 10px; display: none; }
        .loading-overlay { display: none; position: fixed; top: 0; left: 0; width: 100%; height: 100%; background: rgba(255,255,255,0.8); z-index: 9999; text-align: center; padding-top: 20%; }
    </style>
</head>
<body>

<div class="container">
    <h2 class="text-center mb-4">🍽️ AI 식단 기록</h2>

    <div class="mb-3">
        <label class="form-label">음식 사진을 선택하세요</label>
        <input type="file" class="form-control" id="fileInput" accept="image/*" onchange="previewImage(event)">
    </div>

    <div class="text-center">
        <img id="preview" />
    </div>

    <div class="d-grid gap-2">
        <button class="btn btn-primary" onclick="analyzeFood()">🤖 AI 분석 시작</button>
    </div>

    <hr class="my-4">

    <form action="${pageContext.request.contextPath}/diet/save" method="post" id="saveForm" style="display:none;">
        <h4 class="mb-3">📊 분석 결과 (수정 가능)</h4>

        <div class="mb-3">
            <label class="form-label">음식 이름</label>
            <input type="text" class="form-control" name="foodName" id="foodName" required>
        </div>

        <div class="row g-2">
            <div class="col-6">
                <label class="form-label">칼로리 (kcal)</label>
                <input type="number" class="form-control" name="calories" id="calories">
            </div>
            <div class="col-6">
                <label class="form-label">탄수화물 (g)</label>
                <input type="number" step="0.1" class="form-control" name="carbs" id="carbs">
            </div>
            <div class="col-6">
                <label class="form-label">단백질 (g)</label>
                <input type="number" step="0.1" class="form-control" name="protein" id="protein">
            </div>
            <div class="col-6">
                <label class="form-label">지방 (g)</label>
                <input type="number" step="0.1" class="form-control" name="fat" id="fat">
            </div>
        </div>

        <div class="d-grid gap-2 mt-4">
            <button type="submit" class="btn btn-success">✅ 저장하기</button>
        </div>
    </form>
</div>

<div id="loading" class="loading-overlay">
    <div class="spinner-border text-primary" role="status" style="width: 3rem; height: 3rem;"></div>
    <h4 class="mt-3">AI가 이미지를 분석 중입니다...</h4>
</div>

<script>
    function previewImage(event) {
        var reader = new FileReader();
        reader.onload = function(){
            var output = document.getElementById('preview');
            output.src = reader.result;
            output.style.display = 'block';
        };
        reader.readAsDataURL(event.target.files[0]);
    }

    function analyzeFood() {
        var fileInput = document.getElementById('fileInput');
        if(fileInput.files.length === 0) {
            alert("사진을 먼저 선택해주세요!");
            return;
        }

        var formData = new FormData();
        formData.append("file", fileInput.files[0]);

        document.getElementById('loading').style.display = 'block';
        document.getElementById('saveForm').style.display = 'none';

        fetch('${pageContext.request.contextPath}/diet/analyze', {
            method: 'POST',
            body: formData
        })
            .then(response => response.json())
            .then(data => {
                document.getElementById('loading').style.display = 'none';
                if(data) {
                    document.getElementById('foodName').value = data.foodName;
                    document.getElementById('calories').value = data.calories;
                    document.getElementById('carbs').value = data.carbs;
                    document.getElementById('protein').value = data.protein;
                    document.getElementById('fat').value = data.fat;

                    document.getElementById('saveForm').style.display = 'block';
                } else {
                    alert("분석 실패: 데이터를 받아오지 못했습니다.");
                }
            })
            .catch(error => {
                console.error('Error:', error);
                document.getElementById('loading').style.display = 'none';
                alert("서버 통신 오류가 발생했습니다.");
            });
    }
</script>

</body>
</html>