<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>Appointment Success - CityCare Hospital</title>

    <!-- CSS Styling -->
    <style>
        body {
            font-family: Arial, sans-serif;
            background: #f4f6f9;
            margin: 0;
            padding: 0;
        }

        .container {
            width: 50%;
            margin: 80px auto;
            background: #ffffff;
            padding: 40px;
            text-align: center;
            border-radius: 12px;
            box-shadow: 0 4px 12px rgba(0,0,0,0.1);
        }

        h1 {
            color: #0077cc;
            margin-bottom: 10px;
        }

        .msg {
            font-size: 18px;
            color: #333;
        }

        .success-icon {
            font-size: 60px;
            color: #28a745;
            margin-bottom: 20px;
            animation: pop 0.6s ease-out;
        }

        @keyframes pop {
            0% { transform: scale(0.2); opacity: 0; }
            100% { transform: scale(1); opacity: 1; }
        }

        .btn-home {
            margin-top: 25px;
            padding: 12px 25px;
            background: #0077cc;
            color: #fff;
            text-decoration: none;
            border-radius: 8px;
            transition: 0.3s;
        }

        .btn-home:hover {
            background: #005fa3;
        }
    </style>

    <!-- JavaScript -->
    <script>
        function redirectHome() {
            alert("Returning to Home Page...");
            window.location.href = "Home.jsp";  
        }
    </script>
</head>

<body>
 
 
    <div class="container">
        <div class="success-icon">✔</div>
        <h1>Appointment Booked!</h1>
        <p class="msg">Your appointment has been successfully booked.</p>
        <p class="msg"><strong>CityCare Hospital</strong> thanks you for choosing our service.</p>

        <a href="Home.jsp" class="btn-home" onclick="redirectHome()">Go to Home</a>
    </div>

</body>
</html>
