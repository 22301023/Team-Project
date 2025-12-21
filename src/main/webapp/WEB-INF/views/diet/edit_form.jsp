<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>식단 수정</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="bg-light p-5">
<div class="container" style="max-width: 600px; background: white; padding: 30px; border-radius: 15px;">
    <h3 class="text-center mb-4">✏️ 식단 정보 수정</h3>

    <form action="${pageContext.request.contextPath}/diet/edit/save" method="post">
        <input type="hidden" name="dietId" value="${diet.dietId}">

        <div class="mb-3">
            <label class="form-label">음식 이름</label>
            <input type="text" class="form-control" name="foodName" value="${diet.foodName}" required>
        </div>

        <div class="row g-2">
            <div class="col-6">
                <label class="form-label">칼로리 (kcal)</label>
                <input type="number" class="form-control" name="calories" value="${diet.calories}">
            </div>
            <div class="col-6">
                <label class="form-label">탄수화물 (g)</label>
                <input type="number" step="0.1" class="form-control" name="carbs" value="${diet.carbs}">
            </div>
            <div class="col-6">
                <label class="form-label">단백질 (g)</label>
                <input type="number" step="0.1" class="form-control" name="protein" value="${diet.protein}">
            </div>
            <div class="col-6">
                <label class="form-label">지방 (g)</label>
                <input type="number" step="0.1" class="form-control" name="fat" value="${diet.fat}">
            </div>
        </div>

        <div class="d-grid gap-2 mt-4">
            <button type="submit" class="btn btn-warning">수정 완료</button>
            <a href="${pageContext.request.contextPath}/diet/list" class="btn btn-secondary">취소</a>
        </div>
    </form>
</div>
</body>
</html>