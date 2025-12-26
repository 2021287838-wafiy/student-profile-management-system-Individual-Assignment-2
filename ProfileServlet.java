package controller;

import model.ProfileBean;
import java.io.IOException;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/ProfileServlet")
public class ProfileServlet extends HttpServlet {



    private final String DB_URL = "jdbc:mysql://localhost:3306/student_profiles";
    private final String DB_USER = "root";
    private final String DB_PASS = "";

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String studentId = request.getParameter("studentId");
        String name = request.getParameter("name");
        String career = request.getParameter("career");
        String interest = request.getParameter("interest");
        String program = request.getParameter("program");
        String email = request.getParameter("email");

        ProfileBean profile = new ProfileBean();
        profile.setStudentId(studentId);
        profile.setName(name);
        profile.setCareer(career);
        profile.setInterest(interest);
        profile.setProgram(program);
        profile.setEmail(email);

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection conn = DriverManager.getConnection(DB_URL, DB_USER, DB_PASS);

            String sql = "INSERT INTO profiles (student_id, name, career, interest, program, email) "
                       + "VALUES (?, ?, ?, ?, ?, ?)";

            PreparedStatement ps = conn.prepareStatement(sql);
            ps.setString(1, studentId);
            ps.setString(2, name);
            ps.setString(3, career);
            ps.setString(4, interest);
            ps.setString(5, program);
            ps.setString(6, email);

            ps.executeUpdate();
            conn.close();

        } catch (Exception e) {
            e.printStackTrace();
        }

        request.setAttribute("profile", profile);
        RequestDispatcher rd = request.getRequestDispatcher("profile.jsp");
        rd.forward(request, response);
    }
}
