<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="ko">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>AI 식단 분석 - Nutriscan</title>
    <script src="https://cdn.tailwindcss.com"></script>
    <script src="https://unpkg.com/lucide@latest"></script>
    <style>
        @import url('https://fonts.googleapis.com/css2?family=Inter:wght@300;400;600;700&display=swap');
        body { font-family: 'Inter', sans-serif; }
        .backdrop-blur-md { backdrop-filter: blur(12px); }
        /* input[type="file"] 커스텀 */
        .file-input-wrapper:hover .file-input-button { @apply bg-white/20; }
    </style>
</head>
<body class="bg-slate-900 text-slate-200">

<div class="relative w-full min-h-screen bg-gradient-to-br from-slate-900 via-slate-800 to-slate-900 overflow-hidden">

    <div class="absolute inset-0">
        <div class="absolute inset-0 bg-gradient-to-t from-slate-900 via-slate-900/40 to-transparent"></div>
    </div>

    <div class="relative z-10 flex flex-col items-center justify-center min-h-screen px-6 py-12">
        <div class="max-w-xl w-full">

            <div class="text-center mb-10 space-y-4">
                <div class="inline-flex items-center gap-3 px-6 py-3 rounded-full bg-emerald-500/10 border border-emerald-500/20 backdrop-blur-sm">
                    <i data-lucide="camera" class="w-6 h-6 text-emerald-400"></i>
                    <span class="text-emerald-400 tracking-wider font-semibold uppercase text-sm">AI Analysis</span>
                </div>
                <h2 class="text-4xl font-bold text-white tracking-tight">식단 분석</h2>
                <p class="text-slate-400">사진을 업로드하면 AI가 영양 성분을 분석합니다.</p>
            </div>

            <div class="bg-white/5 backdrop-blur-md rounded-3xl p-8 border border-white/10 shadow-2xl space-y-8">

                <div class="space-y-4">
                    <label class="text-sm font-medium text-slate-300 ml-1">음식 사진을 선택하세요</label>
                    <div class="relative group">
                        <input type="file" id="fileInput" accept="image/*" onchange="previewImage(event)"
                               class="absolute inset-0 w-full h-full opacity-0 cursor-pointer z-10">
                        <div class="flex items-center justify-between bg-slate-900/50 border border-white/10 rounded-2xl px-5 py-4 group-hover:border-emerald-500/50 transition-all">
                            <span id="fileNameDisplay" class="text-slate-500 text-sm italic">선택된 파일 없음</span>
                            <div class="bg-white/10 px-4 py-1.5 rounded-xl text-xs font-semibold text-white border border-white/10">파일 찾기</div>
                        </div>
                    </div>
                </div>

                <div class="flex justify-center">
                    <img id="preview" class="hidden max-w-full h-64 object-cover rounded-2xl border border-white/10 shadow-inner" />
                </div>

                <button onclick="analyzeFood()"
                        class="w-full bg-emerald-500 hover:bg-emerald-400 text-white font-bold py-4 rounded-2xl shadow-lg shadow-emerald-500/20 transition-all transform active:scale-95 flex items-center justify-center gap-2 text-lg">
                    <i data-lucide="cpu" class="w-5 h-5"></i> AI 분석 시작
                </button>

                <form action="${pageContext.request.contextPath}/diet/save" method="post" id="saveForm" class="hidden pt-6 border-t border-white/10 space-y-6">
                    <h4 class="text-xl font-bold text-white flex items-center gap-2">
                        <i data-lucide="bar-chart-3" class="text-emerald-400 w-5 h-5"></i> 분석 결과 (수정 가능)
                    </h4>

                    <div class="space-y-2">
                        <label class="text-sm text-slate-400 ml-1">음식 이름</label>
                        <input type="text" name="food_Name" id="foodName" required
                               class="w-full bg-slate-900/50 border border-white/10 rounded-xl px-4 py-3 text-white focus:outline-none focus:ring-2 focus:ring-emerald-500/50 transition-all">
                    </div>

                    <div class="grid grid-cols-2 gap-4">
                        <div class="space-y-2">
                            <label class="text-sm text-slate-400 ml-1">칼로리 (kcal)</label>
                            <input type="number" name="calories" id="calories"
                                   class="w-full bg-slate-900/50 border border-white/10 rounded-xl px-4 py-3 text-white focus:outline-none focus:ring-2 focus:ring-emerald-500/50 transition-all">
                        </div>
                        <div class="space-y-2">
                            <label class="text-sm text-slate-400 ml-1">탄수화물 (g)</label>
                            <input type="number" step="0.1" name="carbs" id="carbs"
                                   class="w-full bg-slate-900/50 border border-white/10 rounded-xl px-4 py-3 text-white focus:outline-none focus:ring-2 focus:ring-emerald-500/50 transition-all">
                        </div>
                        <div class="space-y-2">
                            <label class="text-sm text-slate-400 ml-1">단백질 (g)</label>
                            <input type="number" step="0.1" name="protein" id="protein"
                                   class="w-full bg-slate-900/50 border border-white/10 rounded-xl px-4 py-3 text-white focus:outline-none focus:ring-2 focus:ring-emerald-500/50 transition-all">
                        </div>
                        <div class="space-y-2">
                            <label class="text-sm text-slate-400 ml-1">지방 (g)</label>
                            <input type="number" step="0.1" name="fat" id="fat"
                                   class="w-full bg-slate-900/50 border border-white/10 rounded-xl px-4 py-3 text-white focus:outline-none focus:ring-2 focus:ring-emerald-500/50 transition-all">
                        </div>
                    </div>

                    <div class="mb-4">
                        <label class="block text-xs font-medium text-slate-400 mb-1 uppercase tracking-wider">Meal Type</label>
                        <div class="relative">
                            <i data-lucide="utensils" class="absolute left-3 top-3.5 w-5 h-5 text-slate-500"></i>
                            <select name="mealType" class="w-full pl-10 pr-4 py-3 rounded-xl bg-slate-800/50 border border-slate-600/50 text-white focus:outline-none focus:border-green-500 transition-all appearance-none">
                                <option value="BREAKFAST">🍳 아침 (Breakfast)</option>
                                <option value="LUNCH">🍱 점심 (Lunch)</option>
                                <option value="DINNER">🍽️ 저녁 (Dinner)</option>
                                <option value="SNACK">🍪 간식 (Snack)</option>
                            </select>
                            <i data-lucide="chevron-down" class="absolute right-3 top-3.5 w-5 h-5 text-slate-500 pointer-events-none"></i>
                        </div>
                    </div>

                    <button type="submit"
                            class="w-full bg-white hover:bg-slate-100 text-slate-900 font-bold py-4 rounded-2xl transition-all transform active:scale-95 text-lg">
                        저장하기
                    </button>
                </form>
            </div>

            <div class="text-center mt-8">
                <a href="${pageContext.request.contextPath}/diet/list" class="text-slate-500 hover:text-emerald-400 text-sm transition-colors flex items-center justify-center gap-2">
                    <i data-lucide="arrow-left" class="w-4 h-4"></i> 기록 목록으로 돌아가기
                </a>
            </div>
        </div>
    </div>

    <div id="loading" class="hidden fixed inset-0 z-50 flex flex-col items-center justify-center bg-slate-900/90 backdrop-blur-sm">
        <div class="relative w-20 h-20">
            <div class="absolute inset-0 border-4 border-emerald-500/20 rounded-full"></div>
            <div class="absolute inset-0 border-4 border-emerald-500 border-t-transparent rounded-full animate-spin"></div>
        </div>
        <h4 class="mt-6 text-xl font-semibold text-white">AI가 이미지를 분석 중입니다...</h4>
        <p class="text-slate-500 mt-2">잠시만 기다려 주세요.</p>
    </div>

    <div class="absolute top-1/4 -left-20 w-72 h-72 bg-emerald-500/10 rounded-full blur-[100px]"></div>
    <div class="absolute bottom-1/4 -right-20 w-96 h-96 bg-cyan-500/10 rounded-full blur-[100px]"></div>
