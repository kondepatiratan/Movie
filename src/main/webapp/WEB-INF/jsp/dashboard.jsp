<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>

<jsp:include page="common/header.jsp"/>

<!-- Trailer Video Modal -->
<input type="checkbox" id="trailer-modal" class="modal-toggle" />
<div class="modal" role="dialog">
    <div class="modal-box max-w-4xl bg-gray-950 border border-gray-800/80 p-0 relative shadow-2xl overflow-hidden rounded-2xl">
        <label for="trailer-modal" onclick="closeTrailer()" class="btn btn-sm btn-circle btn-ghost absolute right-3 top-3 z-50 text-white bg-black/60 hover:bg-red-600 transition-colors">✕</label>
        <div class="aspect-video w-full">
            <iframe id="trailer-iframe" class="w-full h-full" src="" title="Movie Trailer" frameborder="0" allow="accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture; web-share" allowfullscreen></iframe>
        </div>
    </div>
    <label class="modal-backdrop bg-black/80 backdrop-blur-sm" for="trailer-modal" onclick="closeTrailer()">Close</label>
</div>

<script>
    function openTrailer(url) {
        // Force embed parameters (autoplay=1)
        const embedUrl = url + (url.includes('?') ? '&' : '?') + 'autoplay=1';
        document.getElementById('trailer-iframe').src = embedUrl;
        document.getElementById('trailer-modal').checked = true;
    }
    
    function closeTrailer() {
        document.getElementById('trailer-iframe').src = '';
    }
</script>

<!-- HERO SPOTLIGHT BANNER -->
<c:if test="${not empty primaryFeatured}">
    <section class="relative w-full rounded-3xl overflow-hidden min-h-[500px] md:min-h-[600px] flex items-end shadow-2xl border border-gray-800/40 mb-12">
        <!-- Background Banner Wallpaper -->
        <div class="absolute inset-0 bg-cover bg-center transition-all duration-700 transform hover:scale-102" 
             style="background-image: url('${primaryFeatured.bannerUrl}');">
        </div>
        <!-- Left-to-right & Bottom-to-top Gradient Overlays for readability -->
        <div class="absolute inset-0 bg-gradient-to-t from-gray-950 via-gray-950/60 to-transparent"></div>
        <div class="absolute inset-0 bg-gradient-to-r from-gray-950 via-gray-950/40 to-transparent"></div>
        
        <!-- Hero Details Panel -->
        <div class="relative z-10 p-6 md:p-12 max-w-2xl font-sans space-y-4">
            <div class="flex flex-wrap items-center gap-3">
                <span class="badge badge-error gap-1 px-3 py-1 font-bold text-xs uppercase tracking-wider rounded-lg shadow-neon-red">
                    <i class="fa-solid fa-fire-flame-curved"></i> Spotlight
                </span>
                <span class="badge bg-gray-900/80 border border-gray-700/80 text-gray-300 font-semibold px-2.5 py-1 text-xs rounded-lg">
                    ${primaryFeatured.genre}
                </span>
                <span class="badge bg-gray-900/80 border border-gray-700/80 text-gray-300 font-semibold px-2.5 py-1 text-xs rounded-lg">
                    ${primaryFeatured.releaseYear}
                </span>
                <span class="badge bg-gray-900/80 border border-gray-700/80 text-gray-300 font-semibold px-2.5 py-1 text-xs rounded-lg">
                    <i class="fa-regular fa-clock mr-1 text-xs"></i> ${primaryFeatured.duration} mins
                </span>
            </div>
            
            <h1 class="font-outfit font-black text-4xl md:text-6xl tracking-tight text-white leading-tight drop-shadow-lg">
                ${primaryFeatured.title}
            </h1>
            
            <!-- Rating Star Badge -->
            <div class="flex items-center gap-2">
                <div class="flex text-yellow-400 gap-0.5">
                    <c:forEach begin="1" end="5" var="i">
                        <i class="fa-solid fa-star text-sm ${i <= (primaryFeatured.rating / 2) ? '' : 'text-gray-700'}"></i>
                    </c:forEach>
                </div>
                <span class="text-yellow-400 font-bold text-sm bg-yellow-950/40 border border-yellow-600/30 px-2 py-0.5 rounded-lg shadow">
                    ${primaryFeatured.rating} <span class="text-gray-500 font-normal text-xs">/ 10</span>
                </span>
            </div>
            
            <p class="text-gray-300 text-sm md:text-base leading-relaxed line-clamp-3 md:line-clamp-4 max-w-xl drop-shadow-md">
                ${primaryFeatured.description}
            </p>
            
            <div class="flex flex-wrap gap-4 pt-3">
                <button onclick="openTrailer('${primaryFeatured.trailerUrl}')" 
                        class="btn btn-error shadow-neon-red px-6 hover:scale-105 active:scale-95 transition-all text-white font-bold rounded-xl flex items-center gap-2">
                    <i class="fa-solid fa-play text-sm"></i> Watch Trailer
                </button>
                <a href="/movies/${primaryFeatured.id}" 
                   class="btn btn-outline border-gray-700 hover:border-white text-white px-6 hover:bg-white hover:text-black hover:scale-105 active:scale-95 transition-all rounded-xl flex items-center gap-2">
                    <i class="fa-solid fa-circle-info text-sm"></i> Details
                </a>
            </div>
        </div>
    </section>
