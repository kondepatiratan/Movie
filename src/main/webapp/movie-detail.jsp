<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<jsp:include page="/header.jsp"/>

<!-- Breadcrumbs (Bootstrap 5) -->
<nav aria-label="breadcrumb" class="mb-4">
    <ol class="breadcrumb">
        <li class="breadcrumb-item"><a href="${pageContext.request.contextPath}/" class="text-secondary text-decoration-none"><i class="fa-solid fa-house-chimney me-1.5 small"></i> Home</a></li>
        <li class="breadcrumb-item"><a href="${pageContext.request.contextPath}/movies" class="text-secondary text-decoration-none">Catalog</a></li>
        <li class="breadcrumb-item active text-white fw-bold" aria-current="page">${movie.title}</li>
    </ol>
</nav>

<!-- MOVIE PROFILE DETAIL BLOCK -->
<section class="row g-4 g-lg-5 mb-5">
    
    <!-- Left Column: Poster & Quick Info -->
    <div class="col-lg-4 d-flex flex-column align-items-center align-items-lg-stretch gap-4">
        <!-- Poster Card -->
        <div class="card bg-dark border-0 rounded-4 overflow-hidden shadow position-relative w-100" style="max-width: 320px; lg:max-width: 100%;">
            <!-- Rating Badge -->
            <span class="position-absolute end-0 top-0 m-3 badge bg-dark bg-opacity-75 text-warning border border-secondary border-opacity-20 d-flex align-items-center gap-1.5 z-3 py-2 px-3 fw-bold" style="font-size: 13px;">
                <i class="fa-solid fa-star"></i> ${movie.rating} <span class="text-secondary small fw-normal">/ 10</span>
            </span>
            <c:if test="${movie.featured}">
                <span class="position-absolute start-0 top-0 m-3 badge bg-danger text-white text-uppercase tracking-wider fw-bold border-0 shadow z-3 py-2 px-3" style="font-size: 10px;">
                    Featured
                </span>
            </c:if>

            <div style="height: 450px; overflow: hidden;">
                <img src="${movie.posterUrl}" alt="${movie.title}" class="w-100 h-100" style="object-fit: cover;" />
            </div>
        </div>
        
        <!-- Action Control Center (Visible only to Admin) -->
        <c:if test="${role == 'ADMIN'}">
            <div class="w-100 d-flex flex-column gap-2" style="max-width: 320px; lg:max-width: 100%;">
                <a href="${pageContext.request.contextPath}/movies/edit/${movie.id}" class="btn btn-outline-primary py-2.5 rounded-3 fw-bold d-flex align-items-center justify-content-center gap-2">
                    <i class="fa-solid fa-pen-to-square"></i> Edit Movie Details
                </a>
                <a href="${pageContext.request.contextPath}/movies/delete/${movie.id}" onclick="return confirm('Are you sure you want to delete this movie? This action is permanent.');" 
                   class="btn btn-outline-danger py-2.5 rounded-3 fw-bold d-flex align-items-center justify-content-center gap-2">
                    <i class="fa-solid fa-trash-can"></i> Delete Movie
                </a>
            </div>
        </c:if>
    </div>
    
    <!-- Right Column: Specs & Synopsis & Video Trailer -->
    <div class="col-lg-8">
        <div class="d-flex flex-column gap-4">
            
            <!-- Metadata & Title Header -->
            <div>
                <div class="d-flex flex-wrap align-items-center gap-2 mb-2.5">
                    <span class="badge bg-danger bg-opacity-10 border border-danger border-opacity-25 text-danger font-bold px-2.5 py-1.5 text-uppercase tracking-wider" style="font-size: 10px;">
                        ${movie.genre}
                    </span>
                    <span class="badge bg-dark border border-secondary border-opacity-20 text-secondary px-2.5 py-1.5">
                        <i class="fa-solid fa-calendar me-1.5 small"></i> ${movie.releaseYear}
                    </span>
                    <span class="badge bg-dark border border-secondary border-opacity-20 text-secondary px-2.5 py-1.5">
                        <i class="fa-regular fa-clock me-1.5 small"></i> ${movie.duration} mins
                    </span>
                </div>
                
                <h1 class="font-outfit fw-black display-4 text-white mb-2 leading-none">${movie.title}</h1>
                
                <p class="text-secondary fs-6 mb-0">
                    Directed by <span class="text-white fw-semibold">${movie.director}</span>
                </p>
            </div>

            <hr class="border-secondary border-opacity-20 my-1" />
            
            <!-- Synopsis -->
            <div>
                <h4 class="font-outfit fw-bold text-white text-uppercase tracking-wider mb-2.5" style="font-size: 14px;">Synopsis</h4>
                <p class="text-secondary leading-relaxed mb-0" style="font-size: 15px; text-align: justify;">
                    ${movie.description}
                </p>
            </div>
            
            <hr class="border-secondary border-opacity-20 my-1" />
            
            <!-- Video Trailer -->
            <div>
                <h4 class="font-outfit fw-bold text-white text-uppercase tracking-wider mb-3 d-flex align-items-center gap-2" style="font-size: 14px;">
                    <i class="fa-solid fa-circle-play text-danger"></i> Video Trailer
                </h4>
                
                <c:choose>
                    <c:when test="${not empty movie.trailerUrl}">
                        <div class="card bg-black border border-secondary border-opacity-25 rounded-4 overflow-hidden shadow">
                            <div class="ratio ratio-16x9">
                                <iframe src="${movie.trailerUrl}" title="${movie.title} Trailer" frameborder="0" allow="accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture; web-share" allowfullscreen></iframe>
                            </div>
                        </div>
                    </c:when>
                    <c:otherwise>
                        <div class="card bg-dark bg-opacity-25 border border-secondary border-opacity-15 text-center p-5 rounded-4 shadow">
                            <i class="fa-solid fa-video-slash fs-2 text-secondary mb-2"></i>
                            <p class="small text-secondary mb-0">No official trailer available for this movie.</p>
                        </div>
                    </c:otherwise>
                </c:choose>
            </div>
            
        </div>
    </div>
