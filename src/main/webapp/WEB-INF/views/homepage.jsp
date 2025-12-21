<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!DOCTYPE html>
<html lang="ko">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>AI Health Tracker</title>
    <script src="https://cdn.tailwindcss.com"></script>
    <script src="https://unpkg.com/lucide@latest"></script>
    <style>
        @import url('https://fonts.googleapis.com/css2?family=Inter:wght@300;400;600;700&display=swap');
        body { font-family: 'Inter', sans-serif; }
        .backdrop-blur-md { backdrop-filter: blur(12px); }

        /* 게이지 애니메이션 효과 */
        .gauge-circle {
            transition: stroke-dashoffset 1.5s ease-out;
        }
    </style>
</head>
<body class="bg-slate-900 text-slate-200">

<div class="relative w-full min-h-screen bg-gradient-to-br from-slate-900 via-slate-800 to-slate-900 overflow-x-hidden">

    <div class="absolute inset-0 pointer-events-none">
        <div class="absolute top-0 left-1/4 w-[500px] h-[500px] bg-emerald-500/10 rounded-full blur-[120px]"></div>
        <div class="absolute bottom-0 right-1/4 w-[500px] h-[500px] bg-blue-500/10 rounded-full blur-[120px]"></div>
    </div>

    <nav class="relative z-50 w-full px-6 py-6 flex justify-between items-center max-w-7xl mx-auto">
        <div class="flex items-center gap-2">
            <div class="w-10 h-10 rounded-xl bg-gradient-to-tr from-emerald-500 to-teal-500 flex items-center justify-center shadow-lg shadow-emerald-500/20">
                <i data-lucide="activity" class="text-white w-6 h-6"></i>
            </div>
            <span class="text-2xl font-bold bg-clip-text text-transparent bg-gradient-to-r from-white to-slate-400">Nutriscan</span>
        </div>

        <div class="flex gap-4">
            <c:choose>
                <c:when test="${not empty sessionScope.user}">
                    <span class="hidden md:flex items-center px-4 py-2 rounded-full bg-white/5 border border-white/10 text-sm text-slate-300">
                        👋 반가워요, <strong class="text-emerald-400 ml-1">${sessionScope.user.nickname}</strong>님
                    </span>
                    <a href="${pageContext.request.contextPath}/auth/logout" class="px-5 py-2.5 rounded-xl bg-white/5 hover:bg-white/10 border border-white/10 transition-all text-sm font-medium hover:text-white">
                        로그아웃
                    </a>
                </c:when>
                <c:otherwise>
                    <a href="${pageContext.request.contextPath}/auth/login" class="px-5 py-2.5 rounded-xl bg-emerald-500/10 hover:bg-emerald-500/20 text-emerald-400 border border-emerald-500/20 transition-all text-sm font-bold">
                        로그인
                    </a>
                </c:otherwise>
            </c:choose>
        </div>
    </nav>

    <div class="relative z-10 max-w-6xl mx-auto px-6 pt-10 pb-20 flex flex-col items-center justify-center min-h-[80vh]">

        <div class="text-center space-y-4 mb-12 animate-fade-in-up">
            <h1 class="text-5xl md:text-7xl font-bold text-white tracking-tight">
                AI Health <span class="text-transparent bg-clip-text bg-gradient-to-r from-emerald-400 to-teal-400">Tracker</span>
            </h1>
            <p class="text-lg text-slate-400 max-w-2xl mx-auto leading-relaxed">
                당신의 식단과 운동을 AI가 분석하고 관리합니다.<br>
                목표 달성을 위한 가장 스마트한 방법, Nutriscan과 함께하세요.
            </p>
        </div>

        <c:if test="${not empty sessionScope.user}">
            <div class="w-full max-w-5xl mb-16 transform transition-all hover:scale-[1.01] duration-500">
                <div class="bg-white/5 backdrop-blur-xl border border-white/10 rounded-3xl p-8 md:p-10 shadow-2xl relative overflow-hidden group">

                    <div class="absolute top-0 right-0 w-64 h-64 bg-emerald-500/5 rounded-full blur-3xl -mr-16 -mt-16 pointer-events-none"></div>

                    <h3 class="text-xl font-bold text-white mb-8 flex items-center gap-2 relative z-10">
                        <i data-lucide="bar-chart-2" class="text-emerald-400"></i> 오늘의 활동 리포트
                    </h3>

                    <div class="flex flex-col lg:flex-row items-center justify-between gap-12 relative z-10">

                        <div class="relative w-56 h-56 flex-shrink-0">
                            <svg class="w-full h-full transform -rotate-90 drop-shadow-2xl" viewBox="0 0 100 100">
                                <circle cx="50" cy="50" r="45" fill="none" stroke="#1e293b" stroke-width="8" />
                                <circle cx="50" cy="50" r="45" fill="none" stroke="url(#gradient)" stroke-width="8"
                                        stroke-dasharray="283"
                                        stroke-dashoffset="${283 - (283 * percent / 100)}"
                                        stroke-linecap="round"
                                        class="gauge-circle" />
                                <defs>
                                    <linearGradient id="gradient" x1="0%" y1="0%" x2="100%" y2="0%">
                                        <stop offset="0%" stop-color="#34d399" />
                                        <stop offset="100%" stop-color="#2dd4bf" />
                                    </linearGradient>
                                </defs>
                            </svg>
                            <div class="absolute inset-0 flex flex-col items-center justify-center text-center">
                                <span class="text-4xl font-bold text-white tracking-tighter">${percent}%</span>
                                <span class="text-xs font-medium text-slate-400 uppercase tracking-widest mt-1">Goal</span>
                            </div>
                        </div>

                        <div class="grid grid-cols-2 gap-4 w-full">
                            <div class="p-5 rounded-2xl bg-white/5 border border-white/5 hover:bg-white/10 transition-colors">
                                <p class="text-slate-400 text-xs uppercase font-bold mb-2 flex items-center gap-1">
                                    <i data-lucide="target" class="w-3 h-3"></i> Target
                                </p>
                                <p class="text-2xl font-bold text-white">
                                    <fmt:formatNumber value="${recommended}" pattern="#,###"/>
                                    <span class="text-sm font-normal text-slate-500">kcal</span>
                                </p>
                            </div>

                            <div class="p-5 rounded-2xl bg-white/5 border border-white/5 hover:bg-white/10 transition-colors">
                                <p class="text-slate-400 text-xs uppercase font-bold mb-2 flex items-center gap-1">
                                    <i data-lucide="zap" class="w-3 h-3"></i> Net Calories
                                </p>
                                <p class="text-2xl font-bold ${net > recommended ? 'text-red-400' : 'text-white'}">
                                    <fmt:formatNumber value="${net}" pattern="#,###"/>
                                    <span class="text-sm font-normal text-slate-500">kcal</span>
                                </p>
                            </div>

                            <div class="p-5 rounded-2xl bg-emerald-500/10 border border-emerald-500/20 hover:bg-emerald-500/15 transition-colors">
                                <p class="text-emerald-400 text-xs uppercase font-bold mb-2 flex items-center gap-1">
                                    <i data-lucide="utensils" class="w-3 h-3"></i> Consumed
                                </p>
                                <p class="text-2xl font-bold text-white">
                                    +<fmt:formatNumber value="${consumed}" pattern="#,###"/>
                                </p>
                            </div>

                            <div class="p-5 rounded-2xl bg-orange-500/10 border border-orange-500/20 hover:bg-orange-500/15 transition-colors">
                                <p class="text-orange-400 text-xs uppercase font-bold mb-2 flex items-center gap-1">
                                    <i data-lucide="flame" class="w-3 h-3"></i> Burned
                                </p>
                                <p class="text-2xl font-bold text-white">
                                    -<fmt:formatNumber value="${burned}" pattern="#,###"/>
                                </p>
                            </div>
                        </div>
                    </div>

                    <div class="mt-8 pt-6 border-t border-white/10 text-center">
                        <c:choose>
                            <c:when test="${percent >= 100}">
                                <p class="text-red-400 font-medium flex items-center justify-center gap-2">
                                    <i data-lucide="alert-circle" class="w-4 h-4"></i> 목표 칼로리를 초과했습니다. 운동으로 밸런스를 맞춰보세요!
                                </p>
                            </c:when>
                            <c:when test="${percent >= 80}">
                                <p class="text-yellow-400 font-medium flex items-center justify-center gap-2">
                                    <i data-lucide="info" class="w-4 h-4"></i> 목표에 거의 도달했습니다. 남은 식사를 조절하세요.
                                </p>
                            </c:when>
                            <c:otherwise>
                                <p class="text-emerald-400 font-medium flex items-center justify-center gap-2">
                                    <i data-lucide="check-circle" class="w-4 h-4"></i> 아주 좋습니다! 건강한 하루를 만들어가고 계시군요.
                                </p>
                            </c:otherwise>
                        </c:choose>
                    </div>

                </div>
            </div>
        </c:if>

        <div class="grid grid-cols-1 md:grid-cols-2 gap-8 w-full max-w-5xl">
            <a href="${pageContext.request.contextPath}/workout/list" class="group relative overflow-hidden bg-white/5 backdrop-blur-md border border-white/10 rounded-3xl p-8 hover:bg-white/10 transition-all duration-300 hover:-translate-y-2 hover:shadow-2xl hover:shadow-blue-500/10">
                <div class="absolute top-0 right-0 w-32 h-32 bg-blue-500/10 rounded-full blur-2xl -mr-10 -mt-10 transition-all group-hover:bg-blue-500/20"></div>

                <div class="relative z-10">
                    <div class="w-14 h-14 rounded-2xl bg-blue-500/20 flex items-center justify-center mb-6 text-blue-400 group-hover:scale-110 transition-transform duration-300">
                        <i data-lucide="dumbbell" class="w-7 h-7"></i>
                    </div>
                    <h3 class="text-2xl font-bold text-white mb-3">Workout Tracking</h3>
                    <p class="text-slate-400 leading-relaxed">
                        운동 내역을 기록하고 소모 칼로리를 관리하세요.<br>
                        AI가 당신의 운동 강도를 분석해드립니다.
                    </p>
                    <div class="mt-6 flex items-center text-blue-400 text-sm font-bold group-hover:gap-2 transition-all">
                        기록하러 가기 <i data-lucide="arrow-right" class="w-4 h-4 ml-1"></i>
                    </div>
                </div>
            </a>

            <a href="${pageContext.request.contextPath}/diet/list" class="group relative overflow-hidden bg-white/5 backdrop-blur-md border border-white/10 rounded-3xl p-8 hover:bg-white/10 transition-all duration-300 hover:-translate-y-2 hover:shadow-2xl hover:shadow-emerald-500/10">
                <div class="absolute top-0 right-0 w-32 h-32 bg-emerald-500/10 rounded-full blur-2xl -mr-10 -mt-10 transition-all group-hover:bg-emerald-500/20"></div>

                <div class="relative z-10">
                    <div class="w-14 h-14 rounded-2xl bg-emerald-500/20 flex items-center justify-center mb-6 text-emerald-400 group-hover:scale-110 transition-transform duration-300">
                        <i data-lucide="utensils" class="w-7 h-7"></i>
                    </div>
                    <h3 class="text-2xl font-bold text-white mb-3">Diet Gallery</h3>
                    <p class="text-slate-400 leading-relaxed">
                        식단 사진을 업로드하면 AI가 영양소를 분석합니다.<br>
                        나만의 건강한 푸드 다이어리를 완성해보세요.
                    </p>
                    <div class="mt-6 flex items-center text-emerald-400 text-sm font-bold group-hover:gap-2 transition-all">
                        기록하러 가기 <i data-lucide="arrow-right" class="w-4 h-4 ml-1"></i>
                    </div>
                </div>
            </a>
        </div>

    </div>
</div>

<script>
    lucide.createIcons();
</script>

</body>
</html>