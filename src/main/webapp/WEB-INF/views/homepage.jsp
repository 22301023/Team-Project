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

        .admin-gauge-section {
            position: fixed; /* 화면 좌측 상단 고정 */
            top: 80px;      /* 네비바 높이에 따라 조절 */
            left: 20px;
            width: 220px;
            z-index: 999;
            background: rgba(255, 255, 255, 0.9);
            padding: 15px;
            border-radius: 12px;
            box-shadow: 0 4px 15px rgba(0,0,0,0.1);
        }
        .gauge-item { margin-bottom: 25px; }
        .gauge-label { font-weight: bold; font-size: 0.9rem; margin-bottom: 8px; display: block; }

        /* 게이지 바 본체 */
        .progress-container {
            height: 12px;
            background: #eee;
            border-radius: 6px;
            overflow: hidden;
            position: relative;
        }
        .progress-fill {
            height: 100%;
            transition: width 0.8s ease-in-out;
        }
        .eat-bar { background: linear-gradient(90deg, #56ab2f, #a8e063); }
        .burn-bar { background: linear-gradient(90deg, #f12711, #f5af19); }

        /* 권장 수치 표시 (우측 하단) */
        .kcal-target {
            text-align: right;
            font-size: 11px;
            color: #777;
            margin-top: 5px;
        }
    </style>
</head>
<body class="bg-slate-900">

<div class="relative w-full min-h-screen bg-gradient-to-br from-slate-900 via-slate-800 to-slate-900 overflow-hidden">

    <div class="admin-gauge-section">
        <h3 style="font-size: 1.1rem; margin-bottom: 20px; border-bottom: 2px solid #333;">나의 활동량</h3>

        <div class="gauge-item">
            <span class="gauge-label">🍴 오늘 섭취</span>
            <div class="progress-container">
                <div class="progress-fill eat-bar" style="width: ${eatPercent}%"></div>
            </div>
            <div class="kcal-target">
                현재 ${consumedKcal} / <strong>권장 ${recommendEat}kcal</strong>
            </div>
        </div>

        <div class="gauge-item">
            <span class="gauge-label">🔥 오늘 소모</span>
            <div class="progress-container">
                <div class="progress-fill burn-bar" style="width: ${burnPercent}%"></div>
            </div>
            <div class="kcal-target">
                현재 ${burnedKcal} / <strong>권장 ${recommendBurn}kcal</strong>
            </div>
        </div>
    </div>
    <div class="absolute inset-0">
        <img src="https://images.unsplash.com/photo-1610636055981-32d726aa60c4?crop=entropy&cs=tinysrgb&fit=max&fm=jpg&q=80&w=1080"
             alt="Healthy lifestyle background"
             class="w-full h-full object-cover opacity-20">
        <div class="absolute inset-0 bg-gradient-to-t from-slate-900 via-slate-900/50 to-transparent"></div>
    </div>

    <div class="absolute top-8 right-8 z-20">
        <a href="${pageContext.request.contextPath}/auth/logout" class="inline-block bg-white/10 backdrop-blur-md border border-white/20 text-white hover:bg-white/20 hover:border-white/30 px-8 py-2 rounded-full transition-all duration-300 text-sm">
            로그아웃
        </a>
    </div>

    <div class="relative z-10 flex flex-col items-center justify-center min-h-screen px-8">
        <div class="max-w-5xl mx-auto text-center space-y-8">

            <div class="inline-flex items-center gap-3 px-6 py-3 rounded-full bg-emerald-500/10 border border-emerald-500/20 backdrop-blur-sm mx-auto">
                <i data-lucide="activity" class="w-6 h-6 text-emerald-400"></i>
                <span class="text-emerald-400 tracking-wider font-semibold">AI Health Tracker</span>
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

                <a href="${pageContext.request.contextPath}/diet/list"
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

                <a href="${pageContext.request.contextPath}/workout/list"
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

<%--        <div class="md:absolute md:bottom-12 left-0 right-0 mt-20 md:mt-0">--%>
<%--            <div class="max-w-4xl mx-auto grid grid-cols-1 md:grid-cols-3 gap-8 px-8">--%>
<%--                <div class="text-center space-y-2">--%>
<%--                    <div class="text-2xl font-bold text-emerald-400">AI 분석</div>--%>
<%--                    <div class="text-sm text-slate-400">정확한 칼로리 계산</div>--%>
<%--                </div>--%>
<%--                <div class="text-center space-y-2">--%>
<%--                    <div class="text-2xl font-bold text-teal-400">자동 기록</div>--%>
<%--                    <div class="text-sm text-slate-400">손쉬운 건강 관리</div>--%>
<%--                </div>--%>
<%--                <div class="text-center space-y-2">--%>
<%--                    <div class="text-2xl font-bold text-cyan-400">맞춤 통계</div>--%>
<%--                    <div class="text-sm text-slate-400">나만의 건강 리포트</div>--%>
<%--                </div>--%>
<%--            </div>--%>
<%--        </div>--%>

    </div>

    <div class="absolute top-20 left-20 w-72 h-72 bg-emerald-500/10 rounded-full blur-[100px]"></div>
    <div class="absolute bottom-20 right-20 w-96 h-96 bg-cyan-500/10 rounded-full blur-[100px]"></div>
</div>

<script>
    lucide.createIcons();
</script>
</body>
</html>