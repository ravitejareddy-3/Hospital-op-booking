<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
<title>User Registration</title>

<style>
    body {
        margin: 0;
        padding: 0;
        font-family: Arial, sans-serif;
        background-image: url(https://wallpapercave.com/wp/wp2386745.jpg);
        background-repeat: no-repeat;
        background-size: cover;
        background-attachment: fixed;
    }

    .navbar {
        background-color: rgba(0, 0, 0, 0.7);
        padding: 14px;
        text-align: center;
    }

    .navbar a {
        color: white;
        text-decoration: none;
        margin: 0 18px;
        font-size: 18px;
    }

    .navbar a:hover {
        text-decoration: underline;
    }

    .form-container {
        background: rgba(255, 255, 255, 0.9);
        width: 350px;
        margin: 80px auto;
        padding: 25px;
        border-radius: 10px;
        box-shadow: 0px 0px 12px black;
    }

    .form-container h2 {
        text-align: center;
        margin-bottom: 15px;
    }

    input[type=text], input[type=password], input[type=number] {
        width: 100%;
        padding: 10px;
        margin-top: 8px;
        margin-bottom: 5px;
        border: 1px solid #444;
        border-radius: 5px;
    }

    input[type=submit] {
        width: 100%;
        padding: 10px;
        background: #222;
        color: white;
        border: none;
        border-radius: 5px;
        cursor: pointer;
        font-size: 16px;
        margin-top: 10px;
    }

    input[type=submit]:hover {
        background: #444;
    }

    .error {
        color: red;
        font-size: 13px;
        margin-bottom: 10px;
        display: block;
    }
</style>
</head>

<body>

<!-- Navbar -->
<div class="navbar">
    <a href="login.jsp">Home</a>
    <a href="index.jsp">Register</a>
    <a href="login.jsp">Login</a>
    <a href="#">Contact</a>
</div>

<!-- Registration Form -->
<div class="form-container">
    <h2>User Registration</h2>

    <form action="HospitalServlet" method="post" onsubmit="return validateForm();">

        <label>User Name</label>
        <input type="text" name="username" required>
        <span id="userError" class="error"></span>

        <label>Password</label>
        <input type="password" name="pass_word" required>
        <span id="passError" class="error"></span>

        <label>Phone Number</label>
        <input type="number" name="phone" required>
        <span id="phoneError" class="error"></span>

        <input type="submit" value="Register">
    </form>
</div>

<!-- JavaScript Validation -->
<script>
function validateForm() {

    var username = document.forms[0]["username"].value.trim();
    var password = document.forms[0]["pass_word"].value.trim();
    var phone = document.forms[0]["phone"].value.trim();

    document.getElementById("userError").innerHTML = "";
    document.getElementById("passError").innerHTML = "";
    document.getElementById("phoneError").innerHTML = "";

    var isValid = true;

    // Username validation
    var userRegex = /^[A-Za-z ]{3,}$/;
    if (username === "") {
        document.getElementById("userError").innerHTML = "Username is required";
        isValid = false;
    } else if (!userRegex.test(username)) {
        document.getElementById("userError").innerHTML =
            "Username must contain only letters and minimum 3 characters";
        isValid = false;
    }

    // Password validation
    var passRegex = /^(?=.*[A-Z])(?=.*\d).{6,}$/;
    if (password === "") {
        document.getElementById("passError").innerHTML = "Password is required";
        isValid = false;
    } else if (!passRegex.test(password)) {
        document.getElementById("passError").innerHTML =
            "Password must be at least 6 characters, include 1 uppercase letter and 1 number";
        isValid = false;
    }

    // Phone validation
    var phoneRegex = /^[6-9]\d{9}$/;
    if (phone === "") {
        document.getElementById("phoneError").innerHTML = "Phone number is required";
        isValid = false;
    } else if (!phoneRegex.test(phone)) {
        document.getElementById("phoneError").innerHTML =
            "Enter a valid 10-digit mobile number";
        isValid = false;
    }

    return isValid;
}
</script>

</body>
</html>
