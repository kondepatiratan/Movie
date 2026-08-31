<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>

<jsp:include page="/header.jsp"/>

<!-- Trailer Video Modal (Bootstrap 5) -->
<div class="modal fade" id="trailerModal" tabindex="-1" aria-labelledby="trailerModalLabel" aria-hidden="true">
    <div class="modal-dialog modal-dialog-centered modal-lg">
        <div class="modal-content bg-black border border-secondary border-opacity-25 rounded-4 overflow-hidden shadow">
            <div class="modal-body p-0 position-relative">
                <button type="button" class="btn-close btn-close-white position-absolute end-0 top-0 m-3 z-3 shadow" data-bs-dismiss="modal" aria-label="Close" onclick="closeTrailer()"></button>
                <div class="ratio ratio-16x9">
                    <iframe id="trailer-iframe" src="" title="Movie Trailer" frameborder="0" allow="accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture; web-share" allowfullscreen></iframe>
                </div>
            </div>
        </div>
    </div>
</div>

<script>
    let trailerModal;
    
    function openTrailer(url) {
        if (!url) return;
        const embedUrl = url + (url.includes('?') ? '&' : '?') + 'autoplay=1';
        document.getElementById('trailer-iframe').src = embedUrl;
        
        if (!trailerModal) {
            trailerModal = new bootstrap.Modal(document.getElementById('trailerModal'));
        }
        trailerModal.show();
    }
    
    function closeTrailer() {
        document.getElementById('trailer-iframe').src = '';
    }

    // Attach hide event listener to clear iframe src when clicking backdrop
    window.addEventListener('DOMContentLoaded', () => {
        const modalEl = document.getElementById('trailerModal');
        if (modalEl) {
            modalEl.addEventListener('hide.bs.modal', closeTrailer);
        }
    });
</script>

<!-- HERO SPOTLIGHT CAROUSEL BANNER (Bootstrap 5) -->
<c:if test="${not empty featuredMovies}">
    <div id="heroCarousel" class="carousel slide carousel-fade mb-5 rounded-4 overflow-hidden shadow border border-secondary border-opacity-10" data-bs-ride="carousel" style="min-height: 450px;">
        <!-- Indicators -->
        <div class="carousel-indicators">
            <c:forEach items="${featuredMovies}" var="movie" varStatus="status">
                <button type="button" data-bs-target="#heroCarousel" data-bs-slide-to="${status.index}" class="${status.first ? 'active' : ''}" aria-current="${status.first ? 'true' : 'false'}" aria-label="Slide ${status.index + 1}"></button>
            </c:forEach>
        </div>
        
        <!-- Slides -->
        <div class="carousel-inner">
            <c:forEach items="${featuredMovies}" var="movie" varStatus="status">
                <div class="carousel-item ${status.first ? 'active' : ''}" style="height: 500px;">
                    <!-- Slide background banner -->
                    <div class="position-absolute w-100 h-100 bg-cover bg-center" 
                         style="background-image: linear-gradient(to top, #0b0f19, rgba(11, 15, 25, 0.4)), url('${movie.bannerUrl}'); background-size: cover; background-position: center;">
                    </div>
                    <!-- Left gradient fading overlay -->
                    <div class="position-absolute start-0 top-0 w-100 h-100" style="background: linear-gradient(to right, #0b0f19 10%, rgba(11, 15, 25, 0.3) 60%, transparent 100%); z-index: 1;"></div>
                    
                    <!-- Content Card Overlay -->
                    <div class="container h-100 d-flex align-items-end pb-5 position-relative" style="z-index: 2;">
                        <div class="pb-3" style="max-width: 650px;">
                            <!-- Badges -->
                            <div class="d-flex flex-wrap gap-2 mb-3">
                                <span class="badge bg-danger bg-gradient px-3 py-2 text-uppercase tracking-wider shadow-neon-red">
                                    <i class="fa-solid fa-fire-flame-curved me-1"></i> Spotlight
                                </span>
                                <span class="badge bg-dark bg-opacity-70 border border-secondary border-opacity-20 px-2.5 py-2">${movie.genre}</span>
                                <span class="badge bg-dark bg-opacity-70 border border-secondary border-opacity-20 px-2.5 py-2">${movie.releaseYear}</span>
                                <span class="badge bg-dark bg-opacity-70 border border-secondary border-opacity-20 px-2.5 py-2">
                                    <i class="fa-regular fa-clock me-1"></i> ${movie.duration} mins
                                </span>
                            </div>
                            
                            <!-- Title -->
                            <h1 class="font-outfit fw-black display-5 text-white mb-3 text-shadow-lg">${movie.title}</h1>
                            
                            <!-- Star Rating -->
                            <div class="d-flex align-items-center gap-2 mb-3">
                                <div class="text-warning">
                                    <c:forEach begin="1" end="5" var="i">
                                        <i class="fa-solid fa-star ${i <= (movie.rating / 2) ? '' : 'text-secondary'}"></i>
                                    </c:forEach>
                                </div>
                                <span class="badge bg-dark border border-warning text-warning px-2.5 py-1.5 fw-bold">
                                    ${movie.rating} <span class="text-secondary small fw-normal">/ 10</span>
                                </span>
                            </div>
                            
                            <!-- Description -->
                            <p class="text-light text-opacity-75 mb-4 text-shadow-md text-truncate-3" style="font-size: 14px; line-height: 1.6; display: -webkit-box; -webkit-line-clamp: 3; -webkit-box-orient: vertical; overflow: hidden;">
                                ${movie.description}
                            </p>
                            
                            <!-- Actions -->
                            <div class="d-flex flex-wrap gap-3">
                                <button onclick="openTrailer('${movie.trailerUrl}')" 
                                        class="btn btn-danger bg-gradient px-4 py-2.5 fw-bold shadow-neon-red border-0 d-flex align-items-center gap-2">
                                    <i class="fa-solid fa-play"></i> Watch Trailer
                                </button>
                                <a href="${pageContext.request.contextPath}/movies/${movie.id}" 
                                   class="btn btn-outline-light px-4 py-2.5 fw-bold d-flex align-items-center gap-2">
                                    <i class="fa-solid fa-circle-info"></i> Details
                                </a>
                              </div>
                        </div>
                    </div>
                </div>
            </c:forEach>
        </div>
        
        <!-- Next & Prev Controls -->
        <button class="carousel-control-prev" type="button" data-bs-target="#heroCarousel" data-bs-slide="prev">
            <span class="carousel-control-prev-icon" aria-hidden="true"></span>
            <span class="visually-hidden">Previous</span>
        </button>
        <button class="carousel-control-next" type="button" data-bs-target="#heroCarousel" data-bs-slide="next">
            <span class="carousel-control-next-icon" aria-hidden="true"></span>
            <span class="visually-hidden">Next</span>
        </button>
    </div>
