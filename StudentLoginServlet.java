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

@WebServlet("/StudentLoginServlet")
public class StudentLoginServlet extends HttpServlet {
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String rollNo = request.getParameter("roll_no");

        try {
            Connection conn = DbConnection.getConnection();
            String sql = "SELECT id, name FROM students WHERE roll_no = ?";
            PreparedStatement pst = conn.prepareStatement(sql);
            pst.setString(1, rollNo);
            ResultSet rs = pst.executeQuery();
            
            if (rs.next()) {
                HttpSession session = request.getSession();
                session.setAttribute("studentId", rs.getInt("id"));
                session.setAttribute("studentName", rs.getString("name"));
                response.sendRedirect("student-dashboard.jsp");
            } else {
                response.sendRedirect("student-login.jsp?error=Invalid Roll Number");
            }
            conn.close();
        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}