</div>

<script>
    lucide.createIcons();

    function previewImage(event) {
        var file = event.target.files[0];
        if(file) {
            document.getElementById('fileNameDisplay').textContent = file.name;
            var reader = new FileReader();
            reader.onload = function(){
                var output = document.getElementById('preview');
                output.src = reader.result;
                output.classList.remove('hidden');
            };
            reader.readAsDataURL(file);
        }
    }

    function analyzeFood() {
        var fileInput = document.getElementById('fileInput');
        if(fileInput.files.length === 0) {
            alert("사진을 먼저 선택해주세요!");
            return;
        }

        var formData = new FormData();
        formData.append("file", fileInput.files[0]);

        document.getElementById('loading').classList.remove('hidden');
        document.getElementById('saveForm').classList.add('hidden');

        fetch('${pageContext.request.contextPath}/diet/analyze', {
            method: 'POST',
            body: formData
        })
            .then(response => response.json())
            .then(data => {
                document.getElementById('loading').classList.add('hidden');
                if(data) {
                    // VO 필드명에 맞춰 데이터 매핑 (food_Name 등 수정 필요시 체크)
                    document.getElementById('foodName').value = data.food_Name || data.foodName || "";
                    document.getElementById('calories').value = data.calories || 0;
                    document.getElementById('carbs').value = data.carbs || 0;
                    document.getElementById('protein').value = data.protein || 0;
                    document.getElementById('fat').value = data.fat || 0;

                    document.getElementById('saveForm').classList.remove('hidden');
                    // 부드러운 스크롤 효과
                    window.scrollTo({ top: document.body.scrollHeight, behavior: 'smooth' });
                } else {
                    alert("분석 실패: 데이터를 받아오지 못했습니다.");
                }
            })
            .catch(error => {
                console.error('Error:', error);
                document.getElementById('loading').classList.add('hidden');
                alert("서버 통신 오류가 발생했습니다.");
            });
    }
</script>

</body>
</html>