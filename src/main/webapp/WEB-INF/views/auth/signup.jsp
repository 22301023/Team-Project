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
        /* 숫자 입력 화살표 제거 */
        input[type=number]::-webkit-inner-spin-button,
        input[type=number]::-webkit-outer-spin-button { -webkit-appearance: none; margin: 0; }
    </style>
</head>
<body class="bg-slate-900">

<div class="relative w-full min-h-screen bg-gradient-to-br from-slate-900 via-slate-800 to-slate-900 overflow-hidden">

    <div class="absolute inset-0 grid grid-cols-2">
        <div class="relative">
            <img src="https://images.unsplash.com/photo-1718626345113-85c4acf3c8c0?crop=entropy&cs=tinysrgb&fit=max&fm=jpg&q=80&w=1080"
                 alt="Food journal" class="w-full h-full object-cover opacity-15">
        </div>
        <div class="relative w-full h-full flex items-center justify-center p-8">
            <div class="w-full max-w-md space-y-8 bg-white/5 backdrop-blur-xl p-8 rounded-3xl border border-white/10 shadow-2xl">

                <div class="text-center">
                    <h2 class="text-3xl font-bold text-white tracking-tight">Create Account</h2>
                    <p class="mt-2 text-slate-400">Nutriscan과 함께 건강한 습관을 만들어보세요.</p>
                </div>

                <form action="${pageContext.request.contextPath}/auth/signup_ok" method="post" class="space-y-4" onsubmit="return validateForm()">

                    <div class="relative">
                        <i data-lucide="user" class="absolute left-4 top-3.5 w-5 h-5 text-slate-400"></i>
                        <input type="text" name="nickname" required
                               class="w-full bg-white/5 border border-white/10 rounded-xl py-3 pl-12 pr-4 text-white placeholder-slate-500 focus:outline-none focus:border-emerald-500 focus:ring-1 focus:ring-emerald-500 transition-all"
                               placeholder="닉네임(ID)">
                    </div>

                    <div class="relative">
                        <i data-lucide="mail" class="absolute left-4 top-3.5 w-5 h-5 text-slate-400"></i>
                        <input type="email" name="email" required
                               class="w-full bg-white/5 border border-white/10 rounded-xl py-3 pl-12 pr-4 text-white placeholder-slate-500 focus:outline-none focus:border-emerald-500 focus:ring-1 focus:ring-emerald-500 transition-all"
                               placeholder="이메일 주소">
                    </div>

                    <div class="relative">
                        <i data-lucide="lock" class="absolute left-4 top-3.5 w-5 h-5 text-slate-400"></i>
                        <input type="password" name="password" id="password" required
                               class="w-full bg-white/5 border border-white/10 rounded-xl py-3 pl-12 pr-4 text-white placeholder-slate-500 focus:outline-none focus:border-emerald-500 focus:ring-1 focus:ring-emerald-500 transition-all"
                               placeholder="비밀번호">
                    </div>

                    <div class="relative">
                        <i data-lucide="check-circle" class="absolute left-4 top-3.5 w-5 h-5 text-slate-400"></i>
                        <input type="password" id="passwordConfirm" required
                               class="w-full bg-white/5 border border-white/10 rounded-xl py-3 pl-12 pr-4 text-white placeholder-slate-500 focus:outline-none focus:border-emerald-500 focus:ring-1 focus:ring-emerald-500 transition-all"
                               placeholder="비밀번호 확인">
                    </div>

                    <div class="grid grid-cols-2 gap-3">
                        <div class="relative">
                            <label class="block text-xs text-slate-400 mb-1 ml-1">나이</label>
                            <input type="number" name="age" required
                                   class="w-full bg-white/5 border border-white/10 rounded-xl py-3 px-4 text-white placeholder-slate-500 focus:outline-none focus:border-emerald-500 transition-all"
                                   placeholder="세">
                        </div>

                        <div class="relative">
                            <label class="block text-xs text-slate-400 mb-1 ml-1">성별</label>
                            <select name="gender" class="w-full bg-slate-800/50 border border-white/10 rounded-xl py-3 px-4 text-white focus:outline-none focus:border-emerald-500 transition-all appearance-none">
                                <option value="M">남성 (Male)</option>
                                <option value="F">여성 (Female)</option>
                            </select>
                        </div>
                    </div>

                    <div class="grid grid-cols-3 gap-3">
                        <div class="relative">
                            <label class="block text-xs text-slate-400 mb-1 ml-1">키 (cm)</label>
                            <input type="number" step="0.1" name="height" required
                                   class="w-full bg-white/5 border border-white/10 rounded-xl py-3 px-4 text-white placeholder-slate-500 focus:outline-none focus:border-emerald-500 transition-all"
                                   placeholder="Height">
                        </div>

                        <div class="relative">
                            <label class="block text-xs text-slate-400 mb-1 ml-1">현재 체중</label>
                            <input type="number" step="0.1" name="current_weight" required
                                   class="w-full bg-white/5 border border-white/10 rounded-xl py-3 px-4 text-white placeholder-slate-500 focus:outline-none focus:border-emerald-500 transition-all"
                                   placeholder="kg">
                        </div>
                    </div>

                    <button type="submit"
                            class="w-full bg-gradient-to-r from-emerald-500 to-teal-500 hover:from-emerald-600 hover:to-teal-600 text-white font-bold py-4 rounded-xl shadow-lg shadow-emerald-500/25 transition-all duration-300 transform hover:-translate-y-1 mt-4">
                        회원가입 완료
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
</div>

<script>
    lucide.createIcons();

    function validateForm() {
        const password = document.getElementById('password').value;
        const confirm = document.getElementById('passwordConfirm').value;

        if (password !== confirm) {
            alert("비밀번호가 일치하지 않습니다.");
            return false;
        }
        return true;
    }
</script>

</body>
</html>