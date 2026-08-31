<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<jsp:include page="common/header.jsp"/>

<!-- Header Section -->
<section class="mb-10 text-center md:text-left">
    <h1 class="font-outfit font-black text-3xl md:text-5xl text-white tracking-tight mb-2">
        EXPLORE THE <span class="bg-gradient-to-r from-red-500 to-indigo-500 bg-clip-text text-transparent">CATALOG</span>
    </h1>
    <p class="text-sm md:text-base text-gray-400 max-w-xl">
        Discover and search through our entire directory of cinematic wonders. Filter by genres, titles, directors, and more.
    </p>
</section>

<!-- SEARCH & FILTER UTILITY BOARD -->
<section class="mb-8">
    <div class="glass-panel p-6 rounded-3xl shadow-xl">
        <!-- Search bar -->
        <form action="/movies" method="GET" class="flex flex-col md:flex-row gap-4 items-stretch mb-6">
            <div class="relative flex-grow">
                <input type="text" name="title" value="${selectedTitle}" placeholder="Search movies by title, director, etc..." 
                       class="input input-bordered w-full pl-12 pr-4 py-3.5 bg-gray-950/50 border-gray-800/80 rounded-2xl focus:border-red-500 focus:outline-none focus:ring-1 focus:ring-red-500 text-gray-200 placeholder-gray-500" />
                <i class="fa-solid fa-magnifying-glass absolute left-4.5 top-1/2 -translate-y-1/2 text-gray-500 text-sm"></i>
            </div>
            
            <input type="hidden" name="genre" value="${selectedGenre}" />
            
            <div class="flex gap-3">
                <button type="submit" class="btn btn-error shadow-neon-red flex-grow md:flex-grow-0 px-8 rounded-2xl text-white font-extrabold hover:scale-102 active:scale-98 transition-all">
                    Search
                </button>
                <c:if test="${not empty selectedTitle || (not empty selectedGenre && selectedGenre != 'All')}">
                    <a href="/movies" class="btn btn-outline border-gray-800 text-gray-400 hover:text-white hover:bg-gray-800 rounded-2xl font-bold transition-all flex items-center gap-1.5">
                        <i class="fa-solid fa-arrow-rotate-right text-xs"></i> Reset
                    </a>
                </c:if>
            </div>
        </form>
        
        <!-- Genre Filter Pills -->
        <div>
            <p class="text-xs font-bold text-gray-500 uppercase tracking-widest mb-3">Filter by Genre</p>
            <div class="flex flex-wrap gap-2">
                <!-- All Genres Button -->
                <a href="/movies?title=${selectedTitle}" 
                   class="px-4 py-2 rounded-xl text-xs font-semibold border transition-all duration-300 ${empty selectedGenre || selectedGenre == 'All' ? 'bg-gradient-to-r from-red-600 to-red-700 border-red-600 text-white shadow-neon-red' : 'border-gray-800 hover:border-gray-700 bg-gray-900/40 text-gray-400 hover:text-white'}">
                    <i class="fa-solid fa-layer-group mr-1"></i> All Genres
                </a>
                
                <!-- Individual Genre Buttons -->
                <c:forEach items="${genres}" var="genre">
                    <a href="/movies?genre=${genre}&title=${selectedTitle}" 
                       class="px-4 py-2 rounded-xl text-xs font-semibold border transition-all duration-300 ${selectedGenre == genre ? 'bg-gradient-to-r from-red-600 to-red-700 border-red-600 text-white shadow-neon-red' : 'border-gray-800 hover:border-gray-700 bg-gray-900/40 text-gray-400 hover:text-white'}">
                        ${genre}
                    </a>
                </c:forEach>
            </div>
        </div>
    </div>
</section>

