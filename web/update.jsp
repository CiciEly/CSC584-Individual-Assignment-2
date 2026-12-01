<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.sql.*"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Update Profile</title>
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
            request.setCharacterEncoding("UTF-8");
            String studentID = request.getParameter("studentID");
            String message = null;

            Connection conn = null;
            PreparedStatement updateStmt = null;
            PreparedStatement selectStmt = null;
            ResultSet rs = null;

            try {
                Class.forName("org.apache.derby.jdbc.ClientDriver");
                conn = DriverManager.getConnection("jdbc:derby://localhost:1527/StudentProfilesDB", "app", "app");

                if ("POST".equalsIgnoreCase(request.getMethod()) && studentID != null) {
                    String updateSql = "UPDATE Profile SET name=?, programme=?, phoneNumber=?, email=?, hobbies=?, introduction=? WHERE studentID=?";
                    updateStmt = conn.prepareStatement(updateSql);
                    updateStmt.setString(1, request.getParameter("name"));
                    updateStmt.setString(2, request.getParameter("programme"));
                    updateStmt.setString(3, request.getParameter("phoneNumber"));
                    updateStmt.setString(4, request.getParameter("email"));
                    updateStmt.setString(5, request.getParameter("hobbies"));
                    updateStmt.setString(6, request.getParameter("introduction"));
                    updateStmt.setString(7, studentID);

                    int rows = updateStmt.executeUpdate();
                    if (rows > 0) {
                        message = "Profile updated successfully!";
                    }
                }

                String selectSql = "SELECT * FROM Profile WHERE studentID = ?";
                selectStmt = conn.prepareStatement(selectSql);
                selectStmt.setString(1, studentID);
                rs = selectStmt.executeQuery();

                if (rs.next()) {
                    String phoneVal = rs.getString("phoneNumber") != null ? rs.getString("phoneNumber") : "";
                    String hobbiesVal = rs.getString("hobbies") != null ? rs.getString("hobbies") : "";
                    String introVal = rs.getString("introduction") != null ? rs.getString("introduction") : "";
        %>
        <div class="card card-custom mx-auto" style="max-width: 680px;">
            <div class="card-header-custom">
                <span class="text-uppercase small fw-bold" style="color: var(--soft-blue-dark); letter-spacing: 0.08em;">Edit Record</span>
                <h4 class="mt-1">Update Profile: <%= studentID %></h4>
            </div>
            <div class="card-body p-4 p-md-5">
                <% if (message != null) { %>
                    <div class="alert-cream-success mb-4"><strong>Updated!</strong> <%= message %></div>
                <% } %>

                <form action="update.jsp" method="POST">
                    <input type="hidden" name="studentID" value="<%= rs.getString("studentID") %>">

                    <div class="row g-3 mb-3">
                        <div class="col-md-5">
                            <label class="form-label">Student ID (Locked)</label>
                            <input type="text" class="form-control" value="<%= rs.getString("studentID") %>" disabled>
                        </div>
                        <div class="col-md-7">
                            <label class="form-label">Full Name</label>
                            <input type="text" name="name" class="form-control" value="<%= rs.getString("name") %>" required maxlength="100">
                        </div>
                    </div>

                    <div class="mb-3">
                        <label class="form-label">Programme</label>
                        <input type="text" name="programme" class="form-control" value="<%= rs.getString("programme") %>" required maxlength="100">
                    </div>

                    <div class="row g-3 mb-3">
                        <div class="col-md-6">
                            <label class="form-label">Phone Number</label>
                            <input type="text" name="phoneNumber" class="form-control" value="<%= phoneVal %>" required maxlength="15">
                        </div>
                        <div class="col-md-6">
                            <label class="form-label">Email Address</label>
                            <input type="email" name="email" class="form-control" value="<%= rs.getString("email") %>" required maxlength="100">
                        </div>
                    </div>

                    <div class="mb-3">
                        <label class="form-label">Hobbies</label>
                        <input type="text" name="hobbies" class="form-control" value="<%= hobbiesVal %>" required maxlength="255">
                    </div>

                    <div class="mb-4">
                        <label class="form-label">Self Introduction</label>
                        <textarea name="introduction" class="form-control" rows="3" required maxlength="500"><%= introVal %></textarea>
                    </div>

                    <div class="d-flex justify-content-between align-items-center pt-2">
                        <a href="ProfileServlet" class="btn btn-outline-chocolate">Back to Profiles</a>
                        <button type="submit" class="btn btn-soft-blue px-4">Save Changes</button>
                    </div>
                </form>
            </div>
        </div>
        <%
                } else {
                    out.println("<div class='alert-cream-warning mx-auto' style='max-width: 650px;'>Profile not found.</div>");
                }
            } catch (Exception e) {
                out.println("<div class='alert-cream-warning mx-auto' style='max-width: 650px;'>Error: " + e.getMessage() + "</div>");
            } finally {
                if (rs != null) try { rs.close(); } catch (SQLException ignore) {}
                if (selectStmt != null) try { selectStmt.close(); } catch (SQLException ignore) {}
                if (updateStmt != null) try { updateStmt.close(); } catch (SQLException ignore) {}
                if (conn != null) try { conn.close(); } catch (SQLException ignore) {}
            }
        %>
    </div>
</body>
</html>