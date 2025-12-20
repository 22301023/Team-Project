<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="ko">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Nutriscan - AI Health Tracker</title>
    <script src="https://cdn.tailwindcss.com"></script>
    <script src="https://unpkg.com/lucide@latest"></script>
    <style>
        @import url('https://fonts.googleapis.com/css2?family=Pretendard:wght@400;600;700&display=swap');
        body { font-family: 'Pretendard', sans-serif; }
        .backdrop-blur-md { backdrop-filter: blur(12px); -webkit-backdrop-filter: blur(12px); }
    </style>
</head>
<body class="bg-slate-900 overflow-hidden">

<div class="relative w-full h-screen bg-gradient-to-br from-slate-900 via-slate-800 to-slate-900">

    <div class="absolute inset-0 grid grid-cols-2">
        <div class="relative">
            <img
                    src="https://images.unsplash.com/photo-1718626345113-85c4acf3c8c0?crop=entropy&cs=tinysrgb&fit=max&fm=jpg&q=80&w=1080"
                    alt="Food journal"
                    class="w-full h-full object-cover opacity-15"
            >
        </div>
        <div class="relative border-l border-white/5">
            <img
                    src="https://images.unsplash.com/photo-1645238426817-8c3e7d1396cf?crop=entropy&cs=tinysrgb&fit=max&fm=jpg&q=80&w=1080"
                    alt="Running exercise"
                    class="w-full h-full object-cover opacity-15"
            >
        </div>
    </div>

    <div class="absolute inset-0 bg-gradient-to-b from-slate-900/80 via-slate-900/70 to-slate-900/90"></div>


    <div class="relative z-10 flex flex-col items-center justify-center h-full px-8">
        <div class="max-w-4xl mx-auto text-center space-y-10">

            <div class="inline-flex items-center gap-3 px-6 py-3 rounded-full bg-emerald-500/10 border border-emerald-500/20 backdrop-blur-sm mx-auto animate-fade-in">
                <i data-lucide="activity" class="w-6 h-6 text-emerald-400"></i>
                <span class="text-emerald-400 tracking-widest font-semibold uppercase text-sm">Nutriscan</span>
            </div>

            <div class="space-y-6">
                <h1 class="text-4xl md:text-6xl lg:text-7xl text-white font-bold tracking-tight leading-[1.15]">
                    건강을 읽는 가장 쉬운 방법,<br />
                    <span class="bg-gradient-to-r from-emerald-400 via-teal-400 to-cyan-400 bg-clip-text text-transparent">
                            Nutriscan.
                        </span>
                </h1>

                <p class="text-lg md:text-xl text-slate-400 font-light max-w-2xl mx-auto leading-relaxed">
                    Scan Your Meal, Plan Your Health.<br>
                    사진 한 장으로 당신의 노력을 숫자로 증명하세요.
                </p>
            </div>

            <div class="pt-4"> <!-- 서버의 context path를 포함하여 /auth/login 경로로 이동합니다. -->
                <button onclick = "location.href = '${pageContext.request.contextPath}/auth/login'"
                        class="bg-gradient-to-r from-emerald-500 to-teal-500 hover:from-emerald-600 hover:to-teal-600 text-white px-10 py-4 rounded-full shadow-[0_0_40px_-10px_rgba(16,185,129,0.3)] transition-all duration-300 hover:scale-105 font-bold text-lg">
                    시작하기
                </button>
            </div>
        </div>
    </div>

    <div class="absolute top-1/4 left-20 w-72 h-72 bg-emerald-500/10 rounded-full blur-[120px] pointer-events-none"></div>
    <div class="absolute bottom-1/4 right-20 w-96 h-96 bg-cyan-500/10 rounded-full blur-[120px] pointer-events-none"></div>
</div>

<script>
    // Lucide Icons Render
    lucide.createIcons();
</script>
</body>
</html>