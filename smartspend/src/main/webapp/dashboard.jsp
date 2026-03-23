<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="java.sql.*, java.util.*" %>
<%
    // Prevent caching
    response.setHeader("Cache-Control", "no-cache, no-store, must-revalidate"); // HTTP 1.1
    response.setHeader("Pragma", "no-cache"); // HTTP 1.0
    response.setDateHeader("Expires", 0); // Proxies

    // ✅ Check for session
    HttpSession sess = request.getSession(false);
    if (sess == null || sess.getAttribute("user_id") == null) {
        response.sendRedirect("Home.html");
        return;
    }

    // ✅ Extract user_id to use in queries
    int userId = (int) sess.getAttribute("user_id");
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Dashboard | Smart spend </title>

    <!-- Bootstrap CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">

    <!-- Google Charts -->
    <script type="text/javascript" src="https://www.gstatic.com/charts/loader.js"></script>
    <script>
    window.addEventListener('pageshow', function(event) {
        // event.persisted is true if the page was loaded from bfcache
        if (event.persisted) {
            window.location.reload();
        }
    });
    </script>

    <style>
        body {
            background: linear-gradient(135deg, #2e3192, #1bffff);
            font-family: 'Poppins', sans-serif;
            color: #333;
            min-height: 100vh;
        }
        .navbar { background-color: #2e3192; }
        .navbar-brand, .nav-link { color: white !important; font-weight: 500; }

        .container { margin-top: 40px; }
        .card {
            border: none; border-radius: 15px;
            box-shadow: 0 8px 18px rgba(0,0,0,0.15); transition: 0.3s ease;
        }
        .card:hover { transform: translateY(-4px); }
        .card-title { color: #2e3192; font-weight: 600; }

        #chart_div { width: 100%; height: 400px; }
    </style>
</head>

<body>

<nav class="navbar navbar-expand-lg">
    <div class="container-fluid px-5">
        <a class="navbar-brand" href="#">Smart Spend </a>
        <div class="d-flex" >
            <a href="AddExpense.jsp" class="nav-link">Add Expense</a>&nbsp;&nbsp;&nbsp;
            <a href="viewExpense.jsp" class="nav-link"> View Expenses  </a>&nbsp;&nbsp;&nbsp;
            <a href="LogoutServlet" class="nav-link text-danger">Logout</a>
        </div>
    </div>
</nav>

<div class="container">
    <h2 class="text-center mb-4 fw-bold text-white">Welcome to Your Dashboard</h2>

    <!-- Cards Row -->
    <div class="row g-4">

        <!-- Total Spent -->
        <div class="col-md-4">
            <div class="card text-center p-3">
                <h5 class="card-title">Total Spent</h5>
                <h3 class="fw-bold text-success">₹
                <%
                    double total = 0;
                    try {
                        Class.forName("oracle.jdbc.OracleDriver");
                        Connection con=DriverManager.getConnection("jdbc:oracle:thin:@localhost:1521:XE","system","13112002");
                        PreparedStatement ps = con.prepareStatement("SELECT SUM(amount) FROM expense WHERE user_id=?");
                        ps.setInt(1, userId);
                        ResultSet rs = ps.executeQuery();
                        if(rs.next()) total = rs.getDouble(1);
                        con.close();
                    } catch(Exception e){ e.printStackTrace(); }
                    out.print(String.format("%.2f", total));
                %>
                </h3>
            </div>
        </div>

        <!-- Top Category -->
        <div class="col-md-4">
            <div class="card text-center p-3">
                <h5 class="card-title">Top Category</h5>
                <h4 class="fw-bold text-primary">
                <%
                    String topCat = "N/A";
                    try {
                        Class.forName("oracle.jdbc.OracleDriver");
                        Connection con=DriverManager.getConnection("jdbc:oracle:thin:@localhost:1521:XE","system","13112002");
                        PreparedStatement ps = con.prepareStatement(
                            "SELECT category FROM (SELECT category, SUM(amount) AS total FROM expense WHERE user_id=? GROUP BY category ORDER BY total DESC) WHERE ROWNUM = 1"
                        );
                        ps.setInt(1, userId);
                        ResultSet rs = ps.executeQuery();
                        if(rs.next()) topCat = rs.getString("category");
                        con.close();
                    } catch(Exception e){ e.printStackTrace(); }
                    out.print(topCat);
                %>
                </h4>
            </div>
        </div>

        <!-- Current Month -->
        <div class="col-md-4">
            <div class="card text-center p-3">
                <h5 class="card-title">Current Month</h5>
                <h4 class="fw-bold text-warning">
                <%
                    java.time.LocalDate now = java.time.LocalDate.now();
                    out.print(now.getMonth() + " " + now.getYear());
                %>
                </h4>
            </div>
        </div>
    </div>

    <!-- Chart -->
    <div class="mt-5 card p-4">
        <h5 class="card-title text-center mb-3">Expense Breakdown</h5>
        <div id="chart_div"></div>
    </div>

    <!-- ✅ Manage Expenses Table -->
    <div class="mt-5 card p-4">
        <h5 class="card-title mb-3 text-center">Manage Your Expenses</h5>

        <table class="table table-bordered table-striped text-center">
            <thead class="table-dark">
                <tr>
                    <th>Date</th>
                    <th>Category</th>
                    <th>Description</th>
                    <th>Amount (₹)</th>
                    <th>Edit</th>
                    <th>Delete</th>
                </tr>
            </thead>

            <tbody>
            <%
                try {
                    Class.forName("oracle.jdbc.OracleDriver");
                    Connection con=DriverManager.getConnection("jdbc:oracle:thin:@localhost:1521:XE","system","13112002");
                    PreparedStatement ps = con.prepareStatement("SELECT expense_id, expense_date, category, description, amount FROM expense WHERE user_id=? ORDER BY expense_date DESC");
                    ps.setInt(1, userId);
                    ResultSet rs = ps.executeQuery();

                    while(rs.next()){
            %>
            <tr>
				<td>
    <%
        java.sql.Date sqlDate = rs.getDate("expense_date");
        if (sqlDate != null) {
            java.text.SimpleDateFormat sdf = new java.text.SimpleDateFormat("dd MMM yyyy");
            out.print(sdf.format(sqlDate));
        } else {
            out.print("-");
        }
    %>
</td>
				
                <td><%= rs.getString("category") %></td>
                <td><%= rs.getString("description") %></td>
                <td>₹ <%= rs.getDouble("amount") %></td>

                <!-- Edit Button -->
                <td>
                    <a href="editExpense.jsp?expense_id=<%= rs.getInt("expense_id") %>" class="btn btn-warning btn-sm">Edit</a>
                </td>

                <!-- Delete Button -->
                <td>
                    <a href="DeleteExpenseServlet?expense_id=<%= rs.getInt("expense_id") %>"
                       class="btn btn-danger btn-sm"
                       onclick="return confirm('Are you sure to delete this expense?');">
                       Delete
                    </a>
                </td>
            </tr>
            <%
                    }
                    con.close();
                } catch(Exception e){
                    out.print("<tr><td colspan='6'>Error loading data</td></tr>");
                    e.printStackTrace();
                }
            %>
            </tbody>
        </table>
    </div>
</div>

<!-- Pie Chart Script -->
<script type="text/javascript">
google.charts.load('current', {'packages':['corechart']});
google.charts.setOnLoadCallback(drawChart);
function drawChart() {
    var data = google.visualization.arrayToDataTable([
        ['Category', 'Amount'],
        <%
            try {
                Class.forName("oracle.jdbc.OracleDriver");
                Connection con=DriverManager.getConnection("jdbc:oracle:thin:@localhost:1521:XE","system","13112002");
                PreparedStatement ps = con.prepareStatement("SELECT category, SUM(amount) FROM expense WHERE user_id=? GROUP BY category");
                ps.setInt(1, userId);
                ResultSet rs = ps.executeQuery();
                while(rs.next()) {
                    out.print("['" + rs.getString(1) + "', " + rs.getDouble(2) + "],");
                }
                con.close();
            } catch(Exception e){ e.printStackTrace(); }
        %>
    ]);
    var chart = new google.visualization.PieChart(document.getElementById('chart_div'));
    chart.draw(data, { pieHole: 0.4 });
}
</script>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>

</body>
</html>
