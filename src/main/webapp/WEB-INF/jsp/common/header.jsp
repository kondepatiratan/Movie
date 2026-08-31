<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="en" data-theme="dark">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>CineSphere - Movie Management System</title>
    <!-- Google Fonts: Poppins & Outfit -->
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=Outfit:wght@300;400;500;600;700;800&family=Poppins:wght@200;300;400;500;600;700&display=swap" rel="stylesheet">
    
    <!-- Tailwind CSS & DaisyUI CDN -->
    <link href="https://cdn.jsdelivr.net/npm/daisyui@4.12.10/dist/full.min.css" rel="stylesheet" type="text/css" />
    <script src="https://cdn.tailwindcss.com"></script>
    
    <!-- Font Awesome Icons -->
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.2/css/all.min.css" />

    <script>
        tailwind.config = {
            theme: {
                extend: {
                    fontFamily: {
                        sans: ['Poppins', 'sans-serif'],
                        outfit: ['Outfit', 'sans-serif'],
                    },
                    boxShadow: {
                        'neon-red': '0 0 15px rgba(239, 68, 68, 0.4)',
                        'neon-blue': '0 0 15px rgba(59, 130, 246, 0.4)',
                        'glass': '0 8px 32px 0 rgba(0, 0, 0, 0.37)',
                    }
                }
            }
        }
    </script>
    
    <style>
        body {
            background-color: #0b0f19;
            background-image: 
                radial-gradient(at 10% 10%, rgba(31, 41, 55, 0.5) 0px, transparent 50%),
                radial-gradient(at 90% 90%, rgba(220, 38, 38, 0.08) 0px, transparent 50%),
                radial-gradient(at 90% 10%, rgba(29, 78, 216, 0.08) 0px, transparent 50%);
            background-attachment: fixed;
            color: #f3f4f6;
            min-height: 100vh;
            display: flex;
            flex-direction: column;
        }
        
        .glass-panel {
            background: rgba(17, 24, 39, 0.7);
            backdrop-filter: blur(16px);
            -webkit-backdrop-filter: blur(16px);
            border: 1px solid rgba(255, 255, 255, 0.07);
        }
        
        .glow-hover {
            transition: all 0.3s ease;
        }
        
        .glow-hover:hover {
            box-shadow: 0 0 20px rgba(239, 68, 68, 0.3);
            border-color: rgba(239, 68, 68, 0.5);
            transform: translateY(-2px);
        }

        /* Customize Scrollbars */
        ::-webkit-scrollbar {
            width: 8px;
            height: 8px;
        }
        ::-webkit-scrollbar-track {
            background: #0b0f19;
        }
        ::-webkit-scrollbar-thumb {
            background: #1f2937;
            border-radius: 4px;
        }
        ::-webkit-scrollbar-thumb:hover {
            background: #374151;
        }
    </style>
