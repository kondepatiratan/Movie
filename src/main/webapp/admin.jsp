<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<jsp:include page="/header.jsp"/>

<!-- Header Section with Add Button (Bootstrap 5) -->
<section class="d-flex flex-column flex-sm-row justify-content-between align-items-start align-items-sm-center gap-3 mb-4">
    <div>
        <h1 class="font-outfit fw-black display-5 text-white mb-2">
            ADMINISTRATIVE <span class="text-danger bg-gradient">DASHBOARD</span>
        </h1>
        <p class="small text-secondary mb-0">
            Create, retrieve, update, and delete movies in the database.
        </p>
    </div>
    
    <a href="${pageContext.request.contextPath}/movies/add" class="btn btn-danger bg-gradient px-4 py-2.5 fw-bold shadow-neon-red border-0 d-flex align-items-center gap-2 w-100 w-sm-auto justify-content-center">
        <i class="fa-solid fa-plus"></i> Add New Movie
    </a>
</section>

<!-- Alerts Panel -->
<c:if test="${not empty successMessage}">
    <div class="alert alert-success alert-dismissible fade show d-flex align-items-center gap-2.5 py-3 px-4 border-0 bg-success bg-opacity-10 text-success rounded-3 mb-4" role="alert">
        <i class="fa-solid fa-circle-check fs-5"></i>
        <div class="fw-medium">${successMessage}</div>
        <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
    </div>
</c:if>

<c:if test="${not empty errorMessage}">
    <div class="alert alert-danger alert-dismissible fade show d-flex align-items-center gap-2.5 py-3 px-4 border-0 bg-danger bg-opacity-10 text-danger rounded-3 mb-4" role="alert">
        <i class="fa-solid fa-triangle-exclamation fs-5"></i>
        <div class="fw-medium">${errorMessage}</div>
        <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
    </div>
</c:if>

<!-- CRUD Table Board (Bootstrap 5 Card & Table) -->
<section class="card bg-dark bg-opacity-50 border border-secondary border-opacity-15 rounded-4 shadow overflow-hidden mb-5">
    <div class="table-responsive">
        <table class="table table-dark table-hover align-middle mb-0">
            <thead>
                <tr class="table-group-divider border-secondary border-opacity-20 text-secondary text-uppercase tracking-wider small" style="font-size: 11px; font-weight: 700;">
                    <th class="py-3 px-4">Movie Info</th>
                    <th class="py-3 px-4">Genre</th>
                    <th class="py-3 px-4">Year</th>
                    <th class="py-3 px-4">Duration</th>
                    <th class="py-3 px-4 text-center">Rating</th>
                    <th class="py-3 px-4 text-center">Spotlight</th>
                    <th class="py-3 px-4 text-end">Actions</th>
                </tr>
            </thead>
            <tbody>
                <c:forEach items="${movies}" var="m">
                    <tr>
                        <!-- Movie Poster and Details -->
                        <td class="py-3 px-4">
                            <div class="d-flex align-items-center gap-3">
                                <div class="rounded overflow-hidden border border-secondary border-opacity-25" style="width: 48px; height: 64px;">
                                    <img src="${m.posterUrl}" alt="${m.title}" class="w-100 h-100" style="object-fit: cover;" />
                                </div>
                                <div>
                                    <a href="${pageContext.request.contextPath}/movies/${m.id}" class="font-outfit fw-bold text-white text-decoration-none hover-link-danger d-block" style="font-size: 15px;">${m.title}</a>
                                    <span class="small text-secondary">Dir: ${m.director}</span>
                                </div>
                            </div>
                        </td>
                        
                        <!-- Genre -->
                        <td class="py-3 px-4">
                            <span class="badge bg-secondary bg-opacity-10 border border-secondary border-opacity-25 text-secondary px-2.5 py-1.5" style="font-size: 11px;">
                                ${m.genre}
                            </span>
                        </td>
                        
                        <!-- Year -->
                        <td class="py-3 px-4 text-light small fw-medium">
                            ${m.releaseYear}
                        </td>
                        
                        <!-- Duration -->
                        <td class="py-3 px-4 text-secondary small">
                            ${m.duration} mins
                        </td>
                        
                        <!-- Rating -->
                        <td class="py-3 px-4 text-center">
                            <span class="badge bg-warning bg-opacity-10 border border-warning border-opacity-25 text-warning px-2.5 py-1.5 fw-bold">
                                <i class="fa-solid fa-star" style="font-size: 9px;"></i> ${m.rating}
                            </span>
                        </td>
                        
                        <!-- Spotlight (Featured) Status -->
                        <td class="py-3 px-4 text-center">
                            <c:choose>
                                <c:when test="${m.featured}">
                                    <span class="badge bg-danger bg-opacity-15 border border-danger border-opacity-25 text-danger px-2.5 py-1.5 text-uppercase tracking-wider fw-bold" style="font-size: 9px;">
                                        <i class="fa-solid fa-check me-1" style="font-size: 8px;"></i> Active
                                    </span>
                                </c:when>
                                <c:otherwise>
                                    <span class="badge bg-secondary bg-opacity-10 border border-secondary border-opacity-25 text-secondary px-2.5 py-1.5 text-uppercase tracking-wider" style="font-size: 9px; opacity: 0.6;">
                                        Inactive
                                    </span>
                                </c:otherwise>
                            </c:choose>
                        </td>
                        
                        <!-- Actions Column -->
                        <td class="py-3 px-4 text-end">
                            <div class="d-inline-flex gap-2">
                                <a href="${pageContext.request.contextPath}/movies/edit/${m.id}" class="btn btn-sm btn-outline-secondary d-flex align-items-center justify-content-center" style="width: 32px; height: 32px;" title="Edit details">
                                    <i class="fa-solid fa-pen" style="font-size: 11px;"></i>
                                </a>
                                <a href="${pageContext.request.contextPath}/movies/delete/${m.id}" onclick="return confirm('Are you sure you want to delete this movie? This action is permanent.');" 
                                   class="btn btn-sm btn-outline-danger d-flex align-items-center justify-content-center" style="width: 32px; height: 32px;" title="Delete movie">
                                    <i class="fa-solid fa-trash-can" style="font-size: 11px;"></i>
                                </a>
                            </div>
                        </td>
                    </tr>
                </c:forEach>
            </tbody>
        </table>
    </div>
    
    <!-- Empty state warning -->
    <c:if test="${empty movies}">
        <div class="text-center py-5 px-4 d-flex flex-column align-items-center gap-2">
            <i class="fa-solid fa-film fs-1 text-secondary opacity-50 mb-2"></i>
            <p class="small text-secondary mb-3">No movies found in the database. Get started by adding one!</p>
            <a href="${pageContext.request.contextPath}/movies/add" class="btn btn-danger btn-sm px-4 fw-bold rounded-pill shadow-neon-red border-0">
                Add Movie
            </a>
        </div>
    </c:if>
</section>

<jsp:include page="/footer.jsp"/>
