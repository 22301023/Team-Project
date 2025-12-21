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

            <div class="mt-12">
                <a href="${pageContext.request.contextPath}/auth/login" class="group relative inline-flex items-center justify-center px-12 py-4 font-bold text-white transition-all duration-300 bg-white/10 hover:bg-white/20 rounded-full border border-white/20 backdrop-blur-md overflow-hidden shadow-[0_0_20px_rgba(16,185,129,0.1)] hover:shadow-[0_0_30px_rgba(16,185,129,0.3)]">
                    <div class="absolute inset-0 bg-gradient-to-r from-emerald-500/20 via-cyan-500/20 to-emerald-500/20 opacity-0 group-hover:opacity-100 transition-opacity duration-500"></div>

                    <span class="relative flex items-center gap-2">
                        시작하기
                        <i data-lucide="arrow-right" class="w-5 h-5 transition-transform duration-300 group-hover:translate-x-1"></i>
                    </span>
                </a>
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