</c:if>

<!-- QUICK STATISTICS ROW -->
<section class="row g-4 mb-5">
    <div class="col-md-4">
        <div class="card h-100 bg-dark bg-opacity-50 border border-secondary border-opacity-15 p-4 rounded-4 shadow">
            <div class="d-flex align-items-center gap-3.5">
                <div class="logo-box bg-danger bg-opacity-10 border border-danger border-opacity-25 text-danger d-flex align-items-center justify-center rounded-3 fs-3" style="width: 54px; height: 54px;">
                    <i class="fa-solid fa-clapperboard"></i>
                </div>
                <div>
                    <span class="text-secondary text-uppercase tracking-wider small fw-semibold" style="font-size: 11px;">Total Cataloged</span>
                    <h3 class="font-outfit fw-black mb-0 text-white mt-1">${totalMovies} <span class="fs-6 fw-normal text-secondary">Movies</span></h3>
                </div>
            </div>
        </div>
    </div>
    
    <div class="col-md-4">
        <div class="card h-100 bg-dark bg-opacity-50 border border-secondary border-opacity-15 p-4 rounded-4 shadow">
            <div class="d-flex align-items-center gap-3.5">
                <div class="logo-box bg-warning bg-opacity-10 border border-warning border-opacity-25 text-warning d-flex align-items-center justify-center rounded-3 fs-3" style="width: 54px; height: 54px;">
                    <i class="fa-solid fa-star"></i>
                </div>
                <div>
                    <span class="text-secondary text-uppercase tracking-wider small fw-semibold" style="font-size: 11px;">Average Quality</span>
                    <h3 class="font-outfit fw-black mb-0 text-white mt-1">${avgRating} <span class="fs-6 fw-normal text-secondary">IMDb</span></h3>
                </div>
            </div>
        </div>
    </div>
    
    <div class="col-md-4">
        <div class="card h-100 bg-dark bg-opacity-50 border border-secondary border-opacity-15 p-4 rounded-4 shadow">
            <div class="d-flex align-items-center gap-3.5">
                <div class="logo-box bg-primary bg-opacity-10 border border-primary border-opacity-25 text-primary d-flex align-items-center justify-center rounded-3 fs-3" style="width: 54px; height: 54px;">
                    <i class="fa-solid fa-tags"></i>
                </div>
                <div>
                    <span class="text-secondary text-uppercase tracking-wider small fw-semibold" style="font-size: 11px;">Active Genres</span>
                    <h3 class="font-outfit fw-black mb-0 text-white mt-1">${genres.size()} <span class="fs-6 fw-normal text-secondary">Categories</span></h3>
                </div>
            </div>
        </div>
    </div>
