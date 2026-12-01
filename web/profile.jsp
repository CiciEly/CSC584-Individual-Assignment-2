<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="Profile.bean.ProfileBean"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Profile Status</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="css/profile.css" rel="stylesheet">
</head>
<body>
    <nav class="navbar navbar-expand-lg navbar-custom sticky-top mb-5">
        <div class="container">
            <a class="navbar-brand" href="index.html">
                <span class="brand-dot"></span>Student Profile System
            </a>
            <div class="navbar-nav ms-auto">
                <a class="nav-link" href="index.html">Add Profile</a>
                <a class="nav-link" href="ProfileServlet">View All Profiles</a>
                <a class="nav-link" href="search.jsp">Search Profiles</a>
            </div>
        </div>
    </nav>

    <div class="container pb-5">
        <%
            String errorMessage = (String) request.getAttribute("errorMessage");
            ProfileBean profile = (ProfileBean) request.getAttribute("profile");

            if (errorMessage != null) {
        %>
            <div class="card card-custom mx-auto" style="max-width: 600px;">
                <div class="card-body p-4 p-md-5 text-center">
                    <div class="alert-cream-warning text-start mb-4">
                        <h6 class="fw-bold mb-1">Duplicate Student ID</h6>
                        <p class="mb-0 small"><%= errorMessage %></p>
                    </div>
                    <div class="d-flex justify-content-center gap-2">
                        <a href="index.html" class="btn btn-outline-chocolate">Try Another ID</a>
                        <a href="ProfileServlet" class="btn btn-soft-blue">View Existing Profiles</a>
                    </div>
                </div>
            </div>
        <%
            } else if (profile != null) {
                String name = profile.getName() != null ? profile.getName() : "?";
                String initial = !name.isEmpty() ? name.substring(0, 1).toUpperCase() : "?";
        %>
            <div class="alert-cream-success mx-auto mb-4" style="max-width: 650px;">
                <strong>Saved!</strong> Student profile has been added to the database.
            </div>

            <div class="card card-custom mx-auto" style="max-width: 650px;">
                <div class="card-header-custom d-flex align-items-center gap-3">
                    <div class="avatar-circle avatar-lg"><%= initial %></div>
                    <div>
                        <h5 class="mb-0"><%= profile.getName() %></h5>
                        <span class="small" style="color: var(--chocolate-muted);">Student ID: <strong><%= profile.getStudentID() %></strong></span>
                    </div>
                </div>
                <div class="card-body p-4">
                    <div class="row g-3">
                        <div class="col-12">
                            <div class="detail-box">
                                <span class="detail-label">Programme</span>
                                <div class="fw-semibold"><%= profile.getProgramme() %></div>
                            </div>
                        </div>
                        <div class="col-md-6">
                            <div class="detail-box">
                                <span class="detail-label">Phone Number</span>
                                <div class="fw-medium"><%= profile.getPhoneNumber() %></div>
                            </div>
                        </div>
                        <div class="col-md-6">
                            <div class="detail-box">
                                <span class="detail-label">Email Address</span>
                                <div class="fw-medium"><%= profile.getEmail() %></div>
                            </div>
                        </div>
                        <div class="col-12">
                            <div class="detail-box">
                                <span class="detail-label">Hobbies</span>
                                <div class="fw-medium"><%= profile.getHobbies() %></div>
                            </div>
                        </div>
                        <div class="col-12">
                            <div class="detail-box">
                                <span class="detail-label">Self Introduction</span>
                                <div class="small" style="color: var(--chocolate-dark);"><%= profile.getIntroduction() %></div>
                            </div>
                        </div>
                    </div>
                </div>
                <div class="card-footer-custom d-flex justify-content-between">
                    <a href="index.html" class="btn btn-outline-chocolate">+ Add Another Profile</a>
                    <a href="ProfileServlet" class="btn btn-soft-blue">View All Profiles</a>
                </div>
            </div>
        <% } else { %>
            <div class="alert-cream-warning mx-auto" style="max-width: 600px;">
                No profile data found. <a href="index.html" class="fw-bold" style="color: var(--chocolate);">Return to registration form</a>.
            </div>
        <% } %>
    </div>
</body>
</html>