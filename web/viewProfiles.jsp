<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.net.URLEncoder"%>
<%@page import="java.util.List"%>
<%@page import="Profile.bean.ProfileBean"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>All Student Profiles</title>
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
                <a class="nav-link active" href="ProfileServlet">View All Profiles</a>
                <a class="nav-link" href="search.jsp">Search Profiles</a>
            </div>
        </div>
    </nav>

    <div class="container pb-5">
        <%
            List<ProfileBean> list = (List<ProfileBean>) request.getAttribute("profileList");
            int total = (list != null) ? list.size() : 0;
        %>
        <div class="d-flex flex-wrap justify-content-between align-items-end gap-3 mb-4">
            <div>
                <span class="text-uppercase small fw-bold" style="color: var(--soft-blue-dark); letter-spacing: 0.08em;">Directory</span>
                <h3 class="page-title mb-0">Registered Student Profiles <span class="badge rounded-pill ms-2" style="background-color: var(--soft-blue-light); color: var(--soft-blue-dark); font-size: 0.85rem;"><%= total %></span></h3>
            </div>
            <div class="d-flex gap-2">
                <a href="search.jsp" class="btn btn-outline-chocolate">Search</a>
                <a href="index.html" class="btn btn-soft-blue">+ New Profile</a>
            </div>
        </div>

        <div class="card card-custom">
            <div class="table-responsive">
                <table class="table table-custom align-middle mb-0">
                    <thead>
                        <tr>
                            <th>Student</th>
                            <th>Programme</th>
                            <th>Contact</th>
                            <th>Hobbies</th>
                            <th>Introduction</th>
                            <th class="text-end">Actions</th>
                        </tr>
                    </thead>
                    <tbody>
                        <%
                            if (list != null && !list.isEmpty()) {
                                for (ProfileBean p : list) {
                                    String rawId = p.getStudentID() != null ? p.getStudentID() : "";
                                    String encodedId = URLEncoder.encode(rawId, "UTF-8");
                                    String name = p.getName() != null ? p.getName() : "?";
                                    String initial = !name.isEmpty() ? name.substring(0, 1).toUpperCase() : "?";
                        %>
                        <tr>
                            <td>
                                <a href="viewDetail.jsp?studentID=<%= encodedId %>" class="text-decoration-none d-flex align-items-center gap-3">
                                    <div class="avatar-circle"><%= initial %></div>
                                    <div>
                                        <div class="fw-bold" style="color: var(--chocolate-dark);"><%= name %></div>
                                        <div class="small" style="color: var(--chocolate-muted);">ID: <%= rawId %></div>
                                    </div>
                                </a>
                            </td>
                            <td>
                                <span class="badge-programme"><%= p.getProgramme() %></span>
                            </td>
                            <td>
                                <div class="small fw-medium"><%= p.getEmail() %></div>
                                <div class="small" style="color: var(--chocolate-muted);"><%= p.getPhoneNumber() != null ? p.getPhoneNumber() : "-" %></div>
                            </td>
                            <td>
                                <span class="small"><%= p.getHobbies() != null ? p.getHobbies() : "-" %></span>
                            </td>
                            <td style="max-width: 240px;">
                                <div class="small text-truncate" title="<%= p.getIntroduction() != null ? p.getIntroduction() : "" %>" style="color: var(--chocolate-muted);">
                                    <%= p.getIntroduction() != null ? p.getIntroduction() : "-" %>
                                </div>
                            </td>
                            <td class="text-end text-nowrap">
                                <a href="viewDetail.jsp?studentID=<%= encodedId %>" class="btn btn-sm btn-soft-blue me-1">View</a>
                                <a href="update.jsp?studentID=<%= encodedId %>" class="btn btn-sm btn-outline-chocolate me-1">Edit</a>
                                <a href="delete.jsp?studentID=<%= encodedId %>" class="btn btn-sm btn-chocolate">Delete</a>
                            </td>
                        </tr>
                        <%
                                }
                            } else {
                        %>
                        <tr>
                            <td colspan="6" class="text-center py-5">
                                <p class="fw-semibold mb-1" style="color: var(--chocolate);">No student profiles found</p>
                                <p class="small mb-3" style="color: var(--chocolate-muted);">Get started by adding your first student record.</p>
                                <a href="index.html" class="btn btn-soft-blue btn-sm">+ Create Profile</a>
                            </td>
                        </tr>
                        <% } %>
                    </tbody>
                </table>
            </div>
        </div>
    </div>
</body>
</html>