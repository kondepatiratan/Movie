package com.mvc.controller;

import com.mvc.model.Movie;
import com.mvc.model.User;
import com.mvc.model.Review;
import com.mvc.repository.ReviewRepository;
import com.mvc.service.MovieService;
import com.mvc.service.UserService;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.servlet.ModelAndView;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import jakarta.servlet.http.HttpSession;
import java.util.List;
import java.util.Optional;

@Controller
public class MovieController {

    private final MovieService movieService;
    private final UserService userService;
    private final ReviewRepository reviewRepository;

    public MovieController(MovieService movieService, UserService userService, ReviewRepository reviewRepository) {
        this.movieService = movieService;
        this.userService = userService;
        this.reviewRepository = reviewRepository;
    }

    // 1. --- LOGIN & REGISTRATION CONTROLS ---

    @RequestMapping("/login")
    public ModelAndView loginPage(@RequestParam(value = "email", required = false) String email,
                                  @RequestParam(value = "password", required = false) String password,
                                  HttpSession session) {
        if (email == null || password == null) {
            if (session.getAttribute("email") != null) {
                return new ModelAndView("redirect:/");
            }
            return new ModelAndView("/login.jsp");
        }

        // Hardcoded admin credentials
        if (email.equals("admin@codegnan.com") && password.equals("admin@49")) {
            session.setAttribute("email", email);
            session.setAttribute("role", "ADMIN");
            return new ModelAndView("redirect:/movies/admin");
        }

        // Database user login
        User user = userService.checkLogin(email, password);
        if (user.getId() != null) {
            session.setAttribute("email", email);
            session.setAttribute("role", "USER");
            session.setAttribute("name", user.getName());
            return new ModelAndView("redirect:/");
        } else {
            ModelAndView mv = new ModelAndView("/login.jsp");
            mv.addObject("status", "Invalid credentials! Please try again.");
            return mv;
        }
    }

    @RequestMapping("/register")
    public ModelAndView showRegistrationPage(HttpSession session) {
        if (session.getAttribute("email") != null) {
            return new ModelAndView("redirect:/");
        }
        ModelAndView mv = new ModelAndView("/register.jsp");
        mv.addObject("user", new User());
        return mv;
    }

    @RequestMapping(value = "/saveUser", method = RequestMethod.POST)
    public ModelAndView registerUser(@ModelAttribute("user") User user, RedirectAttributes redirectAttributes) {
        // 1. Validate Name
        if (user.getName() == null || user.getName().trim().isEmpty()) {
            ModelAndView mv = new ModelAndView("/register.jsp");
            mv.addObject("status", "Full Name is required!");
            mv.addObject("user", user);
            return mv;
        }

        // 2. Validate Email Format (Regex check)
        String emailRegex = "^[a-zA-Z0-9_+&*-]+(?:\\.[a-zA-Z0-9_+&*-]+)*@(?:[a-zA-Z0-9-]+\\.)+[a-zA-Z]{2,7}$";
        if (user.getEmail() == null || !user.getEmail().matches(emailRegex)) {
            ModelAndView mv = new ModelAndView("/register.jsp");
            mv.addObject("status", "Please enter a valid email address (e.g., name@gmail.com)!");
            mv.addObject("user", user);
            return mv;
        }

        // 3. Check for Duplicate Email
        User existing = userService.getUserByEmail(user.getEmail());
        if (existing.getId() != null) {
            ModelAndView mv = new ModelAndView("/register.jsp");
            mv.addObject("status", "Email is already registered!");
            mv.addObject("user", user);
            return mv;
        }

        // 4. Validate Phone Number (Allows 10 digits, optionally prefixed with +91 or 0)
        String cleanedMobile = user.getMobile() != null ? user.getMobile().replaceAll("[\\s+\\-]", "") : "";
        String phoneRegex = "^(91|0)?[6-9]\\d{9}$";
        if (user.getMobile() == null || !cleanedMobile.matches(phoneRegex)) {
            ModelAndView mv = new ModelAndView("/register.jsp");
            mv.addObject("status", "Please enter a valid 10-digit mobile number!");
            mv.addObject("user", user);
            return mv;
        }

        // 5. Validate Password Length
        if (user.getPassword() == null || user.getPassword().length() < 5) {
            ModelAndView mv = new ModelAndView("/register.jsp");
            mv.addObject("status", "Password must be at least 5 characters long!");
            mv.addObject("user", user);
            return mv;
        }

        // 6. Validate State
        if (user.getState() == null || user.getState().trim().isEmpty()) {
            ModelAndView mv = new ModelAndView("/register.jsp");
            mv.addObject("status", "State is required!");
            mv.addObject("user", user);
            return mv;
        }

        // 7. Validate Gender
        if (user.getGender() == null || user.getGender().trim().isEmpty()) {
            ModelAndView mv = new ModelAndView("/register.jsp");
            mv.addObject("status", "Gender selection is required!");
            mv.addObject("user", user);
            return mv;
        }

        // 8. Validate Age
        if (user.getAge() == null || user.getAge() < 10 || user.getAge() > 100) {
            ModelAndView mv = new ModelAndView("/register.jsp");
            mv.addObject("status", "Please enter a valid age between 10 and 100!");
            mv.addObject("user", user);
            return mv;
        }

        userService.saveUser(user);
        redirectAttributes.addFlashAttribute("successMessage", "Account registered successfully! Please log in.");
        return new ModelAndView("redirect:/login");
    }

