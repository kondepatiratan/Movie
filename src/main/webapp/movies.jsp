<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<jsp:include page="/header.jsp"/>

<!-- Title Header Section -->
<section class="mb-4 text-center text-md-start">
    <h1 class="font-outfit fw-black display-5 text-white mb-2">
        EXPLORE THE <span class="text-danger bg-gradient">CATALOG</span>
    </h1>
    <p class="small text-secondary" style="max-width: 550px;">
        Discover and search through our entire directory of cinematic wonders. Filter by genres, titles, directors, and more.
    </p>
</section>

<!-- SEARCH & FILTER UTILITY BOARD -->
<section class="mb-4">
    <div class="glass-panel p-4 p-md-5 rounded-4 shadow">
        
        <!-- Search Input Form -->
        <form action="${pageContext.request.contextPath}/movies" method="GET" class="row g-3 mb-4 align-items-center">
            <div class="col-md-9 position-relative">
                <input type="text" name="title" value="${selectedTitle}" placeholder="Search movies by title, director, etc..." 
                       class="form-control bg-dark bg-opacity-50 text-light border-secondary border-opacity-30 rounded-3 py-2.5 ps-5" />
                <i class="fa-solid fa-magnifying-glass text-secondary position-absolute start-0 top-50 translate-middle-y ms-4"></i>
            </div>
            
            <input type="hidden" name="genre" value="${selectedGenre}" />
            
            <div class="col-md-3 d-flex gap-2">
                <button type="submit" class="btn btn-danger bg-gradient w-100 py-2.5 fw-bold shadow-neon-red border-0">
                    Search
                </button>
                <c:if test="${not empty selectedTitle || (not empty selectedGenre && selectedGenre != 'All')}">
                    <a href="${pageContext.request.contextPath}/movies" class="btn btn-outline-secondary py-2.5 fw-bold text-decoration-none d-flex align-items-center justify-content-center gap-1.5" style="min-width: 100px;">
                        <i class="fa-solid fa-arrow-rotate-right small"></i> Reset
                    </a>
                </c:if>
            </div>
        </form>
        
        <!-- Genre Filter Pill Tag List -->
        <div>
            <p class="text-secondary small fw-bold text-uppercase tracking-wider mb-2.5" style="font-size: 11px;">Filter by Genre</p>
            <div class="d-flex flex-wrap gap-2">
                <!-- All Genres Button -->
                <a href="${pageContext.request.contextPath}/movies?title=${selectedTitle}" 
                   class="btn btn-sm px-3.5 py-2 rounded-pill fw-semibold ${empty selectedGenre || selectedGenre == 'All' ? 'btn-danger shadow-neon-red' : 'btn-outline-secondary'}">
                    <i class="fa-solid fa-layer-group me-1 small"></i> All Genres
                </a>
                
                <!-- Individual Genre Buttons -->
                <c:forEach items="${genres}" var="genre">
                    <a href="${pageContext.request.contextPath}/movies?genre=${genre}&title=${selectedTitle}" 
                       class="btn btn-sm px-3.5 py-2 rounded-pill fw-semibold ${selectedGenre == genre ? 'btn-danger shadow-neon-red' : 'btn-outline-secondary'}">
                        ${genre}
                    </a>
                </c:forEach>
            </div>
        </div>
        
    </div>
</section>

<!-- RESULTS LIST -->
<section class="mb-5" style="min-height: 350px;">
    
    <!-- Count indicators -->
    <div class="mb-4">
        <h4 class="text-secondary fs-6 mb-0">
            Showing <span class="text-white fw-bold">${movies.size()}</span> movies
            <c:if test="${not empty selectedGenre && selectedGenre != 'All'}">
                in <span class="text-danger fw-semibold">${selectedGenre}</span>
            </c:if>
            <c:if test="${not empty selectedTitle}">
                matching "<span class="text-danger fw-semibold">${selectedTitle}</span>"
            </c:if>
        </h4>
    </div>

    <!-- Empty State Warning Panel -->
    <c:if test="${empty movies}">
        <div class="card bg-dark bg-opacity-25 border border-dashed border-secondary border-opacity-20 text-center p-5 max-w-lg mx-auto rounded-4 shadow mt-4">
            <div class="rounded-circle bg-dark bg-opacity-75 text-secondary border border-secondary border-opacity-20 d-flex align-items-center justify-content-center mx-auto mb-3" style="width: 64px; height: 64px; font-size: 24px;">
                <i class="fa-solid fa-video-slash"></i>
            </div>
            <h4 class="font-outfit fw-bold text-white mb-2">No Movies Found</h4>
            <p class="small text-secondary mb-4">We couldn't find any movies matching your current filters. Try adjusting your query or resetting.</p>
            <a href="${pageContext.request.contextPath}/movies" class="btn btn-danger btn-sm px-4 fw-bold rounded-pill mx-auto">
                Clear Filters
            </a>
        </div>
    </c:if>

    <!-- Catalog Cards Grid (Bootstrap 5) -->
    <c:if test="${not empty movies}">
        <div class="row g-4 row-cols-2 row-cols-sm-3 row-cols-md-4 row-cols-lg-5">
            <c:forEach items="${movies}" var="m">
                <div class="col">
                    <div class="card h-100 bg-dark border-0 rounded-4 overflow-hidden shadow position-relative">
                        <!-- Rating overlay badge -->
                        <span class="position-absolute end-0 top-0 m-2.5 badge bg-dark bg-opacity-75 text-warning border border-secondary border-opacity-20 d-flex align-items-center gap-1 z-3">
                            <i class="fa-solid fa-star" style="font-size: 10px;"></i> ${m.rating}
                        </span>
                        
                        <!-- Hot banner indicator -->
                        <c:if test="${m.featured}">
                            <span class="position-absolute start-0 top-0 m-2.5 badge bg-danger text-white text-uppercase tracking-wider fw-bold border-0 shadow z-3" style="font-size: 9px;">
                                Hot
                            </span>
                        </c:if>

                        <!-- Poster block -->
                        <div style="height: 290px; overflow: hidden; position: relative;">
                            <img src="${m.posterUrl}" alt="${m.title}" class="w-100 h-100" style="object-fit: cover; transition: transform 0.4s ease;" />
                        </div>
                        
                        <!-- Card Body Details -->
                        <div class="card-body d-flex flex-column justify-content-between p-3">
                            <div>
                                <span class="text-secondary text-uppercase tracking-wider d-block" style="font-size: 9px; font-weight: 700;">${m.genre}</span>
                                <h5 class="card-title font-outfit fw-bold text-white text-truncate mb-2 mt-1" style="font-size: 14px;">${m.title}</h5>
                            </div>
                            <div class="d-flex justify-content-between align-items-center pt-2 border-top border-secondary border-opacity-20 mt-2">
                                <span class="small text-secondary fw-medium">${m.releaseYear}</span>
                                <a href="${pageContext.request.contextPath}/movies/${m.id}" class="text-danger fw-bold small text-decoration-none" style="font-size: 12px;">
                                    Details <i class="fa-solid fa-angle-right"></i>
                                </a>
                            </div>
                        </div>
                    </div>
                </div>
            </c:forEach>
        </div>
    </c:if>
    
</section>

<jsp:include page="/footer.jsp"/>
