<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="ko">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>운동 기록 수정 - Health Tracker</title>
    <script src="https://cdn.tailwindcss.com"></script>
    <script src="https://unpkg.com/lucide@latest"></script>
    <style>
        @import url('https://fonts.googleapis.com/css2?family=Inter:wght@300;400;600;700&display=swap');
        body { font-family: 'Inter', sans-serif; }
        .backdrop-blur-md { backdrop-filter: blur(12px); }
        .input-dark {
            background-color: rgba(30, 41, 59, 0.5);
            border: 1px solid rgba(255, 255, 255, 0.1);
            color: #e2e8f0;
            transition: all 0.3s ease;
        }
        .input-dark:focus {
            outline: none;
            border-color: #f59e0b; /* 수정 모드 포인트 컬러 (Amber) */
            box-shadow: 0 0 0 2px rgba(245, 158, 11, 0.2);
            background-color: rgba(30, 41, 59, 0.8);
        }
    </style>
</head>
<body class="bg-slate-900 text-slate-200">

<div class="relative w-full min-h-screen bg-gradient-to-br from-slate-900 via-slate-800 to-slate-900 flex items-center justify-center px-4 overflow-hidden">

    <div class="absolute top-1/4 right-1/4 w-96 h-96 bg-amber-500/10 rounded-full blur-[100px] pointer-events-none"></div>

    <div class="relative z-10 w-full max-w-lg">

        <div class="bg-white/5 backdrop-blur-md border border-white/10 rounded-3xl p-8 shadow-2xl">

            <div class="text-center mb-8">
                <div class="inline-flex items-center justify-center p-3 bg-amber-500/20 rounded-full mb-4">
                    <i data-lucide="pencil" class="w-6 h-6 text-amber-400"></i>
                </div>
                <h2 class="text-2xl font-bold text-white">기록 수정하기</h2>
                <p class="text-slate-400 text-sm mt-1">잘못 기입된 내용을 수정해주세요.</p>
            </div>

            <form action="${pageContext.request.contextPath}/workout/edit/save" method="post" class="space-y-5">
                <input type="hidden" name="workoutId" value="${workout.workoutId}">

                <div>
                    <label class="block text-xs font-medium text-slate-400 mb-1 uppercase tracking-wider">Memo</label>
                    <input type="text" name="description" value="${workout.description}"
                           class="w-full px-4 py-3 rounded-xl input-dark placeholder-slate-600" placeholder="운동 메모">
                </div>

                <div>
                    <label class="block text-xs font-medium text-slate-400 mb-1 uppercase tracking-wider">Activity Name</label>
                    <div class="relative">
                        <i data-lucide="dumbbell" class="absolute left-3 top-3 w-5 h-5 text-slate-500"></i>
                        <input type="text" name="activityName" value="${workout.activityName}" required
                               class="w-full pl-10 pr-4 py-3 rounded-xl input-dark">
                    </div>
                </div>

                <div class="grid grid-cols-2 gap-4">
                    <div>
                        <label class="block text-xs font-medium text-slate-400 mb-1 uppercase tracking-wider">Time (Min)</label>
                        <div class="relative">
                            <i data-lucide="clock" class="absolute left-3 top-3 w-5 h-5 text-slate-500"></i>
                            <input type="number" name="durationMin" value="${workout.durationMin}"
                                   class="w-full pl-10 pr-4 py-3 rounded-xl input-dark">
                        </div>
                    </div>
                    <div>
                        <label class="block text-xs font-medium text-slate-400 mb-1 uppercase tracking-wider">Calories</label>
                        <div class="relative">
                            <i data-lucide="flame" class="absolute left-3 top-3 w-5 h-5 text-slate-500"></i>
                            <input type="number" name="burnedCalories" value="${workout.burnedCalories}"
                                   class="w-full pl-10 pr-4 py-3 rounded-xl input-dark">
                        </div>
                    </div>
                </div>

                <div class="flex gap-3 mt-8 pt-4 border-t border-white/10">
                    <a href="${pageContext.request.contextPath}/workout/list"
                       class="flex-1 py-3 text-center rounded-xl border border-slate-600 text-slate-300 hover:bg-white/5 hover:text-white transition-all font-semibold">
                        취소
                    </a>
                    <button type="submit"
                            class="flex-1 py-3 bg-gradient-to-r from-amber-500 to-orange-600 hover:from-amber-400 hover:to-orange-500 text-white font-bold rounded-xl shadow-lg shadow-orange-500/20 transition-all transform hover:scale-[1.02]">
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