    @RequestMapping("/logout")
    public String logout(HttpSession session) {
        session.invalidate();
        return "redirect:/login";
    }

    // 2. --- MOVIE CORE LOGIC WITH SESSION LOCKS ---

    @RequestMapping("/")
    public ModelAndView showDashboard(HttpSession session) {
        if (session.getAttribute("email") == null) {
            return new ModelAndView("redirect:/login");
        }

        ModelAndView mv = new ModelAndView("/index.jsp");
        List<Movie> featured = movieService.getFeaturedMovies();
        Movie primaryFeatured = null;
        if (!featured.isEmpty()) {
            primaryFeatured = featured.get(0);
        } else {
            List<Movie> topRated = movieService.getTopRatedMovies(3);
            featured = topRated;
            if (!topRated.isEmpty()) {
                primaryFeatured = topRated.get(0);
            }
        }
        
        mv.addObject("primaryFeatured", primaryFeatured);
        mv.addObject("featuredMovies", featured);
        mv.addObject("topRatedMovies", movieService.getTopRatedMovies(6));
        mv.addObject("movies", movieService.getAllMovies());
        mv.addObject("totalMovies", movieService.getMovieCount());
        mv.addObject("avgRating", movieService.getAverageRating());
        mv.addObject("genres", movieService.getAllGenres());
        mv.addObject("activePage", "dashboard");
        return mv;
    }

    @RequestMapping("/movies")
    public ModelAndView listMovies(@RequestParam(value = "title", required = false) String title,
                                   @RequestParam(value = "genre", required = false) String genre,
                                   HttpSession session) {
        if (session.getAttribute("email") == null) {
            return new ModelAndView("redirect:/login");
        }

        ModelAndView mv = new ModelAndView("/movies.jsp");
        List<Movie> filteredMovies = movieService.searchMovies(title, genre);
        mv.addObject("movies", filteredMovies);
        mv.addObject("genres", movieService.getAllGenres());
        mv.addObject("selectedTitle", title);
        mv.addObject("selectedGenre", genre);
        mv.addObject("activePage", "catalog");
        return mv;
    }