</section>

<!-- REVIEWS & RATINGS SECTION (Bootstrap 5) -->
<hr class="border-secondary border-opacity-20 my-5" />

<section class="mb-5">
    <h3 class="font-outfit fw-black text-white fs-3 mb-4 d-flex align-items-center gap-2">
        <span class="d-inline-block bg-danger rounded-pill" style="width: 4px; height: 24px;"></span> Audience Reviews & Ratings
    </h3>
    
    <div class="row g-4 g-lg-5">
        <!-- Left Sub-Column: Rating Breakdown Graph -->
        <div class="col-md-4">
            <div class="card bg-dark bg-opacity-50 border border-secondary border-opacity-15 p-4 rounded-4 shadow h-100 text-center d-flex flex-column align-items-center justify-content-center">
                <span class="text-secondary text-uppercase tracking-wider small fw-bold mb-2" style="font-size: 11px;">Average Audience Score</span>
                <div class="rounded-circle bg-danger bg-opacity-10 border border-danger border-opacity-20 d-flex align-items-center justify-content-center font-outfit fw-black fs-1 text-white mb-3" style="width: 96px; height: 96px; box-shadow: 0 0 15px rgba(220, 53, 69, 0.15);">
                    ${avgUserRatingFormatted}
                </div>
                <div class="text-warning fs-5 mb-2">
                    <c:forEach begin="1" end="5" var="i">
                        <i class="fa-solid fa-star ${i <= avgUserRatingStars ? '' : 'text-secondary'}"></i>
                    </c:forEach>
                </div>
                <span class="small text-secondary mb-4">Based on ${totalReviews} ratings</span>
                
                <!-- Progress Bars Distribution -->
                <div class="w-100 space-y-2 px-2">
                    <c:forEach begin="1" end="5" var="val">
                        <c:set var="starIndex" value="${6 - val}" />
                        <div class="d-flex align-items-center gap-2 mb-2">
                            <span class="small text-secondary fw-semibold" style="width: 45px; text-align: left;">${starIndex} Star</span>
                            <div class="progress flex-grow-1 bg-secondary bg-opacity-10 rounded-pill" style="height: 8px;">
                                <div class="progress-bar bg-warning rounded-pill" role="progressbar" style="width: ${starPercentages[starIndex]}%" aria-valuenow="${starPercentages[starIndex]}" aria-valuemin="0" aria-valuemax="100"></div>
                            </div>
                            <span class="small text-secondary fw-semibold" style="width: 35px; text-align: right;">${starPercentages[starIndex]}%</span>
                        </div>
                    </c:forEach>
                </div>
            </div>
        </div>

        <!-- Right Sub-Column: Add Review Form & Reviews List -->
        <div class="col-md-8">
            <!-- Review submission form -->
            <div class="card bg-dark bg-opacity-50 border border-secondary border-opacity-15 p-4 rounded-4 shadow mb-4">
                <h5 class="font-outfit fw-bold text-white mb-3">Write a Review</h5>
                <form action="${pageContext.request.contextPath}/movies/${movie.id}/review" method="POST">
                    
                    <!-- Star input selectors -->
                    <div class="d-flex align-items-center gap-3 mb-3">
                        <span class="text-secondary small fw-bold text-uppercase tracking-wider mb-0" style="font-size: 11px;">Your Rating:</span>
                        <div class="star-rating d-flex gap-1.5 text-secondary fs-3" style="cursor: pointer;">
                            <i class="fa-solid fa-star star-btn" data-value="1"></i>
                            <i class="fa-solid fa-star star-btn" data-value="2"></i>
                            <i class="fa-solid fa-star star-btn" data-value="3"></i>
                            <i class="fa-solid fa-star star-btn" data-value="4"></i>
                            <i class="fa-solid fa-star star-btn" data-value="5"></i>
                        </div>
                        <input type="hidden" name="rating" id="review-rating-input" required value="" />
                    </div>

                    <!-- Text comment area -->
                    <div class="mb-3">
                        <label class="form-label text-secondary small fw-bold text-uppercase tracking-wider" style="font-size: 11px;">Your Review</label>
                        <textarea name="comment" required placeholder="Share your experience or thoughts on this movie..." rows="3" class="form-control"></textarea>
                    </div>

                    <button type="submit" id="submit-review-btn" class="btn btn-danger btn-sm bg-gradient px-4 py-2 fw-bold shadow-neon-red border-0" disabled>
                        Submit Review
                    </button>
                </form>
            </div>

            <!-- List of existing reviews -->
            <div class="d-flex flex-column gap-3 overflow-y-auto pr-1" style="max-height: 400px;">
                <c:forEach items="${reviews}" var="r">
                    <div class="card bg-dark bg-opacity-25 border border-secondary border-opacity-10 p-3.5 rounded-3">
                        <div class="d-flex justify-content-between align-items-center mb-2">
                            <span class="fw-bold text-white small">
                                <i class="fa-regular fa-circle-user text-danger me-1"></i> ${r.username}
                            </span>
                            <div class="text-warning small" style="font-size: 11px;">
                                <c:forEach begin="1" end="5" var="i">
                                    <i class="fa-solid fa-star ${i <= r.rating ? '' : 'text-secondary'}"></i>
                                </c:forEach>
                            </div>
                        </div>
                        <p class="small text-secondary mb-0" style="line-height: 1.6; text-align: justify;">${r.comment}</p>
                    </div>
                </c:forEach>
                
                <c:if test="${empty reviews}">
                    <div class="text-center py-5 text-secondary border border-secondary border-opacity-10 rounded-3">
                        <i class="fa-solid fa-comments fs-3 opacity-40 mb-2"></i>
                        <p class="small mb-0">No reviews yet. Be the first to review this movie!</p>
                    </div>
                </c:if>
            </div>
        </div>
    </div>
