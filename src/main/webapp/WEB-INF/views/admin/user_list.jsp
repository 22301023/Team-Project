<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!DOCTYPE html>
<html lang="ko">
<head>
    <meta charset="UTF-8">
    <title>회원 관리 - Admin</title>
    <script src="https://cdn.tailwindcss.com"></script>
    <script src="https://unpkg.com/lucide@latest"></script>
    <style>
        @import url('https://fonts.googleapis.com/css2?family=Inter:wght@300;400;600;700&display=swap');
        body { font-family: 'Inter', sans-serif; }
        .backdrop-blur-md { backdrop-filter: blur(12px); }
    </style>
</head>
<body class="bg-slate-900 text-slate-200">
<div class="relative w-full min-h-screen bg-gradient-to-br from-slate-900 via-slate-800 to-slate-900 overflow-hidden">
    <div class="relative z-10 max-w-6xl mx-auto px-6 py-10">

        <div class="flex justify-between items-center mb-8">
            <h2 class="text-2xl font-bold text-white flex items-center gap-2">
                <i data-lucide="users" class="text-blue-400"></i> 회원 관리
            </h2>
            <a href="${pageContext.request.contextPath}/adminPage"
               class="px-4 py-2 rounded-xl bg-white/5 hover:bg-white/10 border border-white/10 text-slate-300 text-sm">
                &larr; 돌아가기
            </a>
        </div>

        <div class="bg-white/5 backdrop-blur-md border border-white/10 rounded-3xl overflow-hidden shadow-2xl">
            <table class="w-full text-left">
                <thead class="bg-white/5 text-slate-400 text-sm uppercase">
                <tr>
                    <th class="p-5 text-center">ID</th>
                    <th class="p-5">닉네임 / 이메일</th>
                    <th class="p-5">가입일</th>
                    <th class="p-5 text-center">관리</th>
                </tr>
                </thead>
                <tbody class="divide-y divide-white/5">
                <c:forEach var="u" items="${userList}">
                    <tr class="hover:bg-white/5 transition-colors">
                        <td class="p-5 text-center text-slate-500 font-mono">#${u.user_id}</td>
                        <td class="p-5">
                            <div>
                                <p class="font-bold text-white">${u.nickname}</p>
                                <p class="text-xs text-slate-500">${u.email}</p>
                            </div>
                        </td>
                        <td class="p-5 text-slate-400 text-sm">
                            <fmt:formatDate value="${u.created_at}" pattern="yyyy-MM-dd HH:mm"/>
                        </td>
                        <td class="p-5 text-center">
                            <c:if test="${u.nickname ne 'admin'}">
                                <a href="${pageContext.request.contextPath}/admin/user/delete/${u.user_id}"
                                   onclick="return confirm('정말 [${u.nickname}] 회원을 삭제하시겠습니까?');"
                                   class="inline-flex items-center gap-1 px-3 py-1.5 rounded-lg bg-red-500/10 text-red-400 hover:bg-red-500/20 text-xs font-bold transition-all">
                                    <i data-lucide="trash-2" class="w-3 h-3"></i> 삭제
                                </a>
                            </c:if>
                            <c:if test="${u.nickname eq 'admin'}">
                                <span class="text-xs text-emerald-500 font-bold border border-emerald-500/30 px-2 py-1 rounded">ADMIN</span>
                            </c:if>
                        </td>
                    </tr>
                </c:forEach>
                </tbody>
            </table>
            <c:if test="${empty userList}">
                <div class="p-10 text-center text-slate-500">회원 목록이 없습니다.</div>
            </c:if>
        </div>
    </div>
</div>
<script>lucide.createIcons();</script>
</body>
</html>