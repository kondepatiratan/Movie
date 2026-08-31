<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<jsp:include page="common/header.jsp"/>

<!-- Breadcrumbs -->
<div class="text-sm breadcrumbs text-gray-400 mb-8 font-medium">
    <ul>
        <li><a href="/" class="hover:text-white transition-colors"><i class="fa-solid fa-house-chimney mr-1 text-xs"></i> Home</a></li>
        <li><a href="/movies" class="hover:text-white transition-colors">Catalog</a></li>
        <li class="text-gray-300 font-bold">${movie.title}</li>
    </ul>
</div>

<!-- MOVIE PROFILE DETAIL BLOCK -->
<section class="grid grid-cols-1 lg:grid-cols-12 gap-8 lg:gap-12 mb-12">
    
    <!-- Left Column: Poster & Quick Info -->
    <div class="lg:col-span-4 flex flex-col items-center lg:items-stretch gap-6">
        <!-- Floating Poster -->
        <div class="relative w-72 sm:w-80 lg:w-full aspect-[2/3] rounded-3xl overflow-hidden shadow-2xl border border-gray-800 shadow-neon-blue/20">
            <img src="${movie.posterUrl}" alt="${movie.title}" class="w-full h-full object-cover" />
            <div class="absolute top-4 right-4 px-3 py-1.5 bg-black/60 backdrop-blur-md text-sm rounded-xl font-black border border-yellow-500/20 text-yellow-400 flex items-center gap-1 shadow-md">
                <i class="fa-solid fa-star text-xs"></i> ${movie.rating} <span class="text-[10px] text-gray-500">/ 10</span>
            </div>
            <c:if test="${movie.featured}">
                <div class="absolute top-4 left-4 px-3 py-1 bg-red-600/80 backdrop-blur-md text-[10px] rounded-xl font-bold text-white uppercase tracking-widest shadow-md">
                    Featured
                </div>
            </c:if>
        </div>
        
        <!-- Action Control Center -->
        <div class="w-72 sm:w-80 lg:w-full flex flex-col gap-3">
            <a href="/movies/edit/${movie.id}" class="btn btn-outline border-gray-850 hover:border-indigo-500 hover:bg-indigo-600/10 hover:text-indigo-400 rounded-2xl font-bold flex items-center justify-center gap-2 py-3.5 transition-all text-gray-300">
                <i class="fa-solid fa-pen-to-square text-sm"></i> Edit Movie Details
            </a>
            <a href="/movies/delete/${movie.id}" onclick="return confirm('Are you sure you want to delete this movie? This action is permanent.');" 
               class="btn btn-outline border-gray-850 hover:bg-red-950/20 hover:border-red-500/50 hover:text-red-500 rounded-2xl font-bold flex items-center justify-center gap-2 py-3.5 transition-all text-gray-400">
                <i class="fa-solid fa-trash-can text-sm"></i> Delete Movie
            </a>
        </div>
    </div>
    
    <!-- Right Column: Specs & Synopsis & Video Trailer -->
    <div class="lg:col-span-8 space-y-6">
        
        <!-- Header Info -->
        <div class="space-y-3">
            <div class="flex flex-wrap items-center gap-3">
                <span class="badge bg-red-950/30 border border-red-500/20 text-red-400 font-bold px-3 py-1 text-xs rounded-lg uppercase tracking-wider">
                    ${movie.genre}
                </span>
                <span class="badge bg-gray-900/60 border border-gray-800 text-gray-400 font-semibold px-2.5 py-1 text-xs rounded-lg">
                    <i class="fa-solid fa-calendar mr-1.5 text-[10px]"></i> ${movie.releaseYear}
                </span>
                <span class="badge bg-gray-900/60 border border-gray-800 text-gray-400 font-semibold px-2.5 py-1 text-xs rounded-lg">
                    <i class="fa-regular fa-clock mr-1.5 text-[10px]"></i> ${movie.duration} mins
                </span>
            </div>
            
            <h1 class="font-outfit font-black text-4xl md:text-5xl lg:text-6xl text-white tracking-tight leading-none drop-shadow">
                ${movie.title}
            </h1>
            
            <p class="text-base text-gray-400 font-medium">
                Directed by <span class="text-white font-semibold">${movie.director}</span>
            </p>
        </div>

        <hr class="border-gray-900" />
        
        <!-- Synopsis -->
        <div class="space-y-2.5">
            <h3 class="font-outfit font-bold text-lg text-white uppercase tracking-wider">Synopsis</h3>
            <p class="text-gray-300 leading-relaxed text-sm md:text-base max-w-3xl">
                ${movie.description}
            </p>
        </div>
        
        <hr class="border-gray-900" />
        
        <!-- Embedded Trailer Video -->
        <div class="space-y-3">
            <h3 class="font-outfit font-bold text-lg text-white uppercase tracking-wider flex items-center gap-2">
                <i class="fa-solid fa-circle-play text-red-500 text-base"></i> Video Trailer
            </h3>
            
            <c:choose>
                <c:when test="${not empty movie.trailerUrl}">
                    <div class="aspect-video w-full rounded-3xl overflow-hidden shadow-2xl border border-gray-900/80 bg-gray-950/60 shadow-neon-blue/5">
                        <iframe class="w-full h-full" src="${movie.trailerUrl}" title="${movie.title} Trailer" frameborder="0" allow="accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture; web-share" allowfullscreen></iframe>
                    </div>
                </c:when>
                <c:otherwise>
                    <div class="flex flex-col items-center justify-center p-10 bg-gray-950/40 border border-gray-900 rounded-3xl text-center space-y-2">
                        <i class="fa-solid fa-video-slash text-2xl text-gray-600"></i>
                        <p class="text-sm text-gray-400">No official trailer available for this movie.</p>
                    </div>
                </c:otherwise>
            </c:choose>
        </div>
        
    </div>
</section>

<!-- RELATED SECTION (BANNER WIDESCREEN BACKGROUND) -->
<c:if test="${not empty movie.bannerUrl}">
    <section class="relative w-full h-64 rounded-3xl overflow-hidden border border-gray-900/50 shadow-inner mt-16 group">
        <div class="absolute inset-0 bg-cover bg-center filter saturate-[0.6] brightness-[0.4] group-hover:scale-102 transition-transform duration-700" 
             style="background-image: url('${movie.bannerUrl}');"></div>
        <div class="absolute inset-0 bg-gradient-to-t from-gray-950 to-transparent"></div>
        <div class="absolute inset-0 flex items-center justify-center text-center p-8 z-10">
            <div class="space-y-2">
                <i class="fa-solid fa-quote-left text-3xl text-red-500 opacity-60"></i>
                <p class="font-outfit font-bold text-2xl text-white italic drop-shadow max-w-xl">"${movie.title}"</p>
                <p class="text-xs text-gray-400 uppercase tracking-widest">In Theatres & Streaming Now</p>
            </div>
        </div>
    </section>
</c:if>

<jsp:include page="common/footer.jsp"/>
