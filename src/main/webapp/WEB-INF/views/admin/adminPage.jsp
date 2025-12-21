<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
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
    </style>
</head>
<body class="bg-slate-900">

<div class="relative w-full min-h-screen bg-gradient-to-br from-slate-900 via-slate-800 to-slate-900 overflow-hidden">

    <div class="absolute inset-0">
        <img
                src="https://images.unsplash.com/photo-1610636055981-32d726aa60c4?crop=entropy&cs=tinysrgb&fit=max&fm=jpg&ixid=M3w3Nzg4Nzd8MHwxfHNlYXJjaHwxfHxoZWFsdGh5JTIwZm9vZCUyMGZpdG5lc3MlMjBsaWZlc3R5bGV8ZW58MXx8fHwxNzY2MjU1MTE1fDA&ixlib=rb-4.1.0&q=80&w=1080"
                alt="Healthy lifestyle background"
                class="w-full h-full object-cover opacity-20"
        >
        <div class="absolute inset-0 bg-gradient-to-t from-slate-900 via-slate-900/50 to-transparent"></div>
    </div>

    <div class="absolute top-6 right-6 z-20">
        <a href="${pageContext.request.contextPath}/auth/logout"
           class="flex items-center gap-2 px-5 py-2.5 rounded-xl bg-red-500/10 hover:bg-red-500/20 border border-red-500/20 text-red-400 hover:text-red-300 font-bold text-sm transition-all shadow-lg hover:shadow-red-500/10 group">
            <i data-lucide="log-out" class="w-4 h-4 group-hover:-translate-x-0.5 transition-transform"></i>
            로그아웃
        </a>
    </div>

    <div class="relative z-10 flex flex-col items-center justify-center min-h-screen px-8">
        <div class="max-w-5xl mx-auto text-center space-y-8">

            <div class="inline-flex items-center gap-3 px-6 py-3 rounded-full bg-emerald-500/10 border border-emerald-500/20 backdrop-blur-sm mx-auto">
                <i data-lucide="activity" class="w-6 h-6 text-emerald-400"></i>
                <span class="text-emerald-400 tracking-wider font-semibold">admin page</span>
            </div>

            <h1 class="text-5xl md:text-7xl lg:text-8xl text-white font-bold tracking-tight">
                당신의 건강을 <br />
                <span class="bg-gradient-to-r from-emerald-400 via-teal-400 to-cyan-400 bg-clip-text text-transparent">
                        스마트하게
                    </span>
            </h1>

            <p class="text-lg md:text-2xl text-slate-300 max-w-3xl mx-auto leading-relaxed">
                사진 한 장으로 칼로리를 계산하고, 운동 기록을 자동으로 정리하는 <br />
                AI 기반 건강 관리 솔루션
            </p>

            <div class="grid md:grid-cols-2 gap-6 mt-16 max-w-4xl mx-auto">
                <div class="group relative bg-white/5 backdrop-blur-md rounded-2xl p-8 border border-white/10 hover:bg-white/10 transition-all duration-300 text-left">
                    <div class="absolute inset-0 bg-gradient-to-br from-emerald-500/10 to-transparent rounded-2xl opacity-0 group-hover:opacity-100 transition-opacity"></div>
                    <div class="relative space-y-4">
                        <div class="w-14 h-14 rounded-xl bg-emerald-500/20 flex items-center justify-center">
                            <i data-lucide="camera" class="w-7 h-7 text-emerald-400"></i>
                        </div>
                        <h3 class="text-2xl text-white font-semibold">식단 관리</h3>
                        <p class="text-slate-400 leading-relaxed">
                            음식 사진을 찍으면 AI가 자동으로 메뉴와 칼로리를 분석해드립니다.
                        </p>
                    </div>
                </div>

                <div class="group relative bg-white/5 backdrop-blur-md rounded-2xl p-8 border border-white/10 hover:bg-white/10 transition-all duration-300 text-left">
                    <div class="absolute inset-0 bg-gradient-to-br from-cyan-500/10 to-transparent rounded-2xl opacity-0 group-hover:opacity-100 transition-opacity"></div>
                    <div class="relative space-y-4">
                        <div class="w-14 h-14 rounded-xl bg-cyan-500/20 flex items-center justify-center">
                            <i data-lucide="trending-up" class="w-7 h-7 text-cyan-400"></i>
                        </div>
                        <h3 class="text-2xl text-white font-semibold">운동 기록</h3>
                        <p class="text-slate-400 leading-relaxed">
                            운동 내용을 입력하면 소모 칼로리와 통계를 자동으로 정리합니다.
                        </p>
                    </div>
                </div>
            </div>

            <div class="mt-12">
                <a href="${pageContext.request.contextPath}/admin/user/list">
                    <button class="bg-gradient-to-r from-emerald-500 to-teal-500 hover:from-emerald-600 hover:to-teal-600 text-white px-12 py-4 rounded-full shadow-2xl shadow-emerald-500/25 transition-all duration-300 hover:scale-105 font-bold text-lg">
                        회원 관리 (목록 보기)
                    </button>
                </a>
            </div>
        </div>

        <div class="md:absolute md:bottom-12 left-0 right-0 mt-20 md:mt-0">
            <div class="max-w-4xl mx-auto grid grid-cols-1 md:grid-cols-3 gap-8 px-8">
                <div class="text-center space-y-2">
                    <div class="text-2xl font-bold text-emerald-400">AI 분석</div>
                    <div class="text-sm text-slate-400">정확한 칼로리 계산</div>
                </div>
                <div class="text-center space-y-2">
                    <div class="text-2xl font-bold text-teal-400">자동 기록</div>
                    <div class="text-sm text-slate-400">손쉬운 건강 관리</div>
                </div>
                <div class="text-center space-y-2">
                    <div class="text-2xl font-bold text-cyan-400">맞춤 통계</div>
                    <div class="text-sm text-slate-400">나만의 건강 리포트</div>
                </div>
            </div>
        </div>
    </div>

    <div class="absolute top-20 left-20 w-72 h-72 bg-emerald-500/10 rounded-full blur-[100px]"></div>
    <div class="absolute bottom-20 right-20 w-96 h-96 bg-cyan-500/10 rounded-full blur-[100px]"></div>
</div>

<script>
    // Lucide 아이콘 초기화
    lucide.createIcons();
</script>
</body>
</html>