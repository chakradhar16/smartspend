<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.util.*, java.sql.*, java.time.*, java.time.format.*" %>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Expense Receipt | Smart Spend</title>

    <!-- Bootstrap CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">

    <style>
        body {
            font-family: 'Courier New', monospace;
            margin: 24px;
            background: #f8f9fa;
        }
        .container {
            max-width: 750px;
            margin: 0 auto;
            background: #fff;
            padding: 30px;
            border-radius: 10px;
            box-shadow: 0 4px 15px rgba(0,0,0,0.2);
        }
        h2, h4 { text-align: center; margin-bottom: 20px; }
        .info { margin-bottom: 20px; font-size: 15px; }
        .info p { margin: 3px 0; }
        .table { width: 100%; margin-bottom: 20px; border-collapse: collapse; }
        .table th, .table td {
            border: 1px solid #000;
            padding: 8px;
            text-align: center;
        }
        .table th {
            background-color: #343a40;
            color: #fff;
        }
        .no-expense {
            text-align: center;
            padding: 20px;
            font-weight: bold;
        }
        .summary {
            margin-top: 10px;
            font-size: 16px;
            font-weight: bold;
            text-align: right;
        }
        @media print {
            body { background: #fff; }
            .container { box-shadow: none; margin: 0; border-radius: 0; }
            .btn { display: none; }
        }
    </style>
</head>

<body>
<div class="container">
    <h2>Smart Spend</h2>
    <h4>Expense Receipt</h4>

<%
    // Check if user is logged in
    Integer userId = (Integer) session.getAttribute("user_id");
    if (userId == null) {
        response.sendRedirect("login.jsp");
        return;
    }

    String userName = "";
    String userEmail = "";
    List<Map<String, Object>> expenses = new ArrayList<>();
    double totalAmount = 0;

    // Date formatter for receipt generation
    DateTimeFormatter dtf = DateTimeFormatter.ofPattern("dd MMM yyyy, hh:mm a");
    LocalDateTime now = LocalDateTime.now();

    try {
        Class.forName("oracle.jdbc.OracleDriver");
        try (Connection con = DriverManager.getConnection(
                "jdbc:oracle:thin:@localhost:1521:XE", "system", "13112002")) {

            // Fetch user info
            String userQuery = "SELECT name, email FROM users WHERE user_id=?";
            try (PreparedStatement userStmt = con.prepareStatement(userQuery)) {
                userStmt.setInt(1, userId);
                try (ResultSet userRs = userStmt.executeQuery()) {
                    if (userRs.next()) {
                        userName = userRs.getString("name");
                        userEmail = userRs.getString("email");
                    }
                }
            }

            // Fetch user expenses
            String expenseQuery = "SELECT expense_id, expense_date, category, description, amount FROM expense WHERE user_id=? ORDER BY expense_date DESC";
            try (PreparedStatement ps = con.prepareStatement(expenseQuery)) {
                ps.setInt(1, userId);
                try (ResultSet rs = ps.executeQuery()) {
                    while (rs.next()) {
                        Map<String, Object> e = new HashMap<>();
                        e.put("expenseId", rs.getInt("expense_id"));
                        e.put("amount", rs.getDouble("amount"));
                        e.put("category", rs.getString("category"));
                        e.put("description", rs.getString("description"));
                        e.put("expenseDate", rs.getDate("expense_date"));
                        totalAmount += rs.getDouble("amount");
                        expenses.add(e);
                    }
                }
            }
        }
    } catch (Exception e) {
        e.printStackTrace();
    }
%>

<div class="info">
    <p><strong>Name:</strong> <%= userName %></p>
    <p><strong>Email:</strong> <%= userEmail %></p>
    <p><strong>Receipt Generated:</strong> <%= now.format(dtf) %></p>
</div>

<%
    if (expenses.isEmpty()) {
%>
    <div class="no-expense">No expenses found.</div>
<%
    } else {
%>
    <table class="table">
        <thead>
            <tr>
                <th>ID</th>
                <th>Amount (₹)</th>
                <th>Category</th>
                <th>Description</th>
                <th>Date</th>
            </tr>
        </thead>
        <tbody>
<%
        for (Map<String, Object> e : expenses) {
%>
            <tr>
                <td><%= e.get("expenseId") %></td>
                <td>&#8377; <%= String.format("%.2f", e.get("amount")) %></td>
                <td><%= e.get("category") %></td>
                <td><%= e.get("description") == null ? "-" : e.get("description") %></td>
                <td><%= e.get("expenseDate") == null ? "-" : e.get("expenseDate") %></td>
            </tr>
<%
        }
%>
        </tbody>
    </table>

    <div class="summary">
        <p>Total Transactions: <%= expenses.size() %></p>
        <p>Total Amount: &#8377; <%= String.format("%.2f", totalAmount) %></p>
    </div>
<%
    }
%>
</div>

<div class="container text-center mt-3">
    <button class="btn btn-primary" onclick="window.print();">Print Receipt / Save as PDF</button>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
