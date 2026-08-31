<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<jsp:include page="/header.jsp"/>

<div class="mx-auto" style="max-width: 800px;">
    <!-- Breadcrumbs (Bootstrap 5) -->
    <nav aria-label="breadcrumb" class="mb-4">
        <ol class="breadcrumb">
            <li class="breadcrumb-item"><a href="${pageContext.request.contextPath}/" class="text-secondary text-decoration-none"><i class="fa-solid fa-house-chimney me-1.5 small"></i> Home</a></li>
            <li class="breadcrumb-item"><a href="${pageContext.request.contextPath}/movies/admin" class="text-secondary text-decoration-none">Admin Panel</a></li>
            <li class="breadcrumb-item active text-white fw-bold" aria-current="page">${formTitle}</li>
        </ol>
    </nav>

    <!-- Form Panel Card -->
    <div class="glass-panel p-4 p-md-5 rounded-4 shadow mb-5">
        
        <!-- Header -->
        <div class="d-flex align-items-center gap-3 mb-4 pb-3 border-bottom border-secondary border-opacity-20">
            <div class="logo-box bg-danger bg-gradient p-2.5 rounded-3 text-white" style="padding: 8px; border-radius: 10px;">
                <i class="fa-solid fa-file-video fs-5"></i>
            </div>
            <div>
                <h2 class="font-outfit fw-black fs-4 text-white mb-0">${formTitle}</h2>
                <p class="small text-secondary mb-0">Please populate the cinematic details of the film below.</p>
            </div>
        </div>
        
        <!-- Form -->
        <form action="${pageContext.request.contextPath}${actionUrl}" method="POST">
            <input type="hidden" name="id" value="${movie.id}" />

            <!-- Title & Director Row -->
            <div class="row g-3 mb-3">
                <div class="col-md-6">
                    <label class="form-label text-secondary small fw-bold text-uppercase tracking-wider">Movie Title</label>
                    <input type="text" name="title" value="${movie.title}" required placeholder="e.g., Inception" class="form-control" />
                </div>
                
                <div class="col-md-6">
                    <label class="form-label text-secondary small fw-bold text-uppercase tracking-wider">Director</label>
                    <input type="text" name="director" value="${movie.director}" required placeholder="e.g., Christopher Nolan" class="form-control" />
                </div>
            </div>

            <!-- Genre, Year, Duration, Rating Row -->
            <div class="row g-3 mb-3">
                <div class="col-6 col-md-3">
                    <label class="form-label text-secondary small fw-bold text-uppercase tracking-wider">Genre</label>
                    <input type="text" name="genre" value="${movie.genre}" required placeholder="e.g., Sci-Fi" class="form-control" />
                </div>
                
                <div class="col-6 col-md-3">
                    <label class="form-label text-secondary small fw-bold text-uppercase tracking-wider">Release Year</label>
                    <input type="number" name="releaseYear" value="${movie.releaseYear}" required min="1880" max="2100" placeholder="e.g., 2014" class="form-control" />
                </div>

                <div class="col-6 col-md-3">
                    <label class="form-label text-secondary small fw-bold text-uppercase tracking-wider">Duration (Min)</label>
                    <input type="number" name="duration" value="${movie.duration}" required min="1" max="1000" placeholder="e.g., 148" class="form-control" />
                </div>

                <div class="col-6 col-md-3">
                    <label class="form-label text-secondary small fw-bold text-uppercase tracking-wider">IMDb Rating</label>
                    <input type="number" name="rating" value="${movie.rating}" required min="0.0" max="10.0" step="0.1" placeholder="e.g., 8.8" class="form-control" />
                </div>
            </div>

            <!-- Poster & Banner Row -->
            <div class="row g-3 mb-3">
                <div class="col-md-6">
                    <label class="form-label text-secondary small fw-bold text-uppercase tracking-wider">Poster URL (Vertical, 2:3)</label>
                    <input type="url" name="posterUrl" value="${movie.posterUrl}" placeholder="https://image.tmdb.org/t/p/w500/..." class="form-control" />
                </div>
                
                <div class="col-md-6">
                    <label class="form-label text-secondary small fw-bold text-uppercase tracking-wider">Banner URL (Horizontal, 16:9)</label>
                    <input type="url" name="bannerUrl" value="${movie.bannerUrl}" placeholder="https://image.tmdb.org/t/p/original/..." class="form-control" />
                </div>
            </div>

            <!-- Trailer URL -->
            <div class="mb-3">
                <label class="form-label text-secondary small fw-bold text-uppercase tracking-wider">YouTube Trailer URL</label>
                <input type="url" name="trailerUrl" value="${movie.trailerUrl}" placeholder="e.g., https://www.youtube.com/watch?v=YoHD9XEInc0" class="form-control" />
                <span class="text-secondary opacity-50" style="font-size: 10px; padding-left: 2px;">Copy any standard YouTube video watch link, and we'll automatically convert it to an embeddable format.</span>
            </div>

            <!-- Synopsis -->
            <div class="mb-4">
                <label class="form-label text-secondary small fw-bold text-uppercase tracking-wider">Movie Synopsis</label>
                <textarea name="description" placeholder="Write a short summary or description of the movie..." maxlength="1000" required class="form-control" rows="4">${movie.description}</textarea>
            </div>

            <!-- Featured Spotlight Switch Toggle -->
            <div class="card bg-dark bg-opacity-25 border border-secondary border-opacity-15 p-3.5 rounded-3 d-flex flex-row justify-content-between align-items-center mb-4">
                <div>
                    <h5 class="fw-bold text-white small mb-1">Featured Spotlight</h5>
                    <p class="text-secondary small mb-0" style="font-size: 11px;">Enable this to feature this movie in the main homepage banner carousel.</p>
                </div>
                <div class="form-check form-switch mb-0">
                    <input class="form-check-input" type="checkbox" role="switch" name="featured" value="true" ${movie.featured ? 'checked' : ''} style="cursor: pointer; width: 2.8em; height: 1.4em;">
                </div>
            </div>

            <!-- Form Action Buttons -->
            <div class="d-flex gap-3 pt-3 border-top border-secondary border-opacity-20">
                <button type="submit" class="btn btn-danger bg-gradient flex-grow-1 py-2.5 fw-bold shadow-neon-red border-0 d-flex align-items-center justify-content-center gap-1.5">
                    <i class="fa-solid fa-cloud-arrow-up"></i> Save Movie
                </button>
                <a href="${pageContext.request.contextPath}/movies/admin" class="btn btn-outline-secondary px-4 py-2.5 fw-bold text-decoration-none">
                    Cancel
                </a>
            </div>
        </form>
        
    </div>
</div>

<jsp:include page="/footer.jsp"/>
