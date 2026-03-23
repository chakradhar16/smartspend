package p1;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;
import java.io.PrintWriter;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;

@WebServlet("/addexpenseservlet")
public class AddExpenseServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        response.setContentType("text/html");
        PrintWriter out = response.getWriter();

        String amountStr = request.getParameter("amount");
        String desc = request.getParameter("description");
        String category = request.getParameter("category");
        String dateStr = request.getParameter("expense_date"); // must match form name

        double amount = Double.parseDouble(amountStr);

        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("user_id") == null) {
            response.sendRedirect("login.html");
            return;
        }

        int userId = (int) session.getAttribute("user_id");

        try {
            Class.forName("oracle.jdbc.OracleDriver");
            Connection con = DriverManager.getConnection(
                    "jdbc:oracle:thin:@localhost:1521:XE", "system", "13112002");

            String sql = "INSERT INTO expense (expense_id, user_id, amount, description, category, expense_date) "
                       + "VALUES (expense_seq.NEXTVAL, ?, ?, ?, ?, ?)";

            PreparedStatement pst = con.prepareStatement(sql);
            pst.setInt(1, userId);
            pst.setDouble(2, amount);
            pst.setString(3, desc);
            pst.setString(4, category);

            // Handle date conversion safely
            java.sql.Date expenseDate;
            if (dateStr == null || dateStr.trim().isEmpty()) {
                expenseDate = new java.sql.Date(System.currentTimeMillis()); // default to today
            } else {
                expenseDate = java.sql.Date.valueOf(dateStr); // converts "yyyy-MM-dd" to SQL date
            }
            pst.setDate(5, expenseDate);

            int n = pst.executeUpdate();

            if (n == 1) {
                response.sendRedirect("dashboard.jsp");
            } else {
                out.println("<h3>Technical error occurred.</h3>");
            }

            con.close();

        } catch (Exception e) {
            e.printStackTrace();
            out.println("<h3>Error: " + e.getMessage() + "</h3>");
        }
    }
}
