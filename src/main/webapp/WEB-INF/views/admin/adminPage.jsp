<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="ko">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Nutriscan - Admin</title>
    <script src="https://cdn.tailwindcss.com"></script>
    <script src="https://unpkg.com/lucide@latest"></script>
    <style>
        @import url('https://fonts.googleapis.com/css2?family=Inter:wght@300;400;600;700&display=swap');
        body { font-family: 'Inter', sans-serif; }
        .backdrop-blur-md { backdrop-filter: blur(12px); }
    </style>
</head>
<body class="bg-slate-900">

<div class="relative w-full min-h-screen bg-gradient-to-br from-slate-900 via-slate-800 to-slate-900 overflow-hidden">

    <div class="absolute inset-0">
        <img src="https://images.unsplash.com/photo-1610636055981-32d726aa60c4?crop=entropy&cs=tinysrgb&fit=max&fm=jpg&q=80&w=1080"
             alt="Healthy lifestyle background"
             class="w-full h-full object-cover opacity-20">
        <div class="absolute inset-0 bg-gradient-to-t from-slate-900 via-slate-900/50 to-transparent"></div>
    </div>

    <div class="absolute top-6 right-6 z-20 flex items-center gap-3">
        <a href="${pageContext.request.contextPath}/admin/user/list"
           class="flex items-center gap-2 px-5 py-2.5 rounded-xl bg-emerald-500/10 hover:bg-emerald-500/20 border border-emerald-500/20 text-emerald-400 hover:text-emerald-300 font-bold text-sm transition-all shadow-lg hover:shadow-emerald-500/10 group">
            <i data-lucide="users" class="w-4 h-4 transition-transform group-hover:scale-110"></i>
            회원 관리
        </a>

        <a href="${pageContext.request.contextPath}/auth/logout"
           class="flex items-center gap-2 px-5 py-2.5 rounded-xl bg-red-500/10 hover:bg-red-500/20 border border-red-500/20 text-red-400 hover:text-red-300 font-bold text-sm transition-all shadow-lg hover:shadow-red-500/10 group">
            <i data-lucide="log-out" class="w-4 h-4 group-hover:-translate-x-0.5 transition-transform"></i>
            로그아웃
        </a>
    </div>

    <div class="relative z-10 flex flex-col items-center justify-center min-h-screen px-8">
        <div class="max-w-5xl mx-auto text-center space-y-8">

            <div class="inline-flex items-center gap-3 px-6 py-3 rounded-full bg-emerald-500/10 border border-emerald-500/20 backdrop-blur-sm mx-auto">
                <i data-lucide="shield-check" class="w-6 h-6 text-emerald-400"></i>
                <span class="text-emerald-400 tracking-wider font-semibold uppercase">Admin Dashboard</span>
            </div>

            <h1 class="text-5xl md:text-7xl lg:text-8xl text-white font-bold tracking-tight">
                관리자 전용 <br />
                <span class="bg-gradient-to-r from-emerald-400 via-teal-400 to-cyan-400 bg-clip-text text-transparent">
                        관리 페이지
                    </span>
            </h1>

            <p class="text-lg md:text-2xl text-slate-300 max-w-3xl mx-auto leading-relaxed">
                전체 회원 목록을 관리하고 시스템 운영 현황을 <br />
                한눈에 확인하세요.
            </p>

            <div class="grid md:grid-cols-2 gap-6 mt-16 max-w-4xl mx-auto">

                <a href="${pageContext.request.contextPath}/diet/adminList"
                   class="group relative bg-white/5 backdrop-blur-md rounded-3xl p-8 border border-white/10 hover:border-emerald-500/50 hover:bg-white/10 transition-all duration-500 text-left overflow-hidden transform hover:-translate-y-2 active:scale-95 shadow-2xl">
                    <div class="absolute inset-0 bg-gradient-to-br from-emerald-500/20 to-transparent opacity-0 group-hover:opacity-100 transition-opacity duration-500"></div>
                    <div class="relative space-y-4">
                        <div class="w-16 h-16 rounded-2xl bg-emerald-500/20 flex items-center justify-center group-hover:scale-110 transition-transform duration-500">
                            <i data-lucide="camera" class="w-8 h-8 text-emerald-400"></i>
                        </div>
                        <div>
                            <h3 class="text-2xl text-white font-bold flex items-center gap-2">
                                식단 관리
                                <i data-lucide="chevron-right" class="w-5 h-5 opacity-0 group-hover:opacity-100 group-hover:translate-x-1 transition-all"></i>
                            </h3>
                            <p class="text-slate-400 leading-relaxed mt-2">
                                음식 사진을 찍으면 AI가 자동으로 메뉴와 칼로리를 분석해드립니다.
                            </p>
                        </div>
                    </div>
                </a>

                <a href="${pageContext.request.contextPath}/workout/adminList"
                   class="group relative bg-white/5 backdrop-blur-md rounded-3xl p-8 border border-white/10 hover:border-cyan-500/50 hover:bg-white/10 transition-all duration-500 text-left overflow-hidden transform hover:-translate-y-2 active:scale-95 shadow-2xl">
                    <div class="absolute inset-0 bg-gradient-to-br from-cyan-500/20 to-transparent opacity-0 group-hover:opacity-100 transition-opacity duration-500"></div>
                    <div class="relative space-y-4">
                        <div class="w-16 h-16 rounded-2xl bg-cyan-500/20 flex items-center justify-center group-hover:scale-110 transition-transform duration-500">
                            <i data-lucide="trending-up" class="w-8 h-8 text-cyan-400"></i>
                        </div>
                        <div>
                            <h3 class="text-2xl text-white font-bold flex items-center gap-2">
                                운동 기록
                                <i data-lucide="chevron-right" class="w-5 h-5 opacity-0 group-hover:opacity-100 group-hover:translate-x-1 transition-all"></i>
                            </h3>
                            <p class="text-slate-400 leading-relaxed mt-2">
                                운동 내용을 입력하면 소모 칼로리와 통계를 자동으로 정리합니다.
                            </p>
                        </div>
                    </div>
                </a>
            </div>
        </div>

    </div>

    <div class="absolute top-20 left-20 w-72 h-72 bg-emerald-500/10 rounded-full blur-[100px]"></div>
    <div class="absolute bottom-20 right-20 w-96 h-96 bg-cyan-500/10 rounded-full blur-[100px]"></div>
</div>

<script>
    lucide.createIcons();
</script>
</body>
</html>