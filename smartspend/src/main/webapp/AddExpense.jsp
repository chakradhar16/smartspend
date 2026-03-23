<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Add Expense | Smart Spend </title>

    <!-- Bootstrap CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">

    <style>
        body {
            background: linear-gradient(135deg, #2e3192, #1bffff);
            font-family: 'Poppins', sans-serif;
            color: #333;
            height: 100vh;
            background:url("https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcS3fN3AF_fd01uO3NOwdShwHDPEeCvPGs0tpA&s")no-repeat center center/cover;
        }

        .container {
            max-width: 650px;
            background: #fff;
            padding: 30px 40px;
            margin-top: 70px;
            border-radius: 15px;
            box-shadow: 0 10px 25px rgba(0,0,0,0.2);
        }

        h2 {
            color: #2e3192;
            font-weight: 600;
            text-align: center;
            margin-bottom: 25px;
        }

        .btn-custom {
            background: #2e3192;
            color: white;
            border-radius: 8px;
            transition: 0.3s ease;
        }

        .btn-custom:hover {
            background: #1bffff;
            color: #000;
            font-weight: 500;
        }

        label {
            font-weight: 500;
        }

        .form-control:focus {
            box-shadow: 0 0 10px rgba(43, 154, 255, 0.5);
            border-color: #2e3192;
        }

        .back-link {
            display: inline-block;
            margin-top: 15px;
            text-decoration: none;
            color: #2e3192;
            font-weight: 500;
        }

        .back-link:hover {
            text-decoration: underline;
        }
    </style>
</head>

<body>
    <div class="container">
        <h2>Add New Expense</h2>

        <form action="addexpenseservlet" method="post">
            <div class="mb-3">
                <label for="amount" class="form-label">Amount (₹)</label>
                <input type="number" step="0.01" class="form-control" id="amount" name="amount" required>
            </div>

            <div class="mb-3">
                <label for="description" class="form-label">Description</label>
                <input type="text" class="form-control" id="description" name="description" placeholder="e.g. Zomato dinner" required>
            </div>

            <div class="mb-3">
                <label for="category" class="form-label">Category</label>
                <select class="form-select" id="category" name="category" required>
                    <option value="">Select category</option>
                    <option value="Food">Food</option>
                    <option value="Transport">Transport</option>
                    <option value="Insurance">Insurance</option>
                    <option value="HealtCare">HealtCare</option>
                    <option value="Shopping">Shopping</option>
                    <option value="Taxes">Taxes</option>
                    <option value="Cool Items">Cool Items</option>
                    <option value="Bills">Bills</option>
                    <option value="Entertainment">Entertainment</option>
                    <option value="Other">Other</option>
                </select>
            </div>

            <div class="mb-3">
                <label for="date" class="form-label">Date</label>
                <input type="date" class="form-control" id="date" name="expense_date" required>
            </div>

            <div class="text-center">
                <button type="submit" class="btn btn-custom px-4">Add Expense</button>
            </div>
        </form>

        <a href="dashboard.jsp" class="back-link">← Back to Dash board</a>
    </div>

    <!-- Auto-fill today's date -->
    <script>
        document.getElementById('date').value = new Date().toISOString().split('T')[0];
    </script>

    <!-- Bootstrap JS -->
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
