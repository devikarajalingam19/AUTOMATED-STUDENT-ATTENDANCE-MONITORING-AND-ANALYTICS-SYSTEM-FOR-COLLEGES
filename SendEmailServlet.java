import java.io.IOException;
import java.io.PrintWriter;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.Properties;
import javax.mail.*;
import javax.mail.internet.*;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import com.connection.DbConnection;
//import java.net.Authenticator;

@WebServlet("/SendEmailServlet")
public class SendEmailServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        PrintWriter out = response.getWriter();
        response.setContentType("text/plain");

        try {
            // Step 1: Database Connection
            Connection conn = DbConnection.getConnection();
            if (conn == null) {
                throw new RuntimeException("Database connection failed!");
            }

            // Step 2: Fetch Absent Students and Their Emails
            String sql = "SELECT s.name, s.parent_email FROM attendance a JOIN students s ON a.student_id = s.id WHERE a.status = 'Absent'";
            PreparedStatement pst = conn.prepareStatement(sql);
            ResultSet rs = pst.executeQuery();

            boolean hasAbsentStudents = false;
            String subject = "Attendance Notification: Absent Status";
            String messageBody = "Dear Student,\n\nYou were marked absent today. Please contact your teacher if this was a mistake.\n\nRegards,\nSchool Administration";

            // Step 3: Email Configuration
            final String senderEmail = "swereshsin2001@gmail.com"; // Change this
            final String senderPassword = "alrc wydu ahpi lnjq"; // Change this (Use App Password if using Gmail)

            Properties props = new Properties();
            props.put("mail.smtp.auth", "true");
            props.put("mail.smtp.starttls.enable", "true");
            props.put("mail.smtp.host", "smtp.gmail.com"); // SMTP Server (Gmail)
            props.put("mail.smtp.port", "587");

            Session session = Session.getInstance(props, new Authenticator() {
              
                protected PasswordAuthentication getPasswordAuthentication() {
                    return new PasswordAuthentication(senderEmail, senderPassword);
                }
            });

            // Step 4: Send Emails to Absent Students
            while (rs.next()) {
                hasAbsentStudents = true;
                String recipientEmail = rs.getString("parent_email");
                String studentName = rs.getString("name");

                try {
                    Message message = new MimeMessage(session);
                    message.setFrom(new InternetAddress(senderEmail));
                    message.setRecipients(Message.RecipientType.TO, InternetAddress.parse(recipientEmail));
                    message.setSubject(subject);
                    message.setText("Dear " + studentName + ",\n\n" + messageBody);

                    Transport.send(message);
                } catch (MessagingException e) {
                    e.printStackTrace();
                    out.print("Error sending email to: " + recipientEmail);
                }
            }

            conn.close();

            if (hasAbsentStudents) {
                out.print("Emails sent successfully to all absent students!");
            } else {
                out.print("No absent students found.");
            }

        } catch (Exception e) {
            e.printStackTrace();
            out.print("Error: exception" + e.getMessage());
        }
    }
}
