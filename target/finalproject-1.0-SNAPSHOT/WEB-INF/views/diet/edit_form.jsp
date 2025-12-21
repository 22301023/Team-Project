<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="ko">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>식단 수정 - Nutriscan</title>
    <script src="https://cdn.tailwindcss.com"></script>
    <script src="https://unpkg.com/lucide@latest"></script>
    <style>
        @import url('https://fonts.googleapis.com/css2?family=Inter:wght@300;400;600;700&display=swap');
        body { font-family: 'Inter', sans-serif; }
        .backdrop-blur-md { backdrop-filter: blur(12px); }
        /* 숫자 입력 화살표 숨기기 */
        input[type=number]::-webkit-inner-spin-button,
        input[type=number]::-webkit-outer-spin-button {
            -webkit-appearance: none;
            margin: 0;
        }
    </style>
</head>
<body class="bg-slate-900 text-slate-200">

<div class="relative w-full min-h-screen bg-gradient-to-br from-slate-900 via-slate-800 to-slate-900 flex items-center justify-center overflow-hidden p-6">

    <div class="absolute inset-0 pointer-events-none">
        <div class="absolute top-1/4 left-1/4 w-96 h-96 bg-emerald-500/10 rounded-full blur-[100px]"></div>
        <div class="absolute bottom-1/4 right-1/4 w-96 h-96 bg-teal-500/10 rounded-full blur-[100px]"></div>
    </div>

    <div class="relative w-full max-w-lg">
        <div class="bg-white/5 backdrop-blur-xl border border-white/10 rounded-3xl p-8 shadow-2xl">

            <div class="text-center mb-8">
                <div class="inline-flex items-center justify-center w-16 h-16 rounded-2xl bg-gradient-to-tr from-emerald-500 to-teal-500 mb-4 shadow-lg shadow-emerald-500/20">
                    <i data-lucide="pencil" class="w-8 h-8 text-white"></i>
                </div>
                <h2 class="text-2xl font-bold text-white">식단 정보 수정</h2>
                <p class="text-slate-400 text-sm mt-1">기록된 영양 정보를 수정합니다.</p>
            </div>

            <form action="${pageContext.request.contextPath}/diet/edit/save" method="post" class="space-y-5">
                <input type="hidden" name="dietId" value="${diet.dietId}">
                <input type="hidden" name="imageUrl" value="${diet.imageUrl}">

                <div>
                    <label class="block text-xs font-medium text-slate-400 mb-1 uppercase tracking-wider">Meal Type</label>
                    <div class="relative">
                        <i data-lucide="utensils" class="absolute left-3 top-3.5 w-5 h-5 text-slate-500"></i>
                        <select name="mealType" class="w-full pl-10 pr-4 py-3 rounded-xl bg-slate-800/50 border border-slate-600/50 text-white focus:outline-none focus:border-emerald-500 transition-all appearance-none">
                            <option value="BREAKFAST" ${diet.mealType == 'BREAKFAST' ? 'selected' : ''}>🍳 아침 (Breakfast)</option>
                            <option value="LUNCH" ${diet.mealType == 'LUNCH' ? 'selected' : ''}>🍱 점심 (Lunch)</option>
                            <option value="DINNER" ${diet.mealType == 'DINNER' ? 'selected' : ''}>🍽️ 저녁 (Dinner)</option>
                            <option value="SNACK" ${diet.mealType == 'SNACK' ? 'selected' : ''}>🍪 간식 (Snack)</option>
                        </select>
                        <i data-lucide="chevron-down" class="absolute right-3 top-3.5 w-5 h-5 text-slate-500 pointer-events-none"></i>
                    </div>
                </div>

                <div>
                    <label class="block text-xs font-medium text-slate-400 mb-1 uppercase tracking-wider">Food Name</label>
                    <input type="text" name="foodName" value="${diet.foodName}" required
                           class="w-full px-4 py-3 rounded-xl bg-slate-800/50 border border-slate-600/50 text-white focus:outline-none focus:border-emerald-500 transition-all placeholder-slate-600">
                </div>

                <div class="grid grid-cols-2 gap-4">
                    <div class="col-span-2">
                        <label class="block text-xs font-medium text-emerald-400 mb-1 uppercase tracking-wider">Calories (kcal)</label>
                        <input type="number" name="calories" value="${diet.calories}"
                               class="w-full px-4 py-3 rounded-xl bg-slate-800/50 border border-emerald-500/30 text-emerald-300 font-bold text-lg focus:outline-none focus:border-emerald-500 transition-all">
                    </div>

                    <div>
                        <label class="block text-xs font-medium text-slate-400 mb-1 uppercase tracking-wider">Carbs (g)</label>
                        <input type="number" step="0.1" name="carbs" value="${diet.carbs}"
                               class="w-full px-4 py-3 rounded-xl bg-slate-800/50 border border-slate-600/50 text-white focus:outline-none focus:border-blue-400 transition-all">
                    </div>

                    <div>
                        <label class="block text-xs font-medium text-slate-400 mb-1 uppercase tracking-wider">Protein (g)</label>
                        <input type="number" step="0.1" name="protein" value="${diet.protein}"
                               class="w-full px-4 py-3 rounded-xl bg-slate-800/50 border border-slate-600/50 text-white focus:outline-none focus:border-purple-400 transition-all">
                    </div>

                    <div class="col-span-2">
                        <label class="block text-xs font-medium text-slate-400 mb-1 uppercase tracking-wider">Fat (g)</label>
                        <input type="number" step="0.1" name="fat" value="${diet.fat}"
                               class="w-full px-4 py-3 rounded-xl bg-slate-800/50 border border-slate-600/50 text-white focus:outline-none focus:border-yellow-400 transition-all">
                    </div>
                </div>

                <div class="flex gap-3 mt-8 pt-4 border-t border-white/10">
                    <a href="${pageContext.request.contextPath}/diet/list"
                       class="flex-1 py-3.5 rounded-xl bg-slate-700/50 hover:bg-slate-700 text-slate-300 font-bold text-center transition-all">
                        취소
                    </a>
                    <button type="submit"
                            class="flex-1 py-3.5 rounded-xl bg-gradient-to-r from-emerald-500 to-teal-600 hover:from-emerald-400 hover:to-teal-500 text-white font-bold shadow-lg shadow-emerald-500/20 transition-all transform hover:scale-[1.02]">
                        수정 완료
                    </button>
                </div>
            </form>
        </div>
    </div>
</div>

<script>
    lucide.createIcons();
</script>

</body>
</html>