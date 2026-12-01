<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.sql.*"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Delete Profile</title>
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
            String studentID = request.getParameter("studentID");
            String confirm = request.getParameter("confirm");

            Connection conn = null;
            PreparedStatement deleteStmt = null;
            PreparedStatement selectStmt = null;
            ResultSet rs = null;

            try {
                Class.forName("org.apache.derby.jdbc.ClientDriver");
                conn = DriverManager.getConnection("jdbc:derby://localhost:1527/StudentProfilesDB", "app", "app");

                if ("yes".equals(confirm) && studentID != null) {
                    String deleteSql = "DELETE FROM Profile WHERE studentID = ?";
                    deleteStmt = conn.prepareStatement(deleteSql);
                    deleteStmt.setString(1, studentID);
                    deleteStmt.executeUpdate();

                    response.sendRedirect("ProfileServlet");
                    return;
                }

                String selectSql = "SELECT * FROM Profile WHERE studentID = ?";
                selectStmt = conn.prepareStatement(selectSql);
                selectStmt.setString(1, studentID);
                rs = selectStmt.executeQuery();

                if (rs.next()) {
        %>
        <div class="card card-custom mx-auto" style="max-width: 520px;">
            <div class="card-header-custom" style="background: linear-gradient(135deg, #FDF2EE 0%, #FAF6F0 100%);">
                <span class="text-uppercase small fw-bold" style="color: #B44C3E; letter-spacing: 0.08em;">Confirm Action</span>
                <h4 class="mt-1">Delete Student Profile</h4>
            </div>
            <div class="card-body p-4">
                <p class="small mb-3" style="color: var(--chocolate-muted);">
                    This action cannot be undone. The following student record will be permanently removed:
                </p>

                <div class="detail-box mb-4">
                    <div class="mb-2">
                        <span class="detail-label">Student ID</span>
                        <div class="fw-bold"><%= rs.getString("studentID") %></div>
                    </div>
                    <div class="mb-2">
                        <span class="detail-label">Full Name</span>
                        <div class="fw-semibold"><%= rs.getString("name") %></div>
                    </div>
                    <div>
                        <span class="detail-label">Programme</span>
                        <div class="small"><%= rs.getString("programme") %></div>
                    </div>
                </div>

                <form action="delete.jsp" method="POST" class="d-flex justify-content-between align-items-center">
                    <input type="hidden" name="studentID" value="<%= rs.getString("studentID") %>">
                    <input type="hidden" name="confirm" value="yes">
                    <a href="ProfileServlet" class="btn btn-outline-chocolate">Cancel</a>
                    <button type="submit" class="btn btn-chocolate">Yes, Delete Profile</button>
                </form>
            </div>
        </div>
        <%
                } else {
                    out.println("<div class='alert-cream-warning mx-auto' style='max-width: 520px;'>Profile not found. <a href='ProfileServlet' class='fw-bold' style='color: var(--chocolate);'>Back to list</a></div>");
                }
            } catch (Exception e) {
                out.println("<div class='alert-cream-warning mx-auto' style='max-width: 520px;'>Error: " + e.getMessage() + "</div>");
            } finally {
                if (rs != null) try { rs.close(); } catch (SQLException ignore) {}
                if (selectStmt != null) try { selectStmt.close(); } catch (SQLException ignore) {}
                if (deleteStmt != null) try { deleteStmt.close(); } catch (SQLException ignore) {}
                if (conn != null) try { conn.close(); } catch (SQLException ignore) {}
            }
        %>
    </div>
</body>
</html>