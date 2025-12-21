<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!DOCTYPE html>
<html lang="ko">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>유저리스트 - Nutriscan</title>
    <script src="https://cdn.tailwindcss.com"></script>
    <script src="https://unpkg.com/lucide@latest"></script>
    <style>
        @import url('https://fonts.googleapis.com/css2?family=Inter:wght@300;400;600;700&display=swap');
        body { font-family: 'Inter', sans-serif; }
        .backdrop-blur-md { backdrop-filter: blur(12px); }
    </style>
</head>
<body class="bg-slate-900 text-slate-200">

<div class="relative w-full min-h-screen bg-gradient-to-br from-slate-900 via-slate-800 to-slate-900 overflow-hidden">

    <div class="absolute inset-0">
        <div class="absolute inset-0 bg-gradient-to-t from-slate-900 via-slate-900/40 to-transparent"></div>
    </div>

    <div class="relative z-10 container mx-auto px-6 py-12 max-w-6xl">

        <div class="flex flex-col md:flex-row justify-between items-center mb-12 gap-6">
            <div class="text-center md:text-left">
                <h2 class="text-3xl font-bold text-white tracking-tight">users</h2>
                <p class="text-slate-400 mt-1">저장된 유저 데이터를 확인하고 관리합니다.</p>
            </div>

            <div class="flex gap-4">
                <a href="${pageContext.request.contextPath}/adminPage"
                   class="bg-white/5 backdrop-blur-md border border-white/10 text-white hover:bg-white/10 px-6 py-2.5 rounded-full transition-all text-sm">
                    대시보드
                </a>
                <a href="${pageContext.request.contextPath}/auth/logout"
                   class="bg-emerald-500 hover:bg-emerald-400 text-white font-semibold px-6 py-2.5 rounded-full shadow-lg transition-all text-sm transform active:scale-95">
                    로그아웃
                </a>
            </div>
        </div>

        <div class="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-3 gap-6">
            <c:forEach var="user" items="${userList}">
                <div class="group relative bg-white/5 backdrop-blur-md rounded-3xl p-6 border border-white/10 hover:border-emerald-500/30 transition-all duration-300">
                    <div class="relative space-y-4">
                        <div class="flex justify-between items-start">
                            <div class="space-y-1">
                                <h3 class="text-xl font-bold text-white">${user.nickname}</h3>
                                <p class="text-xs text-slate-500">
                                    <fmt:formatDate value="${user.created_at}" pattern="yyyy-MM-dd HH:mm"/>
                                </p>
                            </div>


                            // 유저 편집 페이지를 따로 둬야할듯
                            <div class="flex gap-2">
                                <a href="${pageContext.request.contextPath}/diet/edit/${user.user_id}"
                                   class="p-2 bg-white/5 hover:bg-white/10 text-slate-400 hover:text-white rounded-lg transition-colors border border-white/5">
                                    <i data-lucide="edit-3" class="w-4 h-4"></i>
                                </a>
                                <a href="${pageContext.request.contextPath}/diet/delete/${diet.diet_id}"
                                   onclick="return confirm('정말 삭제하시겠습니까?')"
                                   class="p-2 bg-white/5 hover:bg-red-500/20 text-slate-400 hover:text-red-400 rounded-lg transition-colors border border-white/5">
                                    <i data-lucide="trash-2" class="w-4 h-4"></i>
                                </a>
                            </div>
                        </div>

                        <div class="pt-2">
                            <div class="flex items-center gap-2 mb-4">
                                <span class="text-sm font-medium text-slate-300">칼로리</span>
                                <span class="text-xl font-bold text-emerald-400">${diet.calories}</span>
                                <span class="text-xs text-slate-500">kcal</span>
                            </div>

                            <div class="grid grid-cols-3 gap-2 text-center">
                                <div class="bg-white/5 rounded-xl py-2 border border-white/5">
                                    <p class="text-[10px] text-slate-500 uppercase">탄수화물</p>
                                    <p class="text-sm font-semibold text-slate-300">${diet.carbs}g</p>
                                </div>
                                <div class="bg-white/5 rounded-xl py-2 border border-white/5">
                                    <p class="text-[10px] text-slate-500 uppercase">단백질</p>
                                    <p class="text-sm font-semibold text-slate-300">${diet.protein}g</p>
                                </div>
                                <div class="bg-white/5 rounded-xl py-2 border border-white/5">
                                    <p class="text-[10px] text-slate-500 uppercase">지방</p>
                                    <p class="text-sm font-semibold text-slate-300">${diet.fat}g</p>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </c:forEach>
        </div>

        <c:if test="${empty dietList}">
            <div class="flex flex-col items-center justify-center py-32 space-y-4 bg-white/5 border border-dashed border-white/10 rounded-3xl">
                <p class="text-slate-400 font-medium">기록된 식단 데이터가 없습니다.</p>
                <a href="${pageContext.request.contextPath}/diet/upload" class="text-emerald-400 hover:text-emerald-300 transition-all text-sm">
                    새 식단 기록 추가하기
                </a>
            </div>
        </c:if>
    </div>

    <div class="absolute top-1/4 -left-20 w-72 h-72 bg-emerald-500/5 rounded-full blur-[100px]"></div>
    <div class="absolute bottom-1/4 -right-20 w-96 h-96 bg-cyan-500/5 rounded-full blur-[100px]"></div>
</div>

<script>
    lucide.createIcons();
</script>
</body>
</html>