<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.sql.*"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Student Profile Details</title>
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
            String studentID = request.getParameter("studentID");
            Connection conn = null;
            PreparedStatement stmt = null;
            ResultSet rs = null;

            if (studentID == null || studentID.trim().isEmpty()) {
        %>
            <div class="alert-cream-warning mx-auto" style="max-width: 650px;">
                No student selected. <a href="ProfileServlet" class="fw-bold" style="color: var(--chocolate);">Return to all profiles</a>.
            </div>
        <%
            } else {
                try {
                    Class.forName("org.apache.derby.jdbc.ClientDriver");
                    conn = DriverManager.getConnection("jdbc:derby://localhost:1527/StudentProfilesDB", "app", "app");

                    String sql = "SELECT * FROM Profile WHERE studentID = ?";
                    stmt = conn.prepareStatement(sql);
                    stmt.setString(1, studentID.trim());
                    rs = stmt.executeQuery();

                    if (rs.next()) {
                        String id = rs.getString("studentID") != null ? rs.getString("studentID") : "";
                        String name = rs.getString("name") != null ? rs.getString("name") : "Unknown";
                        String programme = rs.getString("programme") != null ? rs.getString("programme") : "-";
                        String phone = rs.getString("phoneNumber") != null ? rs.getString("phoneNumber") : "-";
                        String email = rs.getString("email") != null ? rs.getString("email") : "-";
                        String hobbies = rs.getString("hobbies") != null ? rs.getString("hobbies") : "-";
                        String intro = rs.getString("introduction") != null ? rs.getString("introduction") : "-";
                        String initial = !name.isEmpty() ? name.substring(0, 1).toUpperCase() : "?";
        %>
            <div class="card card-custom mx-auto" style="max-width: 680px;">
                <div class="card-header-custom d-flex align-items-center gap-3">
                    <div class="avatar-circle avatar-lg"><%= initial %></div>
                    <div>
                        <span class="text-uppercase small fw-bold" style="color: var(--soft-blue-dark); letter-spacing: 0.08em;">Profile Detail</span>
                        <h4 class="mb-0"><%= name %></h4>
                        <span class="small" style="color: var(--chocolate-muted);">Student ID: <strong><%= id %></strong></span>
                    </div>
                </div>

                <div class="card-body p-4">
                    <div class="row g-3">
                        <div class="col-12">
                            <div class="detail-box">
                                <span class="detail-label">Programme</span>
                                <div class="fw-semibold"><%= programme %></div>
                            </div>
                        </div>
                        <div class="col-md-6">
                            <div class="detail-box">
                                <span class="detail-label">Phone Number</span>
                                <div class="fw-medium"><%= phone %></div>
                            </div>
                        </div>
                        <div class="col-md-6">
                            <div class="detail-box">
                                <span class="detail-label">Email Address</span>
                                <div class="fw-medium"><%= email %></div>
                            </div>
                        </div>
                        <div class="col-12">
                            <div class="detail-box">
                                <span class="detail-label">Hobbies</span>
                                <div class="fw-medium"><%= hobbies %></div>
                            </div>
                        </div>
                        <div class="col-12">
                            <div class="detail-box">
                                <span class="detail-label">Self Introduction</span>
                                <div class="small" style="color: var(--chocolate-dark);"><%= intro %></div>
                            </div>
                        </div>
                    </div>
                </div>

                <div class="card-footer-custom d-flex flex-wrap justify-content-between align-items-center gap-2">
                    <a href="ProfileServlet" class="btn btn-outline-chocolate">Back to All Profiles</a>
                    <div class="d-flex gap-2">
                        <a href="update.jsp?studentID=<%= id %>" class="btn btn-outline-chocolate">Edit</a>
                        <a href="delete.jsp?studentID=<%= id %>" class="btn btn-chocolate">Delete</a>
                    </div>
                </div>
            </div>
        <%
                    } else {
        %>
            <div class="alert-cream-warning mx-auto" style="max-width: 650px;">
                Student profile not found for ID <strong><%= studentID %></strong>. <a href="ProfileServlet" class="fw-bold" style="color: var(--chocolate);">Back to list</a>.
            </div>
        <%
                    }
                } catch (Exception e) {
        %>
            <div class="alert-cream-warning mx-auto" style="max-width: 650px;">
                Error loading profile: <%= e.getMessage() %>
            </div>
        <%
                } finally {
                    if (rs != null) try { rs.close(); } catch (SQLException ignore) {}
                    if (stmt != null) try { stmt.close(); } catch (SQLException ignore) {}
                    if (conn != null) try { conn.close(); } catch (SQLException ignore) {}
                }
            }
        %>
    </div>
</body>
</html>