</section>

<!-- HORIZONTAL FEATURED ROTATOR (Bootstrap Card Slider) -->
<c:if test="${not empty featuredMovies && featuredMovies.size() > 1}">
    <section class="mb-5">
        <div class="d-flex justify-content-between align-items-center mb-4">
            <h2 class="font-outfit fw-extrabold text-white fs-3 d-flex align-items-center gap-2">
                <span class="d-inline-block bg-danger rounded-pill" style="width: 4px; height: 24px;"></span> Featured Spotlights
            </h2>
        </div>
        
        <div class="row g-4 row-cols-1 row-cols-sm-2 row-cols-md-3 row-cols-lg-4">
            <c:forEach items="${featuredMovies}" var="fMovie">
                <div class="col">
                    <div class="card h-100 bg-dark border-0 rounded-3 overflow-hidden shadow position-relative group-hover-parent">
                        <!-- Poster Image -->
                        <div style="height: 380px; overflow: hidden; position: relative;">
                            <img src="${fMovie.posterUrl}" alt="${fMovie.title}" class="w-100 h-100" style="object-fit: cover; transition: transform 0.4s ease;" />
                            
                            <!-- Featured overlay content -->
                            <div class="position-absolute inset-0 p-3 d-flex flex-column justify-content-end text-white" style="background: linear-gradient(to top, rgba(11, 15, 25, 0.95) 10%, rgba(11, 15, 25, 0.4) 50%, transparent 100%);">
                                <span class="badge bg-danger rounded mb-2 align-self-start text-uppercase fw-bold" style="font-size: 9px;">Featured</span>
                                <h4 class="font-outfit fw-bold text-truncate mb-1">${fMovie.title}</h4>
                                <p class="small text-secondary mb-3 d-flex align-items-center gap-2">
                                    <span>${fMovie.genre}</span>
                                    <span>•</span>
                                    <span>${fMovie.releaseYear}</span>
                                    <span>•</span>
                                    <span class="text-warning"><i class="fa-solid fa-star fs-10"></i> ${fMovie.rating}</span>
                                </p>
                                <a href="${pageContext.request.contextPath}/movies/${fMovie.id}" class="btn btn-danger btn-sm w-100 fw-bold">View details</a>
                            </div>
                        </div>
                    </div>
                </div>
            </c:forEach>
        </div>
    </section>
</c:if>

<!-- GRID OF TOP RATED MOVIES -->
<section class="mb-5">
    <div class="d-flex justify-content-between align-items-center mb-4">
        <h2 class="font-outfit fw-extrabold text-white fs-3 d-flex align-items-center gap-2">
            <span class="d-inline-block bg-danger rounded-pill" style="width: 4px; height: 24px;"></span> Top Rated Movies
        </h2>
        <a href="${pageContext.request.contextPath}/movies" class="text-danger fw-bold small text-decoration-none d-flex align-items-center gap-1">
            See All <i class="fa-solid fa-arrow-right"></i>
        </a>
    </div>
    
    <div class="row g-4 row-cols-2 row-cols-sm-3 row-cols-md-4 row-cols-lg-6">
        <c:forEach items="${topRatedMovies}" var="m">
            <div class="col">
                <div class="card h-100 bg-dark border-0 rounded-4 overflow-hidden shadow position-relative">
                    <!-- Rating badge overlay -->
                    <span class="position-absolute end-0 top-0 m-2 badge bg-dark bg-opacity-75 text-warning border border-secondary border-opacity-20 d-flex align-items-center gap-1 z-3">
                        <i class="fa-solid fa-star" style="font-size: 10px;"></i> ${m.rating}
                    </span>
                    
                    <!-- Poster Frame -->
                    <div style="height: 240px; overflow: hidden;">
                        <img src="${m.posterUrl}" alt="${m.title}" class="w-100 h-100" style="object-fit: cover; transition: transform 0.4s ease;" />
                    </div>
                    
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
</section>

<jsp:include page="/footer.jsp"/>
