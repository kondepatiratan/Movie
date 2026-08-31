<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="en" data-bs-theme="dark">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>CineSphere - Register Account</title>
    <!-- Google Fonts -->
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=Outfit:wght@400;600;800&family=Poppins:wght@300;400;500;600;700&display=swap" rel="stylesheet">
    <!-- Bootstrap 5.3.3 CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <!-- Font Awesome Icons -->
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.2/css/all.min.css" />

    <style>
        body {
            background-color: #0b0f19;
            background-image: 
                radial-gradient(at 10% 10%, rgba(33, 37, 41, 0.6) 0px, transparent 50%),
                radial-gradient(at 90% 90%, rgba(220, 38, 38, 0.08) 0px, transparent 50%);
            min-height: 100vh;
            font-family: 'Poppins', sans-serif;
            display: flex;
            align-items: center;
            justify-content: center;
        }
        .font-outfit {
            font-family: 'Outfit', sans-serif;
        }
        .glass-card {
            background: rgba(17, 24, 39, 0.75);
            backdrop-filter: blur(20px);
            -webkit-backdrop-filter: blur(20px);
            border: 1px solid rgba(255, 255, 255, 0.08);
            border-radius: 20px;
            box-shadow: 0 10px 30px rgba(0, 0, 0, 0.5);
        }
        .logo-box {
            background: linear-gradient(135deg, #dc3545, #0d6efd);
            padding: 10px;
            border-radius: 14px;
            color: white;
            display: inline-flex;
            align-items: center;
            justify-content: center;
            box-shadow: 0 0 15px rgba(220, 53, 69, 0.4);
        }
        .input-group-text {
            background-color: rgba(255, 255, 255, 0.05);
            border-color: rgba(255, 255, 255, 0.15);
            color: #6c757d;
        }
        .form-control {
            background-color: rgba(11, 15, 25, 0.5);
            border-color: rgba(255, 255, 255, 0.15);
            color: #f8f9fa;
        }
        .form-control:focus {
            background-color: rgba(11, 15, 25, 0.8);
            border-color: #dc3545;
            box-shadow: 0 0 0 0.25rem rgba(220, 53, 69, 0.25);
            color: #f8f9fa;
        }
    </style>
</head>
<body>

    <div class="container py-5" style="max-width: 600px;">
        
        <!-- Brand Header Logo -->
        <div class="text-center mb-4 d-flex align-items-center justify-content-center gap-2.5">
            <div class="logo-box">
                <i class="fa-solid fa-clapperboard fs-4"></i>
            </div>
            <span class="font-outfit fw-black fs-3 text-white">
                CINE<span class="text-danger">SPHERE</span>
            </span>
        </div>

        <!-- Registration Card -->
        <div class="glass-card p-4 p-md-5">
            
            <div class="text-center mb-4">
                <h2 class="font-outfit fw-bold text-white mb-1">Create Account</h2>
                <p class="small text-secondary mb-0">Join our cinematic sphere to explore and manage movies.</p>
            </div>

            <!-- Error Banner -->
            <c:if test="${not empty status}">
                <div class="alert alert-danger d-flex align-items-center gap-2 py-2.5 px-3 rounded-3 small border-0 bg-danger bg-opacity-10 text-danger mb-3" role="alert">
                    <i class="fa-solid fa-triangle-exclamation"></i>
                    <div>${status}</div>
                </div>
            </c:if>

            <form action="${pageContext.request.contextPath}/saveUser" method="POST" class="mb-4">
                
                <!-- Full Name Field -->
                <div class="mb-3">
                    <label class="form-label text-secondary small fw-bold text-uppercase tracking-wider">Full Name</label>
                    <div class="input-group">
                        <span class="input-group-text"><i class="fa-regular fa-user"></i></span>
                        <input type="text" name="name" value="${user.name}" required placeholder="John Doe" class="form-control" />
                    </div>
                </div>

                <!-- Email & Password Row -->
                <div class="row mb-3">
                    <div class="col-md-6 mb-3 mb-md-0">
                        <label class="form-label text-secondary small fw-bold text-uppercase tracking-wider">Email</label>
                        <div class="input-group">
                            <span class="input-group-text"><i class="fa-regular fa-envelope"></i></span>
                            <input type="email" name="email" value="${user.email}" required placeholder="john@gmail.com" class="form-control" />
                        </div>
                    </div>
                    
                    <div class="col-md-6">
                        <label class="form-label text-secondary small fw-bold text-uppercase tracking-wider">Password</label>
                        <div class="input-group">
                            <span class="input-group-text"><i class="fa-solid fa-lock"></i></span>
                            <input type="password" name="password" required minlength="5" placeholder="Min. 5 characters" class="form-control" />
                        </div>
                    </div>
                </div>

                <!-- Mobile & City Row -->
                <div class="row mb-3">
                    <div class="col-md-6 mb-3 mb-md-0">
                        <label class="form-label text-secondary small fw-bold text-uppercase tracking-wider">Mobile Number</label>
                        <div class="input-group">
                            <span class="input-group-text"><i class="fa-solid fa-phone"></i></span>
                            <input type="tel" name="mobile" value="${user.mobile}" required placeholder="e.g., 9876543210" pattern="(\+91|0)?[6-9]\d{9}" title="Please enter a valid 10-digit mobile number" class="form-control" />
                        </div>
                    </div>
                    
                    <div class="col-md-6">
                        <label class="form-label text-secondary small fw-bold text-uppercase tracking-wider">City / Town</label>
                        <div class="input-group">
                            <span class="input-group-text"><i class="fa-solid fa-location-dot"></i></span>
                            <input type="text" name="city" value="${user.city}" required placeholder="e.g., Mumbai" class="form-control" />
                        </div>
                    </div>
                </div>

                <!-- State & Age Row -->
                <div class="row mb-3">
                    <div class="col-md-6 mb-3 mb-md-0">
                        <label class="form-label text-secondary small fw-bold text-uppercase tracking-wider">State</label>
                        <div class="input-group">
                            <span class="input-group-text"><i class="fa-solid fa-map"></i></span>
                            <input type="text" name="state" value="${user.state}" required placeholder="e.g., Maharashtra" class="form-control" />
                        </div>
                    </div>
                    
                    <div class="col-md-6">
                        <label class="form-label text-secondary small fw-bold text-uppercase tracking-wider">Age</label>
                        <div class="input-group">
                            <span class="input-group-text"><i class="fa-solid fa-cake-candles"></i></span>
                            <input type="number" name="age" value="${user.age}" required min="10" max="100" placeholder="e.g., 25" class="form-control" />
                        </div>
                    </div>
                </div>

                <!-- Gender Row -->
                <div class="mb-4">
                    <label class="form-label text-secondary small fw-bold text-uppercase tracking-wider">Gender</label>
                    <div class="input-group">
                        <span class="input-group-text"><i class="fa-solid fa-venus-mars"></i></span>
                        <select name="gender" required class="form-select bg-dark text-light border-secondary border-opacity-50">
                            <option value="" disabled ${empty user.gender ? 'selected' : ''}>Select Gender</option>
                            <option value="Male" ${user.gender == 'Male' ? 'selected' : ''}>Male</option>
                            <option value="Female" ${user.gender == 'Female' ? 'selected' : ''}>Female</option>
                            <option value="Other" ${user.gender == 'Other' ? 'selected' : ''}>Other</option>
                        </select>
                    </div>
                </div>

                <!-- Form Action Buttons -->
                <div class="d-flex gap-3 pt-3 border-top border-secondary border-opacity-25 mt-4">
                    <button type="submit" class="btn btn-danger flex-grow-1 py-2.5 fw-bold bg-gradient shadow-neon-red border-0">
                        Register Account
                    </button>
                    <a href="${pageContext.request.contextPath}/login" class="btn btn-outline-secondary px-4 py-2.5 fw-bold text-decoration-none">
                        Cancel
                    </a>
                </div>
            </form>

            <div class="text-center small text-secondary">
                Already have an account? 
                <a href="${pageContext.request.contextPath}/login" class="text-danger fw-semibold text-decoration-none">Sign In</a>
            </div>

        </div>
    </div>

    <!-- Bootstrap 5.3.3 JS Bundle CDN -->
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
