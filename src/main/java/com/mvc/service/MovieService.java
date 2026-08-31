package com.mvc.service;

import com.mvc.model.Movie;
import com.mvc.repository.MovieRepository;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.List;
import java.util.Optional;
import java.util.stream.Collectors;

@Service
@Transactional
public class MovieService {

    private MovieRepository repository;

    public MovieService(MovieRepository repository) {
        super();
        this.repository = repository;
    }

    public List<Movie> getAllMovies() {
        return repository.findAll();
    }

    public Optional<Movie> getMovieById(Long id) {
        return repository.findById(id);
    }

    public Movie saveMovie(Movie movie) {
        if (movie.getFeatured() == null) {
            movie.setFeatured(false);
        }
        if (movie.getTrailerUrl() != null && !movie.getTrailerUrl().trim().isEmpty()) {
            movie.setTrailerUrl(convertToEmbedUrl(movie.getTrailerUrl()));
        }
        return repository.save(movie);
    }

    private String convertToEmbedUrl(String url) {
        if (url == null || url.trim().isEmpty()) {
            return "";
        }
        url = url.trim();
        // If it's already an embed URL, return it directly
        if (url.contains("/embed/")) {
            return url;
        }
        // Case 1: https://www.youtube.com/watch?v=VIDEO_ID
        if (url.contains("watch?v=")) {
            String[] parts = url.split("watch\\?v=");
            if (parts.length > 1) {
                String videoId = parts[1];
                int ampersandIndex = videoId.indexOf("&");
                if (ampersandIndex != -1) {
                    videoId = videoId.substring(0, ampersandIndex);
                }
                return "https://www.youtube.com/embed/" + videoId;
            }
        }
        // Case 2: https://youtu.be/VIDEO_ID
        if (url.contains("youtu.be/")) {
            String[] parts = url.split("youtu.be/");
            if (parts.length > 1) {
                String videoId = parts[1];
                int questionMarkIndex = videoId.indexOf("?");
                if (questionMarkIndex != -1) {
                    videoId = videoId.substring(0, questionMarkIndex);
                }
                return "https://www.youtube.com/embed/" + videoId;
            }
        }
        return url;
    }

    public void deleteMovie(Long id) {
        repository.deleteById(id);
    }

    public List<Movie> getFeaturedMovies() {
        return repository.findByFeaturedTrue();
    }

    public List<Movie> searchMovies(String title, String genre) {
        boolean hasTitle = title != null && !title.trim().isEmpty();
        boolean hasGenre = genre != null && !genre.trim().isEmpty() && !genre.equalsIgnoreCase("All");

        if (hasTitle && hasGenre) {
            return repository.findByTitleContainingIgnoreCaseAndGenreContainingIgnoreCase(title.trim(), genre.trim());
        } else if (hasTitle) {
            return repository.findByTitleContainingIgnoreCase(title.trim());
        } else if (hasGenre) {
            return repository.findByGenreContainingIgnoreCase(genre.trim());
        } else {
            return repository.findAll();
        }
    }

    public List<String> getAllGenres() {
        return repository.findDistinctGenres().stream()
                .filter(g -> g != null && !g.trim().isEmpty())
                .map(String::trim)
                .distinct()
                .collect(Collectors.toList());
    }

    public long getMovieCount() {
        return repository.count();
    }

    public double getAverageRating() {
        List<Movie> all = repository.findAll();
        if (all.isEmpty()) {
            return 0.0;
        }
        double sum = all.stream().mapToDouble(Movie::getRating).sum();
        return Math.round((sum / all.size()) * 10.0) / 10.0;
    }

    public List<Movie> getTopRatedMovies(int limit) {
        return repository.findAllByOrderByRatingDesc().stream()
                .limit(limit)
                .collect(Collectors.toList());
    }
}
