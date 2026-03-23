package p1;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.io.PrintWriter;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.SQLException;

@WebServlet("/registerservlet")
public class RegisterServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        // Retrieve form parameters
        String uname = request.getParameter("uname");
        String email = request.getParameter("email");
        String password = request.getParameter("pwd");
        String confirmPassword = request.getParameter("cnmpwd");

        response.setContentType("text/html");
        PrintWriter out = response.getWriter();

        // Password validation
        if (!password.equals(confirmPassword)) {
            out.println("<h3 style='color:red;'>Passwords do not match. Please try again.</h3>");
            RequestDispatcher rd = request.getRequestDispatcher("Register.html");
            rd.include(request, response);
            return;
        }

        Connection con = null;
        PreparedStatement stmt = null;

        try {
        	Class.forName("oracle.jdbc.OracleDriver");
    		con=DriverManager.getConnection("jdbc:oracle:thin:@localhost:1521:XE","system","13112002");
    		
            // Insert query
            String sql = "INSERT INTO users (name, email, password) VALUES (?, ?, ?)";
            stmt = con.prepareStatement(sql);
            stmt.setString(1, uname);
            stmt.setString(2, email);
            stmt.setString(3, password);

            int rows = stmt.executeUpdate();

            if (rows > 0) {
                out.println("<script>alert('Registration Successful!');</script>");
                RequestDispatcher rd = request.getRequestDispatcher("Login.html");
                rd.include(request, response);
            } else {
                out.println("<script>alert('Registration Failed! Try again.');</script>");
                RequestDispatcher rd = request.getRequestDispatcher("Register.html");
                rd.include(request, response);
            }

        } catch (SQLException e) {
            e.printStackTrace();
            out.println("<h3 style='color:red;'>Database Error: " + e.getMessage() + "</h3>");
        } catch (ClassNotFoundException e) {
            e.printStackTrace();
            out.println("<h3 style='color:red;'>JDBC Driver not found.</h3>");
        } finally {
            // Close resources properly
            try {
                if (stmt != null) stmt.close();
                if (con != null) con.close();
            } catch (SQLException e) {
                e.printStackTrace();
            }
        }
    }
}
