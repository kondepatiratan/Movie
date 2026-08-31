<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<jsp:include page="common/header.jsp"/>

<!-- Header Section with Add Button -->
<section class="flex flex-col sm:flex-row justify-between items-start sm:items-center gap-4 mb-10">
    <div class="text-center sm:text-left">
        <h1 class="font-outfit font-black text-3xl md:text-5xl text-white tracking-tight mb-2">
            ADMINISTRATIVE <span class="bg-gradient-to-r from-red-500 to-indigo-500 bg-clip-text text-transparent">DASHBOARD</span>
        </h1>
        <p class="text-sm text-gray-400">
            Create, retrieve, update, and delete movies in the database.
        </p>
    </div>
    
    <a href="/movies/add" class="btn btn-error shadow-neon-red px-6 py-3 rounded-2xl text-white font-extrabold flex items-center gap-2 hover:scale-105 active:scale-95 transition-all w-full sm:w-auto">
        <i class="fa-solid fa-plus text-sm"></i> Add New Movie
    </a>
</section>

<!-- Alerts Panel -->
<c:if test="${not empty successMessage}">
    <div class="alert bg-emerald-950/30 border border-emerald-500/20 text-emerald-400 p-4 rounded-2xl mb-6 shadow-md flex items-center gap-3 animate-fade-in">
        <div class="p-1 bg-emerald-500/10 rounded-lg text-emerald-400">
            <i class="fa-solid fa-circle-check text-lg"></i>
        </div>
        <span class="text-sm font-semibold">${successMessage}</span>
    </div>
</c:if>

<c:if test="${not empty errorMessage}">
    <div class="alert bg-red-950/30 border border-red-500/20 text-red-400 p-4 rounded-2xl mb-6 shadow-md flex items-center gap-3 animate-fade-in">
        <div class="p-1 bg-red-500/10 rounded-lg text-red-400">
            <i class="fa-solid fa-triangle-exclamation text-lg"></i>
        </div>
        <span class="text-sm font-semibold">${errorMessage}</span>
    </div>
</c:if>

<!-- CRUD Table Board -->
<section class="glass-panel rounded-3xl overflow-hidden shadow-2xl border border-gray-800/80">
    <div class="overflow-x-auto w-full">
        <table class="table table-md w-full text-left border-collapse">
            <thead>
                <tr class="bg-gray-950/60 border-b border-gray-900 text-gray-400 uppercase tracking-widest text-[11px] font-extrabold">
                    <th class="py-5 px-6">Movie</th>
                    <th class="py-5 px-6">Genre</th>
                    <th class="py-5 px-6">Year</th>
                    <th class="py-5 px-6">Duration</th>
                    <th class="py-5 px-6 text-center">Rating</th>
                    <th class="py-5 px-6 text-center">Spotlight</th>
                    <th class="py-5 px-6 text-right">Actions</th>
                </tr>
            </thead>
            <tbody class="divide-y divide-gray-900/60">
                <c:forEach items="${movies}" var="m">
                    <tr class="hover:bg-gray-900/30 transition-colors group">
                        <!-- Title & Poster Thumbnail -->
                        <td class="py-4 px-6 flex items-center gap-4">
                            <div class="avatar">
                                <div class="w-12 h-16 rounded-lg overflow-hidden border border-gray-850 shadow">
                                    <img src="${m.posterUrl}" alt="${m.title}" class="object-cover" />
                                </div>
                            </div>
                            <div class="space-y-0.5">
                                <a href="/movies/${m.id}" class="font-outfit font-bold text-white group-hover:text-red-400 transition-colors text-sm md:text-base">${m.title}</a>
                                <p class="text-xs text-gray-500">Dir: ${m.director}</p>
                            </div>
                        </td>
                        
                        <!-- Genre -->
                        <td class="py-4 px-6">
                            <span class="badge bg-gray-900/80 border border-gray-850 text-gray-300 text-xs font-semibold px-2 py-0.5 rounded-lg">
                                ${m.genre}
                            </span>
                        </td>
                        
                        <!-- Year -->
                        <td class="py-4 px-6 font-medium text-gray-300 text-sm">
                            ${m.releaseYear}
                        </td>
                        
                        <!-- Duration -->
                        <td class="py-4 px-6 font-medium text-gray-400 text-xs">
                            ${m.duration} mins
                        </td>
                        
                        <!-- Rating -->
                        <td class="py-4 px-6 text-center">
                            <div class="inline-flex items-center gap-1 px-2.5 py-0.5 bg-yellow-950/20 border border-yellow-600/20 text-yellow-400 font-bold rounded-lg text-xs">
                                <i class="fa-solid fa-star text-[10px]"></i> ${m.rating}
                            </div>
                        </td>
                        
                        <!-- Spotlight Status -->
                        <td class="py-4 px-6 text-center">
                            <c:choose>
                                <c:when test="${m.featured}">
                                    <span class="badge badge-error gap-1 text-[9px] uppercase font-bold tracking-wider rounded-md py-1 px-2 shadow-neon-red">
                                        <i class="fa-solid fa-check text-[8px]"></i> Active
                                    </span>
                                </c:when>
                                <c:otherwise>
                                    <span class="badge bg-gray-900 border border-gray-850 text-gray-600 text-[9px] uppercase font-semibold tracking-wider rounded-md py-1 px-2">
                                        Inactive
                                    </span>
                                </c:otherwise>
                            </c:choose>
                        </td>
                        
                        <!-- Operations Links -->
                        <td class="py-4 px-6 text-right">
                            <div class="inline-flex gap-2.5">
                                <a href="/movies/edit/${m.id}" class="btn btn-sm btn-ghost hover:bg-indigo-600/10 hover:text-indigo-400 border border-gray-850 hover:border-indigo-500/50 rounded-xl px-3 transition-all text-gray-400" title="Edit details">
                                    <i class="fa-solid fa-pen text-xs"></i>
                                </a>
                                <a href="/movies/delete/${m.id}" onclick="return confirm('Are you sure you want to delete this movie? This action is permanent.');" 
                                   class="btn btn-sm btn-ghost hover:bg-red-600/10 hover:text-red-500 border border-gray-850 hover:border-red-500/50 rounded-xl px-3 transition-all text-gray-400" title="Delete movie">
                                    <i class="fa-solid fa-trash-can text-xs"></i>
                                </a>
                            </div>
                        </td>
                    </tr>
                </c:forEach>
            </tbody>
        </table>
    </div>
    
    <!-- Empty State for Table -->
    <c:if test="${empty movies}">
        <div class="flex flex-col items-center justify-center p-12 text-center space-y-3">
            <i class="fa-solid fa-film text-3xl text-gray-700"></i>
            <p class="text-sm text-gray-400">No movies found in the database. Get started by adding one!</p>
            <a href="/movies/add" class="btn btn-sm btn-error shadow-neon-red text-white font-bold rounded-xl px-6">
                Add Movie
            </a>
        </div>
    </c:if>
</section>
