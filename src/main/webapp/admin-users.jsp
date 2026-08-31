<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<jsp:include page="/header.jsp"/>

<!-- Header Section (Bootstrap 5) -->
<section class="mb-4 text-center text-sm-start">
    <h1 class="font-outfit fw-black display-5 text-white mb-2">
        USER <span class="text-danger bg-gradient">ACCOUNTS</span>
    </h1>
    <p class="small text-secondary mb-0">
        Monitor and manage registered user accounts from the database.
    </p>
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

<!-- Users List Card (Bootstrap 5 Card & Table) -->
<section class="card bg-dark bg-opacity-50 border border-secondary border-opacity-15 rounded-4 shadow overflow-hidden mb-5">
    <div class="table-responsive">
        <table class="table table-dark table-hover align-middle mb-0">
            <thead>
                <tr class="table-group-divider border-secondary border-opacity-20 text-secondary text-uppercase tracking-wider small" style="font-size: 11px; font-weight: 700;">
                    <th class="py-3 px-4">ID</th>
                    <th class="py-3 px-4">Name</th>
                    <th class="py-3 px-4">Email Address</th>
                    <th class="py-3 px-4">Mobile</th>
                    <th class="py-3 px-4">City</th>
                    <th class="py-3 px-4">State</th>
                    <th class="py-3 px-4">Gender</th>
                    <th class="py-3 px-4">Age</th>
                    <th class="py-3 px-4 text-end">Actions</th>
                </tr>
            </thead>
            <tbody>
                <c:forEach items="${users}" var="u">
                    <tr>
                        <!-- ID -->
                        <td class="py-3 px-4 font-mono text-secondary small">
                            #${u.id}
                        </td>
                        
                        <!-- Name -->
                        <td class="py-3 px-4">
                            <span class="font-outfit fw-bold text-white" style="font-size: 15px;">${u.name}</span>
                        </td>
                        
                        <!-- Email -->
                        <td class="py-3 px-4 text-light small">
                            ${u.email}
                        </td>
                        
                        <!-- Mobile -->
                        <td class="py-3 px-4 text-secondary small">
                            ${u.mobile}
                        </td>
                        
                        <!-- City -->
                        <td class="py-3 px-4">
                            <span class="badge bg-secondary bg-opacity-10 border border-secondary border-opacity-25 text-secondary px-2.5 py-1.5" style="font-size: 11px;">
                                ${u.city}
                            </span>
                        </td>
                        
                        <!-- State -->
                        <td class="py-3 px-4">
                            <span class="badge bg-secondary bg-opacity-10 border border-secondary border-opacity-25 text-secondary px-2.5 py-1.5" style="font-size: 11px;">
                                ${u.state}
                            </span>
                        </td>
                        
                        <!-- Gender -->
                        <td class="py-3 px-4 text-secondary small">
                            ${u.gender}
                        </td>
                        
                        <!-- Age -->
                        <td class="py-3 px-4 text-light small fw-medium">
                            ${u.age}
                        </td>
                        
                        <!-- Actions -->
                        <td class="py-3 px-4 text-end">
                            <a href="${pageContext.request.contextPath}/movies/admin/users/delete/${u.id}" 
                               onclick="return confirm('Are you sure you want to permanently delete user account: ${u.name}? This action cannot be undone.');" 
                               class="btn btn-sm btn-outline-danger px-3 py-1.5 fw-bold d-inline-flex align-items-center gap-1.5" 
                               title="Remove user account">
                                <i class="fa-solid fa-trash-can" style="font-size: 11px;"></i> Remove
                            </a>
                        </td>
                    </tr>
                </c:forEach>
            </tbody>
        </table>
    </div>
    
    <!-- Empty state warning -->
    <c:if test="${empty users}">
        <div class="text-center py-5 px-4 d-flex flex-column align-items-center gap-2">
            <i class="fa-solid fa-users-slash fs-1 text-secondary opacity-50 mb-2"></i>
            <p class="small text-secondary mb-0">No registered users found in the database.</p>
        </div>
    </c:if>
</section>

<jsp:include page="/footer.jsp"/>
