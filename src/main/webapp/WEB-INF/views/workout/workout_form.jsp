<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>AI 운동 코치</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="bg-light p-5">
<div class="container" style="max-width: 600px; background: white; padding: 30px; border-radius: 15px;">

    <h2 class="text-center mb-4">💪 오늘의 운동 기록</h2>
    <p class="text-muted text-center">예: "오늘 한강에서 1시간 동안 자전거 탔어"</p>

    <div class="input-group mb-3">
        <input type="text" class="form-control" id="workoutText" placeholder="운동 내용을 적어주세요">
        <button class="btn btn-primary" onclick="analyzeWorkout()">AI 분석</button>
    </div>

    <div id="loading" class="text-center" style="display:none;">
        <div class="spinner-border text-primary" role="status"></div>
        <p>AI가 운동량을 계산 중입니다...</p>
    </div>

    <form action="${pageContext.request.contextPath}/workout/save" method="post" id="saveForm" style="display:none;">
        <hr>
        <h4 class="mb-3">📊 분석 결과</h4>

        <input type="hidden" name="description" id="description">

        <div class="mb-3">
            <label class="form-label">운동 종목</label>
            <input type="text" class="form-control" name="activityName" id="activityName" required>
        </div>

        <div class="row">
            <div class="col-6 mb-3">
                <label class="form-label">시간 (분)</label>
                <input type="number" class="form-control" name="durationMin" id="durationMin">
            </div>
            <div class="col-6 mb-3">
                <label class="form-label">소모 칼로리 (kcal)</label>
                <input type="number" class="form-control" name="burnedCalories" id="burnedCalories">
            </div>
        </div>

        <button type="submit" class="btn btn-success w-100">기록 저장하기</button>
    </form>
</div>

<script>
    function analyzeWorkout() {
        var text = document.getElementById("workoutText").value;
        if(!text) { alert("내용을 입력해주세요!"); return; }

        document.getElementById("loading").style.display = "block";
        document.getElementById("saveForm").style.display = "none";

        var formData = new FormData();
        formData.append("text", text);

        fetch("${pageContext.request.contextPath}/workout/analyze", {
            method: "POST",
            body: formData
        })
            .then(response => response.json())
            .then(data => {
                document.getElementById("loading").style.display = "none";

                document.getElementById("description").value = text;
                document.getElementById("activityName").value = data.activityName;
                document.getElementById("durationMin").value = data.durationMin;
                document.getElementById("burnedCalories").value = data.burnedCalories;

                document.getElementById("saveForm").style.display = "block";
            })
            .catch(err => {
                alert("오류 발생");
                document.getElementById("loading").style.display = "none";
            });
    }
</script>
</body>
</html>