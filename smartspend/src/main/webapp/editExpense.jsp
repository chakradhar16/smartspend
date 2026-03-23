<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>
<%
    int expenseId = Integer.parseInt(request.getParameter("expense_id"));
    int userId = (int) session.getAttribute("user_id");

    String amount = "", description = "", category = "", date = "";

    try {
        Class.forName("oracle.jdbc.OracleDriver");
        Connection con = DriverManager.getConnection(
            "jdbc:oracle:thin:@localhost:1521:XE", "system", "13112002"
        );

        PreparedStatement ps = con.prepareStatement(
            "SELECT amount, description, category, expense_date FROM expense WHERE expense_id=? AND user_id=?"
        );
        ps.setInt(1, expenseId);
        ps.setInt(2, userId);
        ResultSet rs = ps.executeQuery();

        if (rs.next()) {
            amount = rs.getString(1);
            description = rs.getString(2);
            category = rs.getString(3);
            date = rs.getString(4).substring(0, 10);
        }

        con.close();
    } catch (Exception e) { e.printStackTrace(); }
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Edit Expense</title>

<!-- Bootstrap CSS -->
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">

<style>
    body {
        background: linear-gradient(135deg, #2e3192, #1bffff);
        font-family: 'Poppins', sans-serif;
        min-height: 100vh;
        display: flex;
        justify-content: center;
        align-items: center;
        color: #333;
    }
    
    .edit-container {
        background: #fff;
        padding: 30px;
        border-radius: 15px;
        width: 450px;
        box-shadow: 0 8px 18px rgba(0,0,0,0.15);
    }
    
    .btn-custom {
        background-color: #2e3192;
        color: white;
        border-radius: 8px;
    }
    
    .btn-custom:hover {
        background-color: #1bffff;
        color: #000;
        font-weight: 600;
    }

    .btn-back {
        background-color: #ddd;
    }
</style>
</head>
<body>

<div class="edit-container">
    <h3 class="text-center fw-bold text-primary mb-3">Edit Expense</h3>
    
      <form action="editExpense" method="post">
        <input type="hidden" name="expense_id" value="<%=expenseId%>">

        <label class="form-label">Amount</label>
        <input type="number" class="form-control mb-3" step="0.01" name="amount" value="<%=amount%>" required>

        <label class="form-label">Description</label>
        <input type="text" class="form-control mb-3" name="description" value="<%=description%>" required>

        <label class="form-label">Category</label>
        <input type="text" class="form-control mb-3" name="category" value="<%=category%>" required>

        <label class="form-label">Date</label>
        <input type="date" class="form-control mb-3" name="date" value="<%=date%>" required>

        <div class="d-flex justify-content-between mt-4">
            <a href="dashboard.jsp" class="btn btn-secondary btn-back">Back</a>
            <button type="submit" class="btn btn-custom">Update Expense</button>
        </div>
    </form>
</div>

<!-- Bootstrap JS -->
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>

</body>
</html>