    @RequestMapping("/movies/{id}")
    public ModelAndView showMovieDetails(@PathVariable("id") Long id, RedirectAttributes redirectAttributes, HttpSession session) {
        if (session.getAttribute("email") == null) {
            return new ModelAndView("redirect:/login");
        }

        Optional<Movie> movieOptional = movieService.getMovieById(id);
        if (movieOptional.isPresent()) {
            ModelAndView mv = new ModelAndView("/movie-detail.jsp");
            Movie movie = movieOptional.get();
            mv.addObject("movie", movie);
            mv.addObject("activePage", "catalog");

            // Fetch reviews
            List<Review> reviews = reviewRepository.findByMovieId(id);
            mv.addObject("reviews", reviews);
            mv.addObject("totalReviews", reviews.size());

            // Calculate review stats
            double avgUserRating = 0.0;
            int[] starCounts = new int[6]; // index 1 to 5
            if (!reviews.isEmpty()) {
                double sum = 0.0;
                for (Review r : reviews) {
                    sum += r.getRating();
                    if (r.getRating() >= 1 && r.getRating() <= 5) {
                        starCounts[r.getRating()]++;
                    }
                }
                avgUserRating = sum / reviews.size();
            }
            mv.addObject("avgUserRating", avgUserRating);
            mv.addObject("avgUserRatingFormatted", String.format(java.util.Locale.US, "%.1f", avgUserRating));
            mv.addObject("avgUserRatingStars", (int) Math.round(avgUserRating));

            // Calculate percentages for 1 to 5 stars as an array for easy JSTL indexing
            int[] starPercentages = new int[6];
            for (int i = 1; i <= 5; i++) {
                starPercentages[i] = reviews.isEmpty() ? 0 : (starCounts[i] * 100) / reviews.size();
            }
            mv.addObject("starPercentages", starPercentages);

            return mv;
        } else {
            redirectAttributes.addFlashAttribute("errorMessage", "Movie with ID " + id + " not found.");
            return new ModelAndView("redirect:/movies");
        }
    }

    // Process User Review Submission
    @RequestMapping(value = "/movies/{id}/review", method = RequestMethod.POST)
    public String addReview(@PathVariable("id") Long id,
                            @RequestParam("rating") Integer rating,
                            @RequestParam("comment") String comment,
                            HttpSession session) {
        if (session.getAttribute("email") == null) {
            return "redirect:/login";
        }

        String email = (String) session.getAttribute("email");
        String name = (String) session.getAttribute("name");
        String username = (name != null && !name.trim().isEmpty()) ? name : email;

        Optional<Movie> movieOptional = movieService.getMovieById(id);
        if (movieOptional.isPresent() && rating != null && rating >= 1 && rating <= 5) {
            Review review = new Review();
            review.setUsername(username);
            review.setComment(comment);
            review.setRating(rating);
            review.setMovie(movieOptional.get());
            reviewRepository.save(review);
        }
        return "redirect:/movies/" + id;
    }


    @RequestMapping("/movies/admin")
    public ModelAndView showAdminPanel(HttpSession session) {
        if (session.getAttribute("email") == null) {
            return new ModelAndView("redirect:/login");
        }
        if (!"ADMIN".equals(session.getAttribute("role"))) {
            return new ModelAndView("redirect:/");
        }

        ModelAndView mv = new ModelAndView("/admin.jsp");
        mv.addObject("movies", movieService.getAllMovies());
        mv.addObject("activePage", "admin");
        return mv;
    }

    @RequestMapping("/movies/add")
    public ModelAndView showAddForm(HttpSession session) {
        if (session.getAttribute("email") == null || !"ADMIN".equals(session.getAttribute("role"))) {
            return new ModelAndView("redirect:/login");
        }

        ModelAndView mv = new ModelAndView("/movie-form.jsp");
        mv.addObject("movie", new Movie());
        mv.addObject("actionUrl", "/movies/save");
        mv.addObject("formTitle", "Add New Movie");
        mv.addObject("activePage", "admin");
        return mv;
    }

    @RequestMapping(value = "/movies/save", method = RequestMethod.POST)
    public ModelAndView saveMovie(@ModelAttribute("movie") Movie movie, RedirectAttributes redirectAttributes, HttpSession session) {
        if (session.getAttribute("email") == null || !"ADMIN".equals(session.getAttribute("role"))) {
            return new ModelAndView("redirect:/login");
        }

        movieService.saveMovie(movie);
        redirectAttributes.addFlashAttribute("successMessage", "Movie '" + movie.getTitle() + "' added successfully!");
        return new ModelAndView("redirect:/movies/admin");
    }

