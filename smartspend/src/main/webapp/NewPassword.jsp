<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<title>Reset Password | Smart spend</title>

<!-- Bootstrap 5 CDN -->
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
<style>
    /* Reset */
    * {
      margin: 0;
      padding: 0;
      box-sizing: border-box;
      font-family: Arial, sans-serif;
    }

    body {
      height: 100vh;
      display: flex;
      justify-content: center;
      align-items: center;
      color: white;
      text-align: center;
      background:url("data:image/jpeg;base64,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")no-repeat center center/cover;
     
      background-attachment: fixed;
    }

    /* Container */
    .container {
      background-color: rgba(0, 0, 0, 0.5); /* subtle overlay for readability */
      padding: 40px 60px;
      border-radius: 15px;
    }

    h3 {
      font-size: 50px;
      margin-bottom: 15px;
      color: #00c6ff;
    }

    p {
      font-size: 20px;
      margin-bottom: 25px;
      font-style: italic;
    }

    .buttons a {
      text-decoration: none;
      margin: 0 10px;
    }

    .btn {
      padding: 12px 30px;
      font-size: 16px;
      border-radius: 8px;
      border: none;
      background-color: #007bff;
      color: white;
      cursor: pointer;
      display: inline-flex;
      align-items: center;
      gap: 8px;
      transition: 0.3s;
    }

    .btn:hover {
      background-color: #0056b3;
    }

    .bi {
      font-size: 20px;
    }

    @media (max-width: 480px) {
      h3{
        font-size: 36px;
      }
      p {
        font-size: 16px;
      }
      .btn {
        padding: 10px 20px;
        font-size: 14px;
      }
    }
  </style>
</head>

<body class="bg-light d-flex align-items-center justify-content-center vh-100">

    <div class="card shadow p-4" style="max-width: 400px; width: 100%;">
        <div class="text-center mb-4">
            <h3 class=" fw-bold">Smart Spend</h3>
            <p class="text-muted">Reset Your Password</p>
        </div>

        <form action="newpassword" method="post">
            <div class="mb-3">
                <label for="newpass" class="form-label">New Password</label>
                <input type="password" class="form-control" id="newpass" name="newpass" required>
            </div>

            <div class="mb-3">
                <label for="confirm" class="form-label">Confirm Password</label>
                <input type="password" class="form-control" id="confirm" name="confirm" required>
            </div>

            <% String error = (String) request.getAttribute("msg3"); 
               if (error != null) { %>
                <div class="alert alert-danger py-2"><%= error %></div>
            <% } %>

            <div class="d-grid">
                <button type="submit" class="btn ">Reset Password</button>
            </div>
        </form>
    </div>

<!-- Bootstrap JS -->
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
