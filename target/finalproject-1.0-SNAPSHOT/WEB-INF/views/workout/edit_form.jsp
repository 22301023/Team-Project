<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>운동 기록 수정</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="bg-light p-5">
<div class="container" style="max-width: 600px; background: white; padding: 30px; border-radius: 15px;">
    <h3 class="text-center mb-4">✏️ 운동 기록 수정</h3>

    <form action="${pageContext.request.contextPath}/workout/edit/save" method="post">
        <input type="hidden" name="workoutId" value="${workout.workoutId}">

        <div class="mb-3">
            <label class="form-label">운동 메모</label>
            <input type="text" class="form-control" name="description" value="${workout.description}">
        </div>

        <div class="mb-3">
            <label class="form-label">운동 종목</label>
            <input type="text" class="form-control" name="activityName" value="${workout.activityName}" required>
        </div>

        <div class="row">
            <div class="col-6 mb-3">
                <label class="form-label">시간 (분)</label>
                <input type="number" class="form-control" name="durationMin" value="${workout.durationMin}">
            </div>
            <div class="col-6 mb-3">
                <label class="form-label">소모 칼로리 (kcal)</label>
                <input type="number" class="form-control" name="burnedCalories" value="${workout.burnedCalories}">
            </div>
        </div>

        <div class="d-grid gap-2 mt-4">
            <button type="submit" class="btn btn-warning">수정 완료</button>
            <a href="${pageContext.request.contextPath}/workout/list" class="btn btn-secondary">취소</a>
        </div>
    </form>
</div>
</body>
</html>