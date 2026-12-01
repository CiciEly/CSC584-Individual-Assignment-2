package Profile.bean;

import java.io.IOException;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLIntegrityConstraintViolationException;
import java.sql.Statement;
import java.util.ArrayList;
import java.util.List;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

public class ProfileServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");

        ProfileBean profile = new ProfileBean();
        profile.setStudentID(request.getParameter("studentID"));
        profile.setName(request.getParameter("name"));
        profile.setProgramme(request.getParameter("programme"));
        profile.setPhoneNumber(request.getParameter("phoneNumber"));
        profile.setEmail(request.getParameter("email"));
        profile.setHobbies(request.getParameter("hobbies"));
        profile.setIntroduction(request.getParameter("introduction"));

        String sql = "INSERT INTO Profile (studentID, name, programme, phoneNumber, email, hobbies, introduction) "
                   + "VALUES (?, ?, ?, ?, ?, ?, ?)";

        try {
            Class.forName("org.apache.derby.jdbc.ClientDriver");
            try (Connection conn = DriverManager.getConnection("jdbc:derby://localhost:1527/StudentProfilesDB", "app", "app");
                 PreparedStatement stmt = conn.prepareStatement(sql)) {

                stmt.setString(1, profile.getStudentID());
                stmt.setString(2, profile.getName());
                stmt.setString(3, profile.getProgramme());
                stmt.setString(4, profile.getPhoneNumber());
                stmt.setString(5, profile.getEmail());
                stmt.setString(6, profile.getHobbies());
                stmt.setString(7, profile.getIntroduction());

                stmt.executeUpdate();
            }

            request.setAttribute("profile", profile);
            request.getRequestDispatcher("profile.jsp").forward(request, response);

        } catch (SQLIntegrityConstraintViolationException e) {
            request.setAttribute("errorMessage", "Student ID '" + profile.getStudentID() + "' already exists! Please use a different Student ID.");
            request.getRequestDispatcher("profile.jsp").forward(request, response);
        } catch (Exception e) {
            throw new ServletException("Database error during insert: " + e.getMessage(), e);
        }
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        List<ProfileBean> profileList = new ArrayList<>();

        try {
            Class.forName("org.apache.derby.jdbc.ClientDriver");
            try (Connection conn = DriverManager.getConnection("jdbc:derby://localhost:1527/StudentProfilesDB", "app", "app");
                 Statement stmt = conn.createStatement();
                 ResultSet rs = stmt.executeQuery("SELECT * FROM Profile")) {

                while (rs.next()) {
                    ProfileBean p = new ProfileBean(
                        rs.getString("studentID"),
                        rs.getString("name"),
                        rs.getString("programme"),
                        rs.getString("phoneNumber"),
                        rs.getString("email"),
                        rs.getString("hobbies"),
                        rs.getString("introduction")
                    );
                    profileList.add(p);
                }
            }

            request.setAttribute("profileList", profileList);
            request.getRequestDispatcher("viewProfiles.jsp").forward(request, response);

        } catch (Exception e) {
            throw new ServletException("Database error during retrieval: " + e.getMessage(), e);
        }
    }
}