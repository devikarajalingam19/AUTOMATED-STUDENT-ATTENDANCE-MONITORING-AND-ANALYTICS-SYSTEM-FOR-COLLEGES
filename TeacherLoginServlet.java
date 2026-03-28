import com.connection.DbConnection;
import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

// Mapping this servlet to "TeacherLoginServlet"
@WebServlet("/TeacherLoginServlet")
public class TeacherLoginServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String email = request.getParameter("email");
        String password = request.getParameter("password");
        
                System.out.println("TeacherLoginServlet.doPost()" + password);
        System.out.println("TeacherLoginServlet.doPost()" + email);

        try {
            Connection conn = DbConnection.getConnection();
            String sql = "SELECT * FROM teachers WHERE email = ? AND password = ?";
            PreparedStatement pst = conn.prepareStatement(sql);
            pst.setString(1, email);
            pst.setString(2, password);

            ResultSet rs = pst.executeQuery();

            if (rs.next()) {
                // Login successful, create a session
                HttpSession session = request.getSession();
                session.setAttribute("teacherName", rs.getString("name"));
                session.setAttribute("teacherEmail", email);

                // Redirect to teacher dashboard
                response.sendRedirect("teacher-dashboard.jsp");
            } else {
                // Redirect back to login page with error message
                response.sendRedirect("teacher-login.jsp?error=1");
            }

            conn.close();
        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}
