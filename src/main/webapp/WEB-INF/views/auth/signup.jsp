<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="ko">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Nutriscan - 회원가입</title>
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
                 alt="Food journal" class="w-full h-full object-cover opacity-15">
        </div>
        <div class="relative">
            <img src="https://images.unsplash.com/photo-1645238426817-8c3e7d1396cf?crop=entropy&cs=tinysrgb&fit=max&fm=jpg&q=80&w=1080"
                 alt="Running exercise" class="w-full h-full object-cover opacity-15">
        </div>
    </div>

    <div class="absolute inset-0 bg-gradient-to-b from-slate-900/80 via-slate-900/70 to-slate-900/90"></div>

    <div class="absolute top-8 right-8 z-20">
        <a href="${pageContext.request.contextPath}/auth/login" class="inline-block bg-white/10 backdrop-blur-md border border-white/20 text-white hover:bg-white/20 hover:border-white/30 px-8 py-2 rounded-full transition-all duration-300 text-sm">
            로그인
        </a>
    </div>

    <div class="relative z-10 flex flex-col items-center justify-center min-h-screen px-8 py-20">
        <div class="w-full max-w-md space-y-8">

            <div class="flex flex-col items-center space-y-4">
                <div class="inline-flex items-center gap-3 px-6 py-3 rounded-full bg-emerald-500/10 border border-emerald-500/20 backdrop-blur-sm">
                    <i data-lucide="activity" class="w-6 h-6 text-emerald-400"></i>
                    <span class="text-emerald-400 tracking-wider font-semibold">Nutriscan</span>
                </div>
                <h1 class="text-3xl font-bold text-white">회원가입</h1>
            </div>

            <div class="bg-white/5 backdrop-blur-xl rounded-2xl p-8 border border-white/10 shadow-2xl">
                <form action="${pageContext.request.contextPath}/auth/signup_ok" method="POST" onsubmit="return validateForm()" class="space-y-5">

                    <div class="space-y-2">
                        <label class="text-sm text-slate-300 ml-1">아이디 (닉네임)</label>
                        <input type="text" name="nickname" required
                               class="w-full bg-white/10 border border-white/20 rounded-xl px-4 py-2.5 text-white placeholder:text-slate-500 focus:outline-none focus:ring-2 focus:ring-emerald-500/50 focus:border-emerald-400 transition-all"
                               placeholder="사용하실 아이디를 입력하세요">
                    </div>

                    <div class="space-y-2">
                        <label class="text-sm text-slate-300 ml-1">이메일 주소</label>
                        <input type="email" name="email" required
                               class="w-full bg-white/10 border border-white/20 rounded-xl px-4 py-2.5 text-white placeholder:text-slate-500 focus:outline-none focus:ring-2 focus:ring-emerald-500/50 focus:border-emerald-400 transition-all"
                               placeholder="example@email.com">
                    </div>

                    <div class="grid grid-cols-2 gap-4">
                        <div class="space-y-2">
                            <label class="text-sm text-slate-300 ml-1">현재 체중 (kg)</label>
                            <input type="number" step="0.1" name="current_weight"
                                   class="w-full bg-white/10 border border-white/20 rounded-xl px-4 py-2.5 text-white placeholder:text-slate-500 focus:outline-none focus:ring-2 focus:ring-emerald-500/50 focus:border-emerald-400 transition-all"
                                   placeholder="0.0">
                        </div>
                        <div class="space-y-2">
                            <label class="text-sm text-slate-300 ml-1">목표 체중 (kg)</label>
                            <input type="number" step="0.1" name="goal_weight"
                                   class="w-full bg-white/10 border border-white/20 rounded-xl px-4 py-2.5 text-white placeholder:text-slate-500 focus:outline-none focus:ring-2 focus:ring-emerald-500/50 focus:border-emerald-400 transition-all"
                                   placeholder="0.0">
                        </div>
                    </div>

                    <div class="space-y-2">
                        <label class="text-sm text-slate-300 ml-1">비밀번호</label>
                        <input type="password" id="password" name="password" required
                               class="w-full bg-white/10 border border-white/20 rounded-xl px-4 py-2.5 text-white placeholder:text-slate-500 focus:outline-none focus:ring-2 focus:ring-emerald-500/50 focus:border-emerald-400 transition-all"
                               placeholder="비밀번호를 입력하세요">
                    </div>

                    <div class="space-y-2">
                        <label class="text-sm text-slate-300 ml-1">비밀번호 확인</label>
                        <input type="password" id="passwordConfirm" name="passwordConfirm" required
                               class="w-full bg-white/10 border border-white/20 rounded-xl px-4 py-2.5 text-white placeholder:text-slate-500 focus:outline-none focus:ring-2 focus:ring-emerald-500/50 focus:border-emerald-400 transition-all"
                               placeholder="비밀번호를 다시 입력하세요">
                    </div>

                    <button type="submit"
                            class="w-full bg-gradient-to-r from-emerald-500 to-teal-500 hover:from-emerald-600 hover:to-teal-600 text-white font-bold py-4 rounded-xl shadow-lg shadow-emerald-500/25 transition-all duration-300 transform hover:-translate-y-1 mt-4">
                        회원가입
                    </button>

                    <div class="flex items-center justify-center gap-2 pt-2">
                        <span class="text-slate-400 text-sm">이미 회원이신가요?</span>
                        <a href="${pageContext.request.contextPath}/auth/login" class="text-emerald-400 text-sm hover:text-emerald-300 transition-colors underline">
                            로그인
                        </a>
                    </div>
                </form>
            </div>
        </div>
    </div>

    <div class="absolute top-1/4 left-20 w-72 h-72 bg-emerald-500/10 rounded-full blur-3xl"></div>
    <div class="absolute bottom-1/4 right-20 w-96 h-96 bg-cyan-500/10 rounded-full blur-3xl"></div>
</div>

<script>
    lucide.createIcons();

    function validateForm() {
        const password = document.getElementById('password').value;
        const confirm = document.getElementById('passwordConfirm').value;

        if (password !== confirm) {
            alert('비밀번호가 일치하지 않습니다.');
            return false;
        }
        return true;
    }
</script>
</body>
</html>