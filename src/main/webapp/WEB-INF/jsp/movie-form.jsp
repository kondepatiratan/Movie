<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<jsp:include page="common/header.jsp"/>

<div class="max-w-3xl mx-auto">
    <!-- Breadcrumbs -->
    <div class="text-sm breadcrumbs text-gray-400 mb-6 font-medium">
        <ul>
            <li><a href="/" class="hover:text-white transition-colors"><i class="fa-solid fa-house-chimney mr-1 text-xs"></i> Home</a></li>
            <li><a href="/movies/admin" class="hover:text-white transition-colors">Admin Panel</a></li>
            <li class="text-gray-300 font-bold">${formTitle}</li>
        </ul>
    </div>

    <!-- Form Panel -->
    <div class="glass-panel p-8 rounded-3xl shadow-2xl relative border border-gray-800/80">
        
        <!-- Header -->
        <div class="flex items-center gap-3.5 mb-8 pb-4 border-b border-gray-900">
            <div class="w-10 h-10 rounded-xl bg-gradient-to-tr from-red-600 to-indigo-600 flex items-center justify-center text-white shadow-neon-red">
                <i class="fa-solid fa-file-video text-base"></i>
            </div>
            <div>
                <h1 class="font-outfit font-black text-2xl text-white tracking-tight">${formTitle}</h1>
                <p class="text-xs text-gray-400 mt-0.5">Please populate the cinematic details of the film below.</p>
            </div>
        </div>
        
        <!-- Form Fields -->
        <form action="${actionUrl}" method="POST" class="space-y-6">
            <!-- Hidden ID Field -->
            <input type="hidden" name="id" value="${movie.id}" />

            <!-- Row 1: Title & Director -->
            <div class="grid grid-cols-1 md:grid-cols-2 gap-6">
                <div class="form-control w-full">
                    <label class="label"><span class="label-text font-bold text-gray-300 text-xs uppercase tracking-wider">Movie Title</span></label>
                    <input type="text" name="title" value="${movie.title}" required placeholder="e.g., Inception" 
                           class="input input-bordered w-full bg-gray-950/40 border-gray-800/80 focus:border-red-500 focus:outline-none rounded-xl text-sm" />
                </div>
                
                <div class="form-control w-full">
                    <label class="label"><span class="label-text font-bold text-gray-300 text-xs uppercase tracking-wider">Director</span></label>
                    <input type="text" name="director" value="${movie.director}" required placeholder="e.g., Christopher Nolan" 
                           class="input input-bordered w-full bg-gray-950/40 border-gray-800/80 focus:border-red-500 focus:outline-none rounded-xl text-sm" />
                </div>
            </div>

            <!-- Row 2: Genre, Year, Duration, Rating -->
            <div class="grid grid-cols-2 md:grid-cols-4 gap-4">
                <div class="form-control w-full">
                    <label class="label"><span class="label-text font-bold text-gray-300 text-xs uppercase tracking-wider">Genre</span></label>
                    <select name="genre" class="select select-bordered w-full bg-gray-950/40 border-gray-800/80 focus:border-red-500 focus:outline-none rounded-xl text-sm">
                        <option value="Sci-Fi" ${movie.genre == 'Sci-Fi' ? 'selected' : ''}>Sci-Fi</option>
                        <option value="Action" ${movie.genre == 'Action' ? 'selected' : ''}>Action</option>
                        <option value="Drama" ${movie.genre == 'Drama' ? 'selected' : ''}>Drama</option>
                        <option value="Thriller" ${movie.genre == 'Thriller' ? 'selected' : ''}>Thriller</option>
                        <option value="Adventure" ${movie.genre == 'Adventure' ? 'selected' : ''}>Adventure</option>
                        <option value="Comedy" ${movie.genre == 'Comedy' ? 'selected' : ''}>Comedy</option>
                        <option value="Horror" ${movie.genre == 'Horror' ? 'selected' : ''}>Horror</option>
                        <option value="Animation" ${movie.genre == 'Animation' ? 'selected' : ''}>Animation</option>
                        <option value="Romance" ${movie.genre == 'Romance' ? 'selected' : ''}>Romance</option>
                        <option value="Fantasy" ${movie.genre == 'Fantasy' ? 'selected' : ''}>Fantasy</option>
                    </select>
                </div>
                
                <div class="form-control w-full">
                    <label class="label"><span class="label-text font-bold text-gray-300 text-xs uppercase tracking-wider">Release Year</span></label>
                    <input type="number" name="releaseYear" value="${movie.releaseYear}" required min="1880" max="2100" placeholder="e.g., 2014" 
                           class="input input-bordered w-full bg-gray-950/40 border-gray-800/80 focus:border-red-500 focus:outline-none rounded-xl text-sm" />
                </div>

                <div class="form-control w-full">
                    <label class="label"><span class="label-text font-bold text-gray-300 text-xs uppercase tracking-wider">Duration (Min)</span></label>
                    <input type="number" name="duration" value="${movie.duration}" required min="1" max="1000" placeholder="e.g., 148" 
                           class="input input-bordered w-full bg-gray-950/40 border-gray-800/80 focus:border-red-500 focus:outline-none rounded-xl text-sm" />
                </div>

                <div class="form-control w-full">
                    <label class="label"><span class="label-text font-bold text-gray-300 text-xs uppercase tracking-wider">IMDb Rating</span></label>
                    <input type="number" name="rating" value="${movie.rating}" required min="0.0" max="10.0" step="0.1" placeholder="e.g., 8.8" 
                           class="input input-bordered w-full bg-gray-950/40 border-gray-800/80 focus:border-red-500 focus:outline-none rounded-xl text-sm" />
                </div>
            </div>

            <!-- Row 3: Poster URL & Banner URL -->
            <div class="grid grid-cols-1 md:grid-cols-2 gap-6">
                <div class="form-control w-full">
                    <label class="label"><span class="label-text font-bold text-gray-300 text-xs uppercase tracking-wider">Poster URL (Vertical, 2:3)</span></label>
                    <input type="url" name="posterUrl" value="${movie.posterUrl}" placeholder="https://image.tmdb.org/t/p/w500/..." 
                           class="input input-bordered w-full bg-gray-950/40 border-gray-800/80 focus:border-red-500 focus:outline-none rounded-xl text-sm" />
                </div>
                
                <div class="form-control w-full">
                    <label class="label"><span class="label-text font-bold text-gray-300 text-xs uppercase tracking-wider">Banner URL (Horizontal, 16:9)</span></label>
                    <input type="url" name="bannerUrl" value="${movie.bannerUrl}" placeholder="https://image.tmdb.org/t/p/original/..." 
                           class="input input-bordered w-full bg-gray-950/40 border-gray-800/80 focus:border-red-500 focus:outline-none rounded-xl text-sm" />
                </div>
            </div>

            <!-- Row 4: Trailer Embed Link -->
            <div class="form-control w-full">
                <label class="label"><span class="label-text font-bold text-gray-300 text-xs uppercase tracking-wider">YouTube Trailer Embed URL</span></label>
                <input type="url" name="trailerUrl" value="${movie.trailerUrl}" placeholder="e.g., https://www.youtube.com/embed/YoHD9XEInc0" 
                       class="input input-bordered w-full bg-gray-950/40 border-gray-800/80 focus:border-red-500 focus:outline-none rounded-xl text-sm" />
                <span class="text-[10px] text-gray-500 mt-1 pl-1">Make sure you copy the "Embed link" from YouTube (looks like <code>https://www.youtube.com/embed/...</code>), NOT the watch link.</span>
            </div>

            <!-- Row 5: Synopsis/Description -->
            <div class="form-control w-full">
                <label class="label"><span class="label-text font-bold text-gray-300 text-xs uppercase tracking-wider">Movie Synopsis</span></label>
                <textarea name="description" placeholder="Write a short summary or description of the movie..." maxlength="1000" required 
                          class="textarea textarea-bordered w-full h-32 bg-gray-950/40 border-gray-800/80 focus:border-red-500 focus:outline-none rounded-xl text-sm leading-relaxed">${movie.description}</textarea>
            </div>

            <!-- Row 6: Spotlights Toggle Switch -->
            <div class="form-control glass-panel p-4 rounded-2xl flex flex-row justify-between items-center bg-gray-950/20 border-gray-900">
                <div class="space-y-0.5">
                    <h4 class="font-bold text-sm text-white">Featured Spotlight</h4>
                    <p class="text-xs text-gray-500">Enable this to feature this movie in the main homepage banner carousel.</p>
                </div>
                <input type="checkbox" name="featured" value="true" class="checkbox checkbox-error" ${movie.featured ? 'checked' : ''} />
            </div>

            <!-- Row 7: Form Control Buttons -->
            <div class="flex gap-4 pt-4 border-t border-gray-900">
                <button type="submit" class="btn btn-error shadow-neon-red flex-grow px-8 rounded-2xl text-white font-extrabold hover:scale-102 active:scale-98 transition-all">
                    <i class="fa-solid fa-cloud-arrow-up text-sm"></i> Save Movie
                </button>
                <a href="/movies/admin" class="btn btn-outline border-gray-800 text-gray-400 hover:text-white hover:bg-gray-800 rounded-2xl font-bold transition-all px-8">
                    Cancel
                </a>
            </div>
        </form>
        
    </div>
</div>

<jsp:include page="common/footer.jsp"/>