</c:if>

<!-- QUICK STATISTICS ROW -->
<section class="grid grid-cols-1 md:grid-cols-3 gap-6 mb-12">
    <!-- Stat 1: Total Movies -->
    <div class="glass-panel rounded-2xl p-6 flex items-center gap-5 transition-transform duration-300 hover:-translate-y-1 shadow-lg">
        <div class="w-14 h-14 rounded-2xl bg-red-600/10 border border-red-500/20 text-red-500 flex items-center justify-center text-2xl shadow-neon-red">
            <i class="fa-solid fa-clapperboard"></i>
        </div>
        <div>
            <p class="text-xs font-semibold text-gray-500 uppercase tracking-widest">Total Cataloged</p>
            <h3 class="text-3xl font-outfit font-black text-white mt-1">${totalMovies} <span class="text-sm font-normal text-gray-400">Movies</span></h3>
        </div>
    </div>
    
    <!-- Stat 2: Avg Rating -->
    <div class="glass-panel rounded-2xl p-6 flex items-center gap-5 transition-transform duration-300 hover:-translate-y-1 shadow-lg">
        <div class="w-14 h-14 rounded-2xl bg-yellow-600/10 border border-yellow-500/20 text-yellow-500 flex items-center justify-center text-2xl">
            <i class="fa-solid fa-star"></i>
        </div>
        <div>
            <p class="text-xs font-semibold text-gray-500 uppercase tracking-widest">Average Quality</p>
            <h3 class="text-3xl font-outfit font-black text-white mt-1">${avgRating} <span class="text-sm font-normal text-gray-400">IMDb</span></h3>
        </div>
    </div>
    
    <!-- Stat 3: Genres Count -->
    <div class="glass-panel rounded-2xl p-6 flex items-center gap-5 transition-transform duration-300 hover:-translate-y-1 shadow-lg">
        <div class="w-14 h-14 rounded-2xl bg-indigo-600/10 border border-indigo-500/20 text-indigo-400 flex items-center justify-center text-2xl">
            <i class="fa-solid fa-tags"></i>
        </div>
        <div>
            <p class="text-xs font-semibold text-gray-500 uppercase tracking-widest">Active Genres</p>
            <h3 class="text-3xl font-outfit font-black text-white mt-1">${genres.size()} <span class="text-sm font-normal text-gray-400">Categories</span></h3>
        </div>
    </div>
</section>

