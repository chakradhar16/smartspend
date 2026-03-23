package p1;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import jakarta.mail.*;
import jakarta.mail.internet.*;
import java.io.IOException;
import java.util.Properties;
import java.util.Random;

@WebServlet("/otpgenerator")
public class OtpGenerator extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession();
        String email = (String) session.getAttribute("email");

        // Generate 6-digit OTP
        String otp = String.valueOf(new Random().nextInt(900000) + 100000);

        // Configure mail properties
        Properties props = new Properties();
        props.put("mail.smtp.host", "smtp.gmail.com");
        props.put("mail.smtp.socketFactory.port", "465");
        props.put("mail.smtp.socketFactory.class", "javax.net.ssl.SSLSocketFactory");
        props.put("mail.smtp.auth", "true");
        props.put("mail.smtp.port", "465");

        // Create a mail session with authentication
        Session mailSession = Session.getInstance(props, new Authenticator() {
            protected PasswordAuthentication getPasswordAuthentication() {
                return new PasswordAuthentication("mytv6970@gmail.com", "jskfssdukjczjhxe");
            }
        });

        try {
            // Create the email message
            MimeMessage message = new MimeMessage(mailSession);
            message.setFrom(new InternetAddress("mytv6970@gmail.com"));
            message.addRecipient(Message.RecipientType.TO, new InternetAddress(email));
            message.setSubject(otp + " is your password reset code");
            message.setText(
                "Hi,\n\nWe received your request to reset your password.\n" +
                "Enter this code to continue:\n\n" + otp +
                "\n\nIf you didn’t request this, you can safely ignore this email.\n\nRegards,\nSmart Expense Team"
            );

            // Send the email
            Transport.send(message);

        } catch (MessagingException e) {
            throw new RuntimeException("Error sending OTP email: " + e.getMessage(), e);
        }

        // Store OTP in session
        session.setAttribute("otp", otp);

        // Forward to EnterOtp.jsp
        RequestDispatcher rd = request.getRequestDispatcher("EnterOtp.jsp");
        rd.forward(request, response);
    }
}
