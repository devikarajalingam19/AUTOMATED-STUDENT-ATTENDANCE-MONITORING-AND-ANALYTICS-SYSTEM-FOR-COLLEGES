import com.connection.DbConnection;
import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/AddStudentServlet")
public class AddStudentServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String name = request.getParameter("name");
        int rollNo = Integer.parseInt(request.getParameter("rollNo"));
        String className = request.getParameter("className");
        String parent_email = request.getParameter("parentemail");

        Connection conn = null;
        PreparedStatement pst = null;

        try {
            conn = DbConnection.getConnection();
            String sql = "INSERT INTO students (name, roll_no, class_name, parent_email) VALUES (?, ?, ?, ?)";
            pst = conn.prepareStatement(sql);
            pst.setString(1, name);
            pst.setInt(2, rollNo);
            pst.setString(3, className);
            pst.setString(4, parent_email);

            int result = pst.executeUpdate();
            if (result > 0) {
                response.sendRedirect("add-student.jsp?success=true");
            } else {
                response.sendRedirect("add-student.jsp?error=true");
            }
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("add-student.jsp?error=true");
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
