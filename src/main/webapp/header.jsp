<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="en" data-bs-theme="dark">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>CineSphere - Movie Management System</title>
    <!-- Google Fonts: Poppins & Outfit -->
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=Outfit:wght@300;400;500;600;700;800&family=Poppins:wght@200;300;400;500;600;700&display=swap" rel="stylesheet">
    
    <!-- Bootstrap 5.3.3 CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <!-- Bootstrap Icons -->
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">
    <!-- Font Awesome Icons -->
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.2/css/all.min.css" />

    <style>
        body {
            background-color: #0b0f19;
            background-image: 
                radial-gradient(at 10% 10%, rgba(33, 37, 41, 0.6) 0px, transparent 50%),
                radial-gradient(at 90% 90%, rgba(220, 38, 38, 0.08) 0px, transparent 50%),
                radial-gradient(at 90% 10%, rgba(13, 110, 253, 0.08) 0px, transparent 50%);
            background-attachment: fixed;
            color: #f8f9fa;
            font-family: 'Poppins', sans-serif;
            min-height: 100vh;
            display: flex;
            flex-direction: column;
        }
        
        .font-outfit {
            font-family: 'Outfit', sans-serif;
        }

        .glass-panel {
            background: rgba(17, 24, 39, 0.75);
            backdrop-filter: blur(16px);
            -webkit-backdrop-filter: blur(16px);
            border: 1px solid rgba(255, 255, 255, 0.08);
        }

        .shadow-neon-red {
            box-shadow: 0 0 15px rgba(239, 68, 68, 0.4);
        }
        
        .shadow-neon-blue {
            box-shadow: 0 0 15px rgba(13, 110, 253, 0.3);
        }

        .logo-box {
            background: linear-gradient(135deg, #dc3545, #0d6efd);
            padding: 8px;
            border-radius: 12px;
            color: white;
            display: inline-flex;
            align-items: center;
            justify-content: center;
        }

        .nav-link.active-tab {
            background: linear-gradient(90deg, #dc3545, #b02a37);
            color: white !important;
            box-shadow: 0 0 12px rgba(220, 53, 69, 0.4);
            border-radius: 8px;
        }

        .nav-link {
            transition: all 0.2s ease;
            border-radius: 8px;
            margin: 0 2px;
        }

        .nav-link:hover:not(.active-tab) {
            background-color: rgba(255, 255, 255, 0.07);
            color: white !important;
        }

        /* Custom Scrollbars */
        ::-webkit-scrollbar {
            width: 8px;
            height: 8px;
        }
        ::-webkit-scrollbar-track {
            background: #0b0f19;
        }
        ::-webkit-scrollbar-thumb {
            background: #212529;
            border-radius: 4px;
        }
        ::-webkit-scrollbar-thumb:hover {
            background: #343a40;
        }
    </style>
</head>
<body>

    <!-- Header Navigation -->
    <nav class="navbar navbar-expand-lg sticky-top glass-panel border-bottom border-secondary border-opacity-25 py-3 shadow">
        <div class="container">
            <!-- Brand Logo -->
            <a class="navbar-brand d-flex align-items-center gap-2 text-white font-outfit fw-black fs-4" href="${pageContext.request.contextPath}/">
                <div class="logo-box shadow-neon-red">
                    <i class="fa-solid fa-clapperboard"></i>
                </div>
                <span class="fw-bold tracking-tight">CINE<span class="text-danger">SPHERE</span></span>
            </a>

            <!-- Mobile Menu Toggle Button -->
            <button class="navbar-toggler border-0 text-light" type="button" data-bs-toggle="collapse" data-bs-target="#navbarContent" aria-controls="navbarContent" aria-expanded="false" aria-label="Toggle navigation">
                <i class="fa-solid fa-bars fs-3"></i>
            </button>

            <!-- Collapsible Navigation Content -->
            <div class="collapse navbar-collapse" id="navbarContent">
                <c:if test="${not empty email}">
                    <!-- Navigation Links -->
                    <ul class="navbar-nav me-auto mb-2 mb-lg-0 px-lg-3 gap-1">
                        <li class="nav-item">
                            <a class="nav-link px-3 ${activePage == 'dashboard' ? 'active-tab text-white' : 'text-secondary'}" href="${pageContext.request.contextPath}/">
                                <i class="fa-solid fa-house-chimney me-1.5"></i> Home
                            </a>
                        </li>
                        <li class="nav-item">
                            <a class="nav-link px-3 ${activePage == 'catalog' ? 'active-tab text-white' : 'text-secondary'}" href="${pageContext.request.contextPath}/movies">
                                <i class="fa-solid fa-compass me-1.5"></i> Browse Movies
                            </a>
                        </li>
                        <c:if test="${role == 'ADMIN'}">
                            <li class="nav-item">
                                <a class="nav-link px-3 ${activePage == 'admin' ? 'active-tab text-white' : 'text-secondary'}" href="${pageContext.request.contextPath}/movies/admin">
                                    <i class="fa-solid fa-sliders me-1.5"></i> Admin Panel
                                </a>
                            </li>
                            <li class="nav-item">
                                <a class="nav-link px-3 ${activePage == 'users' ? 'active-tab text-white' : 'text-secondary'}" href="${pageContext.request.contextPath}/movies/admin/users">
                                    <i class="fa-solid fa-users-gear me-1.5"></i> Manage Users
                                </a>
                            </li>
                        </c:if>
                    </ul>

                    <!-- Search Input Box -->
                    <form action="${pageContext.request.contextPath}/movies" method="GET" class="d-flex me-3 position-relative max-w-sm">
                        <input class="form-style form-control bg-dark bg-opacity-50 text-light border-secondary border-opacity-50 rounded-pill px-4 ps-5" 
                               type="search" name="title" placeholder="Search movies..." aria-label="Search">
                        <i class="fa-solid fa-magnifying-glass text-secondary position-absolute start-0 top-50 translate-middle-y ms-3"></i>
                    </form>

                    <!-- Account / Logout Details -->
                    <div class="d-flex align-items-center gap-3 border-start border-secondary border-opacity-25 ps-lg-3 mt-3 mt-lg-0">
                        <span class="text-secondary small fw-semibold">
                            <i class="fa-regular fa-circle-user text-danger me-1"></i> 
                            ${not empty name ? name : email}
                        </span>
                        <a href="${pageContext.request.contextPath}/logout" class="btn btn-outline-danger btn-sm px-3 rounded-pill fw-bold">Logout</a>
                    </div>
                </c:if>
            </div>
        </div>
    </nav>

    <main class="flex-grow-1 container py-4 py-lg-5">