<!-- RESULTS LIST -->
<section class="min-h-[400px]">
    <!-- Results Header -->
    <div class="flex justify-between items-center mb-6">
        <h3 class="text-gray-400 text-sm font-medium">
            Showing <span class="text-white font-bold">${movies.size()}</span> movies
            <c:if test="${not empty selectedGenre && selectedGenre != 'All'}">
                in <span class="text-red-500 font-semibold">${selectedGenre}</span>
            </c:if>
            <c:if test="${not empty selectedTitle}">
                matching "<span class="text-red-500 font-semibold">${selectedTitle}</span>"
            </c:if>
        </h3>
    </div>

    <!-- Empty State -->
    <c:if test="${empty movies}">
        <div class="flex flex-col items-center justify-center p-12 glass-panel rounded-3xl border border-dashed border-gray-800 text-center space-y-4 max-w-xl mx-auto mt-8 shadow-lg">
            <div class="w-16 h-16 rounded-full bg-gray-900/80 flex items-center justify-center border border-gray-850 text-gray-500 text-2xl shadow-inner">
                <i class="fa-solid fa-video-slash"></i>
            </div>
            <div class="space-y-1">
                <h4 class="text-lg font-outfit font-bold text-white">No Movies Found</h4>
                <p class="text-sm text-gray-400">We couldn't find any movies matching your current filters. Try adjusting your query or resetting.</p>
            </div>
            <a href="/movies" class="btn btn-sm btn-error shadow-neon-red text-white font-bold rounded-xl px-6">
                Clear Filters
            </a>
        </div>
    </c:if>

    <!-- Grid Layout -->
    <c:if test="${not empty movies}">
        <div class="grid grid-cols-2 sm:grid-cols-3 md:grid-cols-4 lg:grid-cols-5 gap-6">
            <c:forEach items="${movies}" var="m">
                <!-- Movie Card -->
                <div class="group relative bg-gray-950/40 rounded-2xl overflow-hidden border border-gray-900 hover:border-red-500/40 hover:shadow-neon-red transition-all duration-500 flex flex-col justify-between shadow-md">
                    <!-- Poster Div -->
                    <div class="relative overflow-hidden aspect-[2/3]">
                        <img src="${m.posterUrl}" alt="${m.title}" class="w-full h-full object-cover transition-transform duration-500 group-hover:scale-105" />
                        <!-- Rating Badge -->
                        <div class="absolute top-2.5 right-2.5 px-2 py-0.5 bg-black/60 backdrop-blur-md text-[11px] rounded-lg font-bold border border-yellow-500/20 text-yellow-400 flex items-center gap-0.5 shadow-md">
                            <i class="fa-solid fa-star text-[9px]"></i> ${m.rating}
                        </div>
                        <c:if test="${m.featured}">
                            <div class="absolute top-2.5 left-2.5 px-2 py-0.5 bg-red-600/80 backdrop-blur-md text-[9px] rounded-lg font-bold text-white uppercase tracking-wider shadow-md">
                                Hot
                            </div>
                        </c:if>
                    </div>
                    
                    <!-- Content details -->
                    <div class="p-4 space-y-1.5 flex-grow flex flex-col justify-between">
                        <div>
                            <span class="text-[10px] font-bold text-gray-500 uppercase tracking-widest block">${m.genre}</span>
                            <h4 class="text-sm font-outfit font-bold text-white line-clamp-1 group-hover:text-red-400 transition-colors mt-0.5">${m.title}</h4>
                        </div>
                        <div class="flex justify-between items-center pt-2 border-t border-gray-900/60 mt-2">
                            <span class="text-xs text-gray-400 font-medium">${m.releaseYear}</span>
                            <a href="/movies/${m.id}" class="text-[11px] font-bold text-red-500 hover:text-red-400 group-hover:underline flex items-center gap-0.5">
                                Details <i class="fa-solid fa-angle-right text-[10px]"></i>
                            </a>
                        </div>
                    </div>
                </div>
            </c:forEach>
        </div>
    </c:if>
</section>

<jsp:include page="common/footer.jsp"/>