</section>

<script>
    window.addEventListener('DOMContentLoaded', () => {
        const stars = document.querySelectorAll('.star-btn');
        const ratingInput = document.getElementById('review-rating-input');
        const submitBtn = document.getElementById('submit-review-btn');
        let selectedRating = 0;

        stars.forEach(star => {
            // Hover highlight
            star.addEventListener('mouseover', () => {
                const val = parseInt(star.getAttribute('data-value'));
                highlightStars(val);
            });
            
            // Mouse leave restore
            star.addEventListener('mouseout', () => {
                highlightStars(selectedRating);
            });
            
            // Click lock rating value
            star.addEventListener('click', () => {
                selectedRating = parseInt(star.getAttribute('data-value'));
                ratingInput.value = selectedRating;
                highlightStars(selectedRating);
                submitBtn.removeAttribute('disabled'); // Allow form submit once star is picked
            });
        });

        function highlightStars(count) {
            stars.forEach(star => {
                const val = parseInt(star.getAttribute('data-value'));
                if (val <= count) {
                    star.classList.remove('text-secondary');
                    star.classList.add('text-warning');
                } else {
                    star.classList.remove('text-warning');
                    star.classList.add('text-secondary');
                }
            });
        }
    });
</script>

<!-- RELATED SECTION (Banner overlay quote) -->
<c:if test="${not empty movie.bannerUrl}">
    <section class="card bg-dark border-0 rounded-4 overflow-hidden shadow mb-5" style="height: 250px; position: relative;">
        <!-- Banner Image Backdrop -->
        <div class="position-absolute w-100 h-100 bg-cover bg-center" 
             style="background-image: linear-gradient(to top, #0b0f19, rgba(11, 15, 25, 0.4)), url('${movie.bannerUrl}'); background-size: cover; background-position: center; filter: saturate(0.6) brightness(0.4);">
        </div>
        <!-- Dark overlay to read text -->
        <div class="position-absolute w-100 h-100 d-flex align-items-center justify-content-center text-center p-4 z-3" style="background: rgba(11, 15, 25, 0.45);">
            <div class="py-2">
                <i class="fa-solid fa-quote-left fs-3 text-danger opacity-50 mb-2"></i>
                <p class="font-outfit fw-bold text-white fs-3 italic text-shadow-md mb-2">"${movie.title}"</p>
                <span class="small text-secondary text-uppercase tracking-widest d-block" style="font-size: 10px;">In Theatres & Streaming Now</span>
            </div>
        </div>
    </section>
</c:if>

<jsp:include page="/footer.jsp"/>
