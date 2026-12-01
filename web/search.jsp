<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.sql.*"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Search Profiles</title>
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
                <a class="nav-link active" href="search.jsp">Search Profiles</a>
            </div>
        </div>
    </nav>

    <div class="container pb-5">
        <div class="card card-custom mx-auto mb-4" style="max-width: 850px;">
            <div class="card-body p-4">
                <span class="text-uppercase small fw-bold" style="color: var(--soft-blue-dark); letter-spacing: 0.08em;">Lookup</span>
                <h4 class="page-title mb-3">Search Student Profiles</h4>
                <form action="search.jsp" method="GET" class="row g-2">
                    <% String keyword = request.getParameter("keyword"); %>
                    <div class="col-md-9">
                        <input type="text" name="keyword" class="form-control" 
                               placeholder="Search by Student ID or Full Name..." 
                               value="<%= (keyword != null) ? keyword : "" %>" required>
                    </div>
                    <div class="col-md-3 d-grid">
                        <button type="submit" class="btn btn-soft-blue">Search</button>
                    </div>
                </form>
            </div>
        </div>

        <%
            if (keyword != null && !keyword.trim().isEmpty()) {
                Connection conn = null;
                PreparedStatement stmt = null;
                ResultSet rs = null;

                try {
                    Class.forName("org.apache.derby.jdbc.ClientDriver");
                    conn = DriverManager.getConnection("jdbc:derby://localhost:1527/StudentProfilesDB", "app", "app");

                    String sql = "SELECT * FROM Profile WHERE LOWER(studentID) LIKE ? OR LOWER(name) LIKE ?";
                    stmt = conn.prepareStatement(sql);
                    String pattern = "%" + keyword.trim().toLowerCase() + "%";
                    stmt.setString(1, pattern);
                    stmt.setString(2, pattern);

                    rs = stmt.executeQuery();
        %>
        <div class="card card-custom mx-auto" style="max-width: 850px;">
            <div class="card-header-custom">
                <h5 class="mb-0">Results for "<%= keyword %>"</h5>
            </div>
            <div class="table-responsive">
                <table class="table table-custom align-middle mb-0">
                    <thead>
                        <tr>
                            <th>Student</th>
                            <th>Programme</th>
                            <th>Contact</th>
                            <th>Hobbies</th>
                            <th class="text-end">Actions</th>
                        </tr>
                    </thead>
                    <tbody>
                        <%
                            boolean found = false;
                            while (rs.next()) {
                                found = true;
                                String id = rs.getString("studentID");
                                String name = rs.getString("name");
                                String initial = (name != null && !name.isEmpty()) ? name.substring(0, 1).toUpperCase() : "?";
                        %>
                        <tr>
                            <td>
                                <div class="d-flex align-items-center gap-3">
                                    <div class="avatar-circle"><%= initial %></div>
                                    <div>
                                        <div class="fw-bold"><%= name %></div>
                                        <div class="small" style="color: var(--chocolate-muted);">ID: <%= id %></div>
                                    </div>
                                </div>
                            </td>
                            <td><span class="badge-programme"><%= rs.getString("programme") %></span></td>
                            <td>
                                <div class="small fw-medium"><%= rs.getString("email") %></div>
                                <div class="small" style="color: var(--chocolate-muted);"><%= rs.getString("phoneNumber") != null ? rs.getString("phoneNumber") : "-" %></div>
                            </td>
                            <td class="small"><%= rs.getString("hobbies") != null ? rs.getString("hobbies") : "-" %></td>
                            <td class="text-end text-nowrap">
                                <a href="update.jsp?studentID=<%= id %>" class="btn btn-sm btn-outline-chocolate me-1">Edit</a>
                                <a href="delete.jsp?studentID=<%= id %>" class="btn btn-sm btn-chocolate">Delete</a>
                            </td>
                        </tr>
                        <%
                            }
                            if (!found) {
                        %>
                        <tr>
                            <td colspan="5" class="text-center py-4" style="color: var(--chocolate-muted);">
                                No matching profiles found for "<%= keyword %>".
                            </td>
                        </tr>
                        <%
                            }
                        %>
                    </tbody>
                </table>
            </div>
        </div>
        <%
                } catch (Exception e) {
                    out.println("<div class='alert-cream-warning mx-auto' style='max-width: 850px;'>Error: " + e.getMessage() + "</div>");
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