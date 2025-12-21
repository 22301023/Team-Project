<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="ko">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>AI 운동 코치 - Health Tracker</title>
    <script src="https://cdn.tailwindcss.com"></script>
    <script src="https://unpkg.com/lucide@latest"></script>
    <style>
        @import url('https://fonts.googleapis.com/css2?family=Inter:wght@300;400;600;700&display=swap');
        body { font-family: 'Inter', sans-serif; }
        .backdrop-blur-md { backdrop-filter: blur(12px); }
        /* 입력 필드 포커스 시 테두리 색상 애니메이션 */
        .input-dark {
            background-color: rgba(30, 41, 59, 0.5);
            border: 1px solid rgba(255, 255, 255, 0.1);
            color: #e2e8f0;
            transition: all 0.3s ease;
        }
        .input-dark:focus {
            outline: none;
            border-color: #60a5fa;
            box-shadow: 0 0 0 2px rgba(96, 165, 250, 0.2);
            background-color: rgba(30, 41, 59, 0.8);
        }
    </style>
</head>
<body class="bg-slate-900 text-slate-200">

<div class="relative w-full min-h-screen bg-gradient-to-br from-slate-900 via-slate-800 to-slate-900 flex items-center justify-center overflow-hidden px-4">

    <div class="absolute top-1/4 -left-20 w-96 h-96 bg-blue-500/10 rounded-full blur-[100px] pointer-events-none"></div>
    <div class="absolute bottom-1/4 -right-20 w-96 h-96 bg-indigo-500/10 rounded-full blur-[100px] pointer-events-none"></div>

    <div class="relative z-10 w-full max-w-lg">

        <div class="mb-6">
            <a href="${pageContext.request.contextPath}/workout/list" class="inline-flex items-center gap-2 text-slate-400 hover:text-white transition-colors text-sm font-medium">
                <i data-lucide="arrow-left" class="w-4 h-4"></i> 목록으로 돌아가기
            </a>
        </div>

        <div class="bg-white/5 backdrop-blur-md border border-white/10 rounded-3xl p-8 shadow-2xl">

            <div class="text-center mb-8">
                <div class="inline-flex items-center justify-center p-3 bg-blue-500/20 rounded-full mb-4">
                    <i data-lucide="bot" class="w-8 h-8 text-blue-400"></i>
                </div>
                <h2 class="text-2xl font-bold text-white">AI 운동 코치</h2>
                <p class="text-slate-400 text-sm mt-2">자연어로 입력하면 AI가 칼로리를 계산해줍니다.<br>예: "오늘 한강에서 1시간 동안 자전거 탔어"</p>
            </div>

            <div class="relative mb-6">
                <input type="text" id="workoutText"
                       class="w-full h-14 pl-5 pr-32 rounded-xl bg-slate-800/50 border border-slate-600/50 text-white placeholder-slate-500 focus:outline-none focus:border-blue-500 focus:ring-1 focus:ring-blue-500 transition-all"
                       placeholder="운동 내용을 입력하세요..."
                       onkeydown="if(event.key === 'Enter') analyzeWorkout()">

                <button onclick="analyzeWorkout()"
                        class="absolute right-2 top-2 bottom-2 px-4 bg-blue-600 hover:bg-blue-500 text-white text-sm font-bold rounded-lg transition-colors flex items-center gap-2">
                    <i data-lucide="sparkles" class="w-4 h-4"></i>
                    분석
                </button>
            </div>

            <div id="loading" class="hidden text-center py-6">
                <div class="inline-block animate-spin text-blue-400 mb-2">
                    <i data-lucide="loader-2" class="w-8 h-8"></i>
                </div>
                <p class="text-sm text-slate-400">AI가 운동량을 분석하고 있습니다...</p>
            </div>

            <form action="${pageContext.request.contextPath}/workout/save" method="post" id="saveForm" class="hidden space-y-4 animate-fade-in-up">
                <hr class="border-white/10 my-6">

                <div class="flex items-center gap-2 mb-4">
                    <i data-lucide="check-circle-2" class="w-5 h-5 text-green-400"></i>
                    <span class="text-white font-bold">분석 완료</span>
                </div>

                <input type="hidden" name="description" id="description">

                <div>
                    <label class="block text-xs font-medium text-slate-400 mb-1 uppercase tracking-wider">Activity</label>
                    <div class="relative">
                        <i data-lucide="dumbbell" class="absolute left-3 top-3 w-5 h-5 text-slate-500"></i>
                        <input type="text" name="activityName" id="activityName" class="w-full pl-10 pr-4 py-3 rounded-xl input-dark" readonly>
                    </div>
                </div>

                <div class="grid grid-cols-2 gap-4">
                    <div>
                        <label class="block text-xs font-medium text-slate-400 mb-1 uppercase tracking-wider">Duration (Min)</label>
                        <div class="relative">
                            <i data-lucide="clock" class="absolute left-3 top-3 w-5 h-5 text-slate-500"></i>
                            <input type="number" name="durationMin" id="durationMin" class="w-full pl-10 pr-4 py-3 rounded-xl input-dark">
                        </div>
                    </div>
                    <div>
                        <label class="block text-xs font-medium text-slate-400 mb-1 uppercase tracking-wider">Calories</label>
                        <div class="relative">
                            <i data-lucide="flame" class="absolute left-3 top-3 w-5 h-5 text-orange-500/80"></i>
                            <input type="number" name="burnedCalories" id="burnedCalories" class="w-full pl-10 pr-4 py-3 rounded-xl input-dark">
                        </div>
                    </div>
                </div>

                <button type="submit" class="w-full mt-6 py-3.5 bg-gradient-to-r from-blue-600 to-indigo-600 hover:from-blue-500 hover:to-indigo-500 text-white font-bold rounded-xl shadow-lg shadow-blue-500/25 transition-all transform hover:scale-[1.02]">
                    기록 저장하기
                </button>
            </form>
        </div>
    </div>
</div>

<script>
    // 아이콘 렌더링
    lucide.createIcons();

    function analyzeWorkout() {
        var text = document.getElementById("workoutText").value;
        if(!text) { alert("운동 내용을 입력해주세요!"); return; }

        // 로딩 표시, 폼 숨기기
        document.getElementById("loading").classList.remove("hidden");
        document.getElementById("saveForm").classList.add("hidden");

        var formData = new FormData();
        formData.append("text", text);

        fetch("${pageContext.request.contextPath}/workout/analyze", {
            method: "POST",
            body: formData
        })
            .then(response => response.json())
            .then(data => {
                // 로딩 숨기기
                document.getElementById("loading").classList.add("hidden");

                // 데이터 채우기
                document.getElementById("description").value = text;
                document.getElementById("activityName").value = data.activityName;
                document.getElementById("durationMin").value = data.durationMin;
                document.getElementById("burnedCalories").value = data.burnedCalories;

                // 폼 보여주기
                document.getElementById("saveForm").classList.remove("hidden");
            })
            .catch(err => {
                alert("분석 중 오류가 발생했습니다.");
                document.getElementById("loading").classList.add("hidden");
                console.error(err);
            });
    }
</script>
</body>
</html>