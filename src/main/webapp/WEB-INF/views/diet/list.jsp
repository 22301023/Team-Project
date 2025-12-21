<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!DOCTYPE html>
<html lang="ko">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>내 식단 기록 - Nutriscan</title>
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

    <div class="absolute inset-0 pointer-events-none">
        <div class="absolute top-1/4 -left-20 w-96 h-96 bg-emerald-500/10 rounded-full blur-[100px]"></div>
        <div class="absolute bottom-1/4 -right-20 w-96 h-96 bg-teal-500/10 rounded-full blur-[100px]"></div>
    </div>

    <div class="relative z-10 max-w-7xl mx-auto px-6 py-10">

        <div class="flex flex-col md:flex-row justify-between items-center mb-10 gap-4">
            <div>
                <h2 class="text-3xl font-bold bg-clip-text text-transparent bg-gradient-to-r from-emerald-400 to-teal-400">
                    🥗 식단 갤러리
                </h2>
                <p class="text-slate-400 mt-2 text-sm">AI가 분석한 당신의 건강한 식단입니다.</p>
            </div>

            <div class="flex items-center gap-3">
                <a href="${pageContext.request.contextPath}/"
                   class="px-4 py-2 rounded-xl bg-white/5 hover:bg-white/10 border border-white/10 text-slate-300 text-sm font-medium transition-all backdrop-blur-md">
                    🏠 홈으로
                </a>
                <a href="${pageContext.request.contextPath}/workout/list"
                   class="px-4 py-2 rounded-xl bg-white/5 hover:bg-white/10 border border-white/10 text-slate-300 text-sm font-medium transition-all backdrop-blur-md">
                    🏋️ 운동 보기
                </a>
                <a href="${pageContext.request.contextPath}/diet/upload"
                   class="flex items-center gap-2 px-5 py-2.5 rounded-xl bg-gradient-to-r from-emerald-500 to-teal-600 hover:from-emerald-400 hover:to-teal-500 text-white text-sm font-bold shadow-lg shadow-emerald-500/20 transition-all transform hover:scale-105">
                    <i data-lucide="camera" class="w-4 h-4"></i>
                    식단 추가
                </a>
            </div>
        </div>

        <div class="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-3 gap-6">
            <c:forEach var="diet" items="${dietList}">
                <div class="group relative bg-white/5 backdrop-blur-md border border-white/10 rounded-3xl overflow-hidden hover:bg-white/10 transition-all duration-300 hover:-translate-y-1 hover:shadow-xl hover:shadow-emerald-500/10">

                    <div class="relative h-48 w-full overflow-hidden">
                        <c:choose>
                            <c:when test="${not empty diet.imageUrl}">
                                <img src="${pageContext.request.contextPath}/resources/uploads/${diet.imageUrl}" alt="Food" class="w-full h-full object-cover transition-transform duration-500 group-hover:scale-110">
                            </c:when>
                            <c:otherwise>
                                <div class="w-full h-full bg-slate-800 flex items-center justify-center text-slate-600">
                                    <i data-lucide="image" class="w-12 h-12"></i>
                                </div>
                            </c:otherwise>
                        </c:choose>

                        <div class="absolute top-4 left-4">
                            <span class="px-3 py-1 rounded-full bg-black/50 backdrop-blur-md border border-white/10 text-white text-xs font-bold">
                                    ${diet.mealType}
                            </span>
                        </div>
                    </div>

                    <div class="p-5">
                        <div class="flex justify-between items-start mb-4">
                            <div>
                                <h3 class="text-xl font-bold text-white mb-1">${diet.foodName}</h3>
                                <p class="text-xs text-slate-500">
                                    <fmt:formatDate value="${diet.dietDate}" pattern="yyyy. MM. dd HH:mm"/>
                                </p>
                            </div>

                            <div class="flex gap-2 opacity-0 group-hover:opacity-100 transition-opacity">
                                <a href="${pageContext.request.contextPath}/diet/edit/${diet.dietId}"
                                   class="p-2 rounded-full bg-white/5 hover:bg-white/20 text-slate-400 hover:text-white transition-colors">
                                    <i data-lucide="pencil" class="w-4 h-4"></i>
                                </a>
                                <a href="${pageContext.request.contextPath}/diet/delete/${diet.dietId}"
                                   onclick="return confirm('삭제하시겠습니까?')"
                                   class="p-2 rounded-full bg-white/5 hover:bg-red-500/20 text-slate-400 hover:text-red-400 transition-colors">
                                    <i data-lucide="trash-2" class="w-4 h-4"></i>
                                </a>
                            </div>
                        </div>

                        <div class="grid grid-cols-2 gap-3 mb-3">
                            <div class="col-span-2 bg-emerald-500/10 rounded-xl py-3 px-4 border border-emerald-500/20 flex items-center justify-between">
                                <span class="text-xs font-bold text-emerald-400 uppercase tracking-wider">Calories</span>
                                <span class="text-lg font-bold text-white">${diet.calories} <span class="text-xs text-emerald-400/70 font-normal">kcal</span></span>
                            </div>
                        </div>

                        <div class="grid grid-cols-3 gap-2">
                            <div class="bg-white/5 rounded-xl py-2 px-1 border border-white/5 text-center">
                                <p class="text-[10px] text-slate-500 uppercase font-bold mb-1">Carbs</p>
                                <p class="text-sm font-semibold text-slate-300">${diet.carbs}g</p>
                            </div>
                            <div class="bg-white/5 rounded-xl py-2 px-1 border border-white/5 text-center">
                                <p class="text-[10px] text-slate-500 uppercase font-bold mb-1">Protein</p>
                                <p class="text-sm font-semibold text-slate-300">${diet.protein}g</p>
                            </div>
                            <div class="bg-white/5 rounded-xl py-2 px-1 border border-white/5 text-center">
                                <p class="text-[10px] text-slate-500 uppercase font-bold mb-1">Fat</p>
                                <p class="text-sm font-semibold text-slate-300">${diet.fat}g</p>
                            </div>
                        </div>
                    </div>
                </div>
            </c:forEach>
        </div>

        <c:if test="${empty dietList}">
            <div class="flex flex-col items-center justify-center py-32 space-y-4 bg-white/5 border border-dashed border-white/10 rounded-3xl mt-10">
                <div class="p-4 rounded-full bg-white/5 text-slate-500">
                    <i data-lucide="salad" class="w-8 h-8"></i>
                </div>
                <p class="text-slate-400 font-medium">아직 식단 기록이 없습니다.</p>
                <a href="${pageContext.request.contextPath}/diet/upload" class="text-emerald-400 hover:text-emerald-300 transition-all text-sm font-semibold">
                    첫 식단 기록하기 &rarr;
                </a>
            </div>
        </c:if>

    </div>
</div>

<script>
    lucide.createIcons();
</script>

</body>
</html>