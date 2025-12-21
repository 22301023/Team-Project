<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!DOCTYPE html>
<html>
<head>
    <title>운동 기록 목록</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="bg-light p-4">
<div class="container">
    <div class="d-flex justify-content-between align-items-center mb-4">
        <h2>🏋️ 내 운동 로그</h2>
        <div>
            <a href="${pageContext.request.contextPath}/" class="btn btn-secondary me-2">🏠 대시보드</a>
            <a href="${pageContext.request.contextPath}/diet/list" class="btn btn-outline-dark me-2">식단 보기</a>
            <a href="${pageContext.request.contextPath}/workout/write" class="btn btn-primary">+ 운동 기록</a>
        </div>
    </div>

    <div class="row">
        <c:forEach var="workout" items="${workoutList}">
            <div class="col-md-4 mb-3">
                <div class="card shadow-sm border-left-primary">
                    <div class="card-body">
                        <div class="d-flex justify-content-between align-items-start">
                            <div>
                                <span class="badge bg-info mb-2">${workout.activityName}</span>
                                <h5 class="card-title">${workout.burnedCalories} kcal 소모 🔥</h5>
                            </div>
                            <div class="btn-group btn-group-sm">
                                <a href="${pageContext.request.contextPath}/workout/edit/${workout.workoutId}" class="btn btn-outline-secondary">수정</a>
                                <a href="${pageContext.request.contextPath}/workout/delete/${workout.workoutId}" class="btn btn-outline-danger" onclick="return confirm('정말 삭제하시겠습니까?')">삭제</a>
                            </div>
                        </div>
                        <p class="card-text text-muted">"${workout.description}"</p>
                        <small class="text-secondary">
                            ⏱ ${workout.durationMin}분 |
                            <fmt:formatDate value="${workout.workoutDate}" pattern="yyyy-MM-dd HH:mm"/>
                        </small>
                    </div>
                </div>
            </div>
        </c:forEach>

        <c:if test="${empty workoutList}">
            <div class="col-12 text-center py-5">
                <h4 class="text-muted">아직 기록된 운동이 없어요! 💪</h4>
            </div>
        </c:if>
    </div>
</div>
</body>
</html>