    @RequestMapping("/movies/edit/{id}")
    public ModelAndView showEditForm(@PathVariable("id") Long id, RedirectAttributes redirectAttributes, HttpSession session) {
        if (session.getAttribute("email") == null || !"ADMIN".equals(session.getAttribute("role"))) {
            return new ModelAndView("redirect:/login");
        }

        Optional<Movie> movieOptional = movieService.getMovieById(id);
        if (movieOptional.isPresent()) {
            ModelAndView mv = new ModelAndView("/movie-form.jsp");
            mv.addObject("movie", movieOptional.get());
            mv.addObject("actionUrl", "/movies/update");
            mv.addObject("formTitle", "Edit Movie: " + movieOptional.get().getTitle());
            mv.addObject("activePage", "admin");
            return mv;
        } else {
            redirectAttributes.addFlashAttribute("errorMessage", "Movie with ID " + id + " not found.");
            return new ModelAndView("redirect:/movies/admin");
        }
    }

    @RequestMapping(value = "/movies/update", method = RequestMethod.POST)
    public ModelAndView updateMovie(@ModelAttribute("movie") Movie movie, RedirectAttributes redirectAttributes, HttpSession session) {
        if (session.getAttribute("email") == null || !"ADMIN".equals(session.getAttribute("role"))) {
            return new ModelAndView("redirect:/login");
        }

        movieService.saveMovie(movie);
        redirectAttributes.addFlashAttribute("successMessage", "Movie '" + movie.getTitle() + "' updated successfully!");
        return new ModelAndView("redirect:/movies/admin");
    }

    @RequestMapping("/movies/delete/{id}")
    public ModelAndView deleteMovie(@PathVariable("id") Long id, RedirectAttributes redirectAttributes, HttpSession session) {
        if (session.getAttribute("email") == null || !"ADMIN".equals(session.getAttribute("role"))) {
            return new ModelAndView("redirect:/login");
        }

        Optional<Movie> movieOptional = movieService.getMovieById(id);
        if (movieOptional.isPresent()) {
            movieService.deleteMovie(id);
            redirectAttributes.addFlashAttribute("successMessage", "Movie '" + movieOptional.get().getTitle() + "' deleted successfully.");
        } else {
            redirectAttributes.addFlashAttribute("errorMessage", "Movie with ID " + id + " not found.");
        }
        return new ModelAndView("redirect:/movies/admin");
    }

    @RequestMapping("/movies/admin/users")
    public ModelAndView showUserPanel(HttpSession session) {
        if (session.getAttribute("email") == null) {
            return new ModelAndView("redirect:/login");
        }
        if (!"ADMIN".equals(session.getAttribute("role"))) {
            return new ModelAndView("redirect:/");
        }

        ModelAndView mv = new ModelAndView("/admin-users.jsp");
        mv.addObject("users", userService.getAllUsers());
        mv.addObject("activePage", "users");
        return mv;
    }

    @RequestMapping("/movies/admin/users/delete/{id}")
    public ModelAndView deleteUser(@PathVariable("id") Long id, RedirectAttributes redirectAttributes, HttpSession session) {
        if (session.getAttribute("email") == null || !"ADMIN".equals(session.getAttribute("role"))) {
            return new ModelAndView("redirect:/login");
        }

        List<User> users = userService.getAllUsers();
        User targetUser = null;
        for (User u : users) {
            if (u.getId().equals(id)) {
                targetUser = u;
                break;
            }
        }

        if (targetUser != null) {
            userService.deleteUser(id);
            redirectAttributes.addFlashAttribute("successMessage", "User account for '" + targetUser.getName() + "' has been successfully removed.");
        } else {
            redirectAttributes.addFlashAttribute("errorMessage", "User with ID " + id + " not found.");
        }
        return new ModelAndView("redirect:/movies/admin/users");
    }
}
