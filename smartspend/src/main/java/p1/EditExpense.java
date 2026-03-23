package p1;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;

@WebServlet("/editExpense")
public class EditExpense extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("user_id") == null) {
            response.sendRedirect("login.html");
            return;
        }

        int userId = (int) session.getAttribute("user_id");
        int expenseId = Integer.parseInt(request.getParameter("expense_id"));
        double amount = Double.parseDouble(request.getParameter("amount"));
        String description = request.getParameter("description");
        String category = request.getParameter("category");
        String date = request.getParameter("date"); 

        try {
            Class.forName("oracle.jdbc.OracleDriver");
            Connection con = DriverManager.getConnection(
                    "jdbc:oracle:thin:@localhost:1521:XE", "system", "13112002");

            String sql = "UPDATE expense SET amount=?, description=?, category=?, expense_date=TO_DATE(?, 'YYYY-MM-DD') " +
                         "WHERE expense_id=? AND user_id=?";

            PreparedStatement pst = con.prepareStatement(sql);
            pst.setDouble(1, amount);
            pst.setString(2, description);
            pst.setString(3, category);
            pst.setString(4, date);
            pst.setInt(5, expenseId);
            pst.setInt(6, userId);

            int rows = pst.executeUpdate();

            if (rows > 0) {
                response.sendRedirect("dashboard.jsp");
            } else {
                response.getWriter().println("Expense update failed or not found.");
            }

            con.close();
        } catch (Exception e) {
            e.printStackTrace();
            response.getWriter().println("Error: " + e.getMessage());
        }
    }
}