<!-- HORIZONTAL FEATURED ROTATOR -->
<c:if test="${not empty featuredMovies && featuredMovies.size() > 1}">
    <section class="mb-12">
        <div class="flex justify-between items-center mb-6">
            <h2 class="font-outfit font-extrabold text-2xl tracking-tight text-white flex items-center gap-2.5">
                <span class="w-1 h-6 bg-red-600 rounded-full"></span> Featured Spotlights
            </h2>
        </div>
        
        <div class="carousel carousel-center w-full p-4 space-x-5 bg-gray-950/20 border border-gray-900/50 rounded-2xl overflow-x-auto shadow-inner">
            <c:forEach items="${featuredMovies}" var="fMovie">
                <div class="carousel-item w-80 relative group rounded-xl overflow-hidden shadow-lg border border-gray-950 hover:border-red-500/40 transition-all duration-300">
                    <img src="${fMovie.posterUrl}" alt="${fMovie.title}" class="w-full h-96 object-cover group-hover:scale-102 transition-transform duration-500" />
                    <div class="absolute inset-0 bg-gradient-to-t from-gray-950 via-gray-950/35 to-transparent flex flex-col justify-end p-5">
                        <span class="badge bg-red-600 border-none text-white text-[10px] uppercase font-bold tracking-wider mb-2 self-start rounded-md">Featured</span>
                        <h3 class="text-lg font-outfit font-bold text-white leading-tight mb-1">${fMovie.title}</h3>
                        <p class="text-xs text-gray-400 mb-3 flex items-center gap-2">
                            <span>${fMovie.genre}</span>
                            <span class="text-gray-600">•</span>
                            <span>${fMovie.releaseYear}</span>
                            <span class="text-gray-600">•</span>
                            <span class="text-yellow-400 font-bold"><i class="fa-solid fa-star text-[10px]"></i> ${fMovie.rating}</span>
                        </p>
                        <a href="/movies/${fMovie.id}" class="btn btn-xs btn-error text-white font-bold opacity-0 group-hover:opacity-100 transition-opacity duration-300 self-stretch rounded-md">View details</a>
                    </div>
                </div>
            </c:forEach>
        </div>
    </section>
</c:if>

<!-- GRID / ROW OF TOP RATED MOVIES -->
<section class="mb-12">
    <div class="flex justify-between items-center mb-6">
        <h2 class="font-outfit font-extrabold text-2xl tracking-tight text-white flex items-center gap-2.5">
            <span class="w-1 h-6 bg-red-600 rounded-full"></span> Top Rated Movies
        </h2>
        <a href="/movies" class="text-sm font-medium text-red-500 hover:text-red-400 flex items-center gap-1 group transition-colors">
            See All <i class="fa-solid fa-arrow-right text-xs group-hover:translate-x-1 transition-transform"></i>
        </a>
    </div>
    
    <div class="grid grid-cols-2 sm:grid-cols-3 md:grid-cols-4 lg:grid-cols-6 gap-6">
        <c:forEach items="${topRatedMovies}" var="m">
            <!-- Movie Card -->
            <div class="group relative bg-gray-950/40 rounded-2xl overflow-hidden border border-gray-900 hover:border-red-500/40 hover:shadow-neon-red transition-all duration-500 flex flex-col justify-between shadow-md">
                <!-- Poster Div -->
                <div class="relative overflow-hidden aspect-[2/3]">
                    <img src="${m.posterUrl}" alt="${m.title}" class="w-full h-full object-cover transition-transform duration-500 group-hover:scale-105" />
                    <!-- Rating Over -->
                    <div class="absolute top-2.5 right-2.5 px-2 py-0.5 bg-black/60 backdrop-blur-md text-[11px] rounded-lg font-bold border border-yellow-500/20 text-yellow-400 flex items-center gap-0.5 shadow-md">
                        <i class="fa-solid fa-star text-[9px]"></i> ${m.rating}
                    </div>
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
</section>

<jsp:include page="common/footer.jsp"/>
