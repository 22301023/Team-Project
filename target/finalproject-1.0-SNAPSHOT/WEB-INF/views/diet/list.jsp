<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!DOCTYPE html>
<html>
<head>
    <title>내 식단 기록</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="bg-light p-4">
<div class="container">
    <div class="d-flex justify-content-between align-items-center mb-4">
        <h2>📅 내 식단 기록</h2>
        <div>
            <a href="${pageContext.request.contextPath}/homepage" class="btn btn-secondary me-2">🏠 대시보드</a>
            <a href="${pageContext.request.contextPath}/diet/upload" class="btn btn-primary">+ 새 식단 기록하기</a>
        </div>
    </div>

    <div class="row">
        <c:forEach var="diet" items="${dietList}">
            <div class="col-md-4 mb-3">
                <div class="card h-100 shadow-sm">
                    <div class="card-body">
                        <div class="d-flex justify-content-between align-items-start">
                            <h5 class="card-title text-primary fw-bold">${diet.food_Name}</h5>
                            <div class="btn-group btn-group-sm">
                                <a href="${pageContext.request.contextPath}/diet/edit/${diet.diet_id}" class="btn btn-outline-secondary">수정</a>
                                <a href="${pageContext.request.contextPath}/diet/delete/${diet.diet_id}" class="btn btn-outline-danger" onclick="return confirm('정말 삭제하시겠습니까?')">삭제</a>
                            </div>
                        </div>
                        <h6 class="card-subtitle mb-2 text-muted">
                            <fmt:formatDate value="${diet.diet_date}" pattern="yyyy-MM-dd HH:mm"/>
                        </h6>
                        <p class="card-text">
                            🔥 칼로리: <strong>${diet.calories} kcal</strong><br>
                            🍚 탄수화물: ${diet.carbs}g | 🥩 단백질: ${diet.protein}g | 🥑 지방: ${diet.fat}g
                        </p>
                    </div>
                </div>
            </div>
        </c:forEach>
        <c:if test="${empty dietList}">
            <div class="col-12 text-center py-5">
                <h4 class="text-muted">아직 기록된 식단이 없어요! 😅</h4>
            </div>
        </c:if>
    </div>
</div>
</body>
</html>