</head>
<body class="font-sans flex flex-col min-h-screen">

    <!-- Header Navigation -->
    <header class="sticky top-0 z-50 w-full glass-panel border-b border-gray-800/60 shadow-lg">
        <div class="navbar max-w-7xl mx-auto px-4 md:px-8 py-3 flex justify-between items-center">
            
            <!-- Brand Logo -->
            <div class="flex-1">
                <a href="/" class="flex items-center gap-2 group">
                    <div class="bg-gradient-to-tr from-red-600 to-indigo-600 p-2 rounded-xl text-white shadow-neon-red group-hover:scale-105 transition-transform duration-300">
                        <i class="fa-solid fa-clapperboard text-lg"></i>
                    </div>
                    <span class="font-outfit font-extrabold text-2xl tracking-tight bg-gradient-to-r from-white via-gray-100 to-red-500 bg-clip-text text-transparent group-hover:text-red-400 transition-colors duration-300">
                        CINE<span class="text-red-500">SPHERE</span>
                    </span>
                </a>
            </div>

            <!-- Main Navigation Links -->
            <div class="flex-none hidden md:flex items-center gap-6">
                <ul class="menu menu-horizontal px-1 gap-2">
                    <li>
                        <a href="/" class="px-4 py-2 rounded-lg font-medium text-[15px] transition-all duration-200 ${activePage == 'dashboard' ? 'bg-gradient-to-r from-red-600 to-red-700 text-white shadow-neon-red' : 'text-gray-300 hover:text-white hover:bg-gray-800/50'}">
                            <i class="fa-solid fa-house-chimney mr-1.5"></i> Home
                        </a>
                    </li>
                    <li>
                        <a href="/movies" class="px-4 py-2 rounded-lg font-medium text-[15px] transition-all duration-200 ${activePage == 'catalog' ? 'bg-gradient-to-r from-red-600 to-red-700 text-white shadow-neon-red' : 'text-gray-300 hover:text-white hover:bg-gray-800/50'}">
                            <i class="fa-solid fa-compass mr-1.5"></i> Browse Movies
                        </a>
                    </li>
                    <li>
                        <a href="/movies/admin" class="px-4 py-2 rounded-lg font-medium text-[15px] transition-all duration-200 ${activePage == 'admin' ? 'bg-gradient-to-r from-red-600 to-red-700 text-white shadow-neon-red' : 'text-gray-300 hover:text-white hover:bg-gray-800/50'}">
                            <i class="fa-solid fa-sliders mr-1.5"></i> Admin Panel
                        </a>
                    </li>
                </ul>
                
                <!-- Quick Search Input -->
                <form action="/movies" method="GET" class="relative group max-w-xs">
                    <input type="text" name="title" placeholder="Search movies..." 
                           class="input input-bordered w-48 md:w-64 pl-10 pr-4 py-2 rounded-xl text-sm bg-gray-950/40 border-gray-800/80 focus:border-red-500 focus:outline-none focus:ring-1 focus:ring-red-500 transition-all duration-300 text-gray-200 placeholder-gray-500" />
                    <button type="submit" class="absolute left-3.5 top-1/2 -translate-y-1/2 text-gray-500 group-focus-within:text-red-500 transition-colors">
                        <i class="fa-solid fa-magnifying-glass text-xs"></i>
                    </button>
                </form>
            </div>

            <!-- Mobile Navigation Trigger -->
            <div class="md:hidden flex items-center gap-2">
                <form action="/movies" method="GET" class="relative max-w-[150px]">
                    <input type="text" name="title" placeholder="Search..." 
                           class="input input-bordered w-32 pl-8 pr-2 py-1 rounded-lg text-xs bg-gray-950/40 border-gray-800/80 focus:border-red-500 focus:outline-none transition-all text-gray-200" />
                    <button type="submit" class="absolute left-2.5 top-1/2 -translate-y-1/2 text-gray-500">
                        <i class="fa-solid fa-magnifying-glass text-[10px]"></i>
                    </button>
                </form>
                
                <div class="dropdown dropdown-end">
                    <button tabindex="0" class="btn btn-ghost btn-circle text-gray-300">
                        <i class="fa-solid fa-bars text-xl"></i>
                    </button>
                    <ul tabindex="0" class="dropdown-content mt-3 z-[100] p-2 shadow-2xl bg-gray-900 border border-gray-850 rounded-box w-52 gap-1 flex flex-col">
                        <li>
                            <a href="/" class="flex items-center gap-3 px-4 py-3 rounded-lg ${activePage == 'dashboard' ? 'bg-red-600 text-white' : 'text-gray-300 hover:bg-gray-800'}">
                                <i class="fa-solid fa-house-chimney w-5"></i> Home
                            </a>
                        </li>
                        <li>
                            <a href="/movies" class="flex items-center gap-3 px-4 py-3 rounded-lg ${activePage == 'catalog' ? 'bg-red-600 text-white' : 'text-gray-300 hover:bg-gray-800'}">
                                <i class="fa-solid fa-compass w-5"></i> Browse Movies
                            </a>
                        </li>
                        <li>
                            <a href="/movies/admin" class="flex items-center gap-3 px-4 py-3 rounded-lg ${activePage == 'admin' ? 'bg-red-600 text-white' : 'text-gray-300 hover:bg-gray-800'}">
                                <i class="fa-solid fa-sliders w-5"></i> Admin Panel
                            </a>
                        </li>
                    </ul>
                </div>
            </div>
            
        </div>
    </header>

    <main class="flex-grow max-w-7xl w-full mx-auto px-4 md:px-8 py-6 md:py-10">
