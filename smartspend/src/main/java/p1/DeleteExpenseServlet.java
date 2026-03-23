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

@WebServlet("/DeleteExpenseServlet")
public class DeleteExpenseServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    // Handle GET requests
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("user_id") == null) {
            response.sendRedirect("login.html");
            return;
        }

        int userId = (int) session.getAttribute("user_id");
        String expenseIdStr = request.getParameter("expense_id");

        if (expenseIdStr == null) {
            response.getWriter().println("Expense ID missing!");
            return;
        }

        try {
            int expenseId = Integer.parseInt(expenseIdStr);

            Class.forName("oracle.jdbc.OracleDriver");
            Connection con = DriverManager.getConnection(
                    "jdbc:oracle:thin:@localhost:1521:XE", "system", "13112002");

            String sql = "DELETE FROM expense WHERE expense_id=? AND user_id=?";
            PreparedStatement pst = con.prepareStatement(sql);
            pst.setInt(1, expenseId);
            pst.setInt(2, userId);

            int rows = pst.executeUpdate();
            con.close();

            if (rows > 0) {
                response.sendRedirect("dashboard.jsp");
            } else {
                response.getWriter().println("Expense not found or not authorized.");
            }

        } catch (NumberFormatException e) {
            response.getWriter().println("Invalid Expense ID!");
        } catch (Exception e) {
            e.printStackTrace();
            response.getWriter().println("Error: " + e.getMessage());
        }
    }

    // Optional: forward POST to GET if form submission is used
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        doGet(request, response);
    }
}
