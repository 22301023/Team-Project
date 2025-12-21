<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="ko">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Nutriscan - 로그인</title>
    <script src="https://cdn.tailwindcss.com"></script>
    <script src="https://unpkg.com/lucide@latest"></script>
    <style>
        @import url('https://fonts.googleapis.com/css2?family=Inter:wght@400;600;700&display=swap');
        body { font-family: 'Inter', sans-serif; }
    </style>
</head>
<body class="bg-slate-900">

<div class="relative w-full min-h-screen bg-gradient-to-br from-slate-900 via-slate-800 to-slate-900 overflow-hidden">

    <div class="absolute inset-0 grid grid-cols-2">
        <div class="relative">
            <img src="https://images.unsplash.com/photo-1718626345113-85c4acf3c8c0?crop=entropy&cs=tinysrgb&fit=max&fm=jpg&q=80&w=1080"
                 alt="Food journal"
                 class="w-full h-full object-cover opacity-15">
        </div>
        <div class="relative">
            <img src="https://images.unsplash.com/photo-1645238426817-8c3e7d1396cf?crop=entropy&cs=tinysrgb&fit=max&fm=jpg&q=80&w=1080"
                 alt="Running exercise"
                 class="w-full h-full object-cover opacity-15">
        </div>
    </div>
    <div class="absolute top-8 right-8 z-20">
        <a href="${pageContext.request.contextPath}/auth/signup" class="inline-block bg-white/10 backdrop-blur-md border border-white/20 text-white hover:bg-white/20 hover:border-white/30 px-8 py-2 rounded-full transition-all duration-300 text-sm">
            회원가입
        </a>
    </div>

    <div class="absolute inset-0 bg-gradient-to-b from-slate-900/80 via-slate-900/70 to-slate-900/90"></div>

    <div class="relative z-10 flex flex-col items-center justify-center min-h-screen px-8">
        <div class="max-w-md w-full text-center space-y-8">

            <div class="inline-flex items-center gap-3 px-6 py-3 rounded-full bg-emerald-500/10 border border-emerald-500/20 backdrop-blur-sm mx-auto">
                <i data-lucide="activity" class="w-6 h-6 text-emerald-400"></i>
                <span class="text-emerald-400 tracking-wider font-semibold">Nutriscan</span>
            </div>

            <h1 class="text-4xl md:text-5xl text-white tracking-tight leading-tight">
                건강을 읽는 가장 쉬운 방법,<br />
                <span class="bg-gradient-to-r from-emerald-400 via-teal-400 to-cyan-400 bg-clip-text text-transparent font-bold">
                        Nutriscan.
                    </span>
            </h1>

            <div class="bg-white/10 backdrop-blur-xl border border-white/20 p-8 rounded-3xl shadow-2xl mt-10">
                <form action="<c:url value="/auth/login_ok"/>" method="POST" class="space-y-6">
                    <div class="text-left space-y-2">
                        <label class="text-sm text-slate-300 ml-1">아이디</label>
                        <input type="text" name="nickname" required
                               class="w-full bg-slate-900/50 border border-white/10 rounded-xl px-4 py-3 text-white placeholder:text-slate-500 focus:outline-none focus:ring-2 focus:ring-emerald-500/50 transition-all"
                               placeholder="아이디를 입력하세요">
                    </div>

                    <div class="text-left space-y-2">
                        <label class="text-sm text-slate-300 ml-1">비밀번호</label>
                        <input type="password" name="password" required
                               class="w-full bg-slate-900/50 border border-white/10 rounded-xl px-4 py-3 text-white placeholder:text-slate-500 focus:outline-none focus:ring-2 focus:ring-emerald-500/50 transition-all"
                               placeholder="••••••••">
                    </div>

                    <button type="submit"
                            class="w-full bg-emerald-500 hover:bg-emerald-400 text-white font-bold py-3 rounded-xl shadow-lg shadow-emerald-500/20 transition-all duration-300 transform hover:-translate-y-1">
                        로그인
                    </button>
                </form>
                <div class="mt-6 flex justify-between text-sm text-slate-400 px-2">
                    <!-- <a href="#" class="hover:text-emerald-400 transition-colors">아이디 찾기</a> 시간이 되면 구현하기-->
                    아직 회원이 아니신가요?
                    <a href="${pageContext.request.contextPath}/auth/signup" class="hover:text-emerald-400 transition-colors">회원가입</a>
                </div>

            </div>
        </div>
    </div>

    <div class="absolute top-1/4 left-20 w-72 h-72 bg-emerald-500/10 rounded-full blur-3xl"></div>
    <div class="absolute bottom-1/4 right-20 w-96 h-96 bg-cyan-500/10 rounded-full blur-3xl"></div>
</div>

<script>
    lucide.createIcons();
</script>
</body>
</html>