import com.connection.DbConnection;
import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.util.Enumeration;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/TakeAttendanceServlet")
public class TakeAttendanceServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        Connection conn = null;
        PreparedStatement pst = null;

        try {
            conn = DbConnection.getConnection();
            String sql = "INSERT INTO attendance (student_id, status, date) VALUES (?, ?, CURDATE())";
            pst = conn.prepareStatement(sql);

            Enumeration<String> paramNames = request.getParameterNames();
            while (paramNames.hasMoreElements()) {
                String paramName = paramNames.nextElement();
                if (paramName.startsWith("attendance_")) {
                    int studentId = Integer.parseInt(paramName.substring(11)); // Extract ID
                    String status = request.getParameter(paramName);

                    pst.setInt(1, studentId);
                    pst.setString(2, status);
                    pst.executeUpdate();
                }
            }

            response.sendRedirect("students.jsp"); // Redirect to student list after submission

        } catch (Exception e) {
            e.printStackTrace();
        } finally {
            try {
                if (pst != null) pst.close();
                if (conn != null) conn.close();
            } catch (Exception e) {
                e.printStackTrace();
            }
        }
    }
}
