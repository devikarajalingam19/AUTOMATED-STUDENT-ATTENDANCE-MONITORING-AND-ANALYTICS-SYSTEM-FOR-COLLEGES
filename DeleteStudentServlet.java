import com.connection.DbConnection;
import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/DeleteStudentServlet")
public class DeleteStudentServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String studentId = request.getParameter("id");

        if (studentId != null) {
            Connection conn = null;
            PreparedStatement pst1 = null;
            PreparedStatement pst2 = null;
            try {
                conn = DbConnection.getConnection();
                conn.setAutoCommit(false); // Start transaction

                // Step 1: Delete attendance records first
                String deleteAttendanceSQL = "DELETE FROM attendance WHERE student_id=?";
                pst1 = conn.prepareStatement(deleteAttendanceSQL);
                pst1.setInt(1, Integer.parseInt(studentId));
                pst1.executeUpdate();

                // Step 2: Delete student record
                String deleteStudentSQL = "DELETE FROM students WHERE id=?";
                pst2 = conn.prepareStatement(deleteStudentSQL);
                pst2.setInt(1, Integer.parseInt(studentId));
                pst2.executeUpdate();

                conn.commit(); // Commit transaction
                response.sendRedirect("students.jsp?msg=deleted");
            } catch (Exception e) {
                if (conn != null) try { conn.rollback(); } catch (Exception ex) { ex.printStackTrace(); }
                e.printStackTrace();
                response.sendRedirect("students.jsp?msg=error");
            } finally {
                try {
                    if (pst1 != null) pst1.close();
                    if (pst2 != null) pst2.close();
                    if (conn != null) conn.close();
                } catch (Exception e) { e.printStackTrace(); }
            }
        } else {
            response.sendRedirect("students.jsp?msg=invalid");
        }
    }
}
