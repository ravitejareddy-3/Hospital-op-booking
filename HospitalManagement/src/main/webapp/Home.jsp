<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>CityCare Hospital</title>

  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
  <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
  <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;500;600;700&display=swap" rel="stylesheet">
</head>

<body>

<!-- Navbar -->
<nav class="navbar navbar-expand-lg navbar-dark bg-dark">
  <div class="container">
    <a class="navbar-brand" href="#">CityCare Hospital</a>
    <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navmenu">
      <span class="navbar-toggler-icon"></span>
    </button>
    <div class="collapse navbar-collapse" id="navmenu">
      <ul class="navbar-nav ms-auto">
        <li class="nav-item"><a href="#" class="nav-link active">Home</a></li>
        <li class="nav-item"><a href="#" class="nav-link">About</a></li>
        <li class="nav-item"><a href="#" class="nav-link">Doctors</a></li>
        <li class="nav-item"><a href="#" class="nav-link">Services</a></li>
        <li class="nav-item"><a href="#" class="nav-link">Contact</a></li>
      </ul>
    </div>
  </div>
</nav>

<!-- Hero Section -->
<section class="hero-section text-white text-center d-flex align-items-center justify-content-center"
         style="height: 60vh; background: #007bff;">
  <div class="hero-content">
    <h1>Your Health, Our Priority</h1>
    <p>Comprehensive medical care with expert doctors and advanced facilities — trusted by families for over 20 years.</p>
  </div>
</section>

<!-- About Section -->
<section class="about-section text-center py-5">
  <div class="container">
    <h2>About CityCare Hospital</h2>
    <p>
      CityCare Hospital is dedicated to delivering exceptional healthcare services with a team of highly qualified doctors
      and modern technology.
    </p>
  </div>
</section>

<!-- Doctors Section -->
<section class="doctors-section text-center py-5">
  <div class="container">
    <h2 class="mb-5">Our Expert Doctors</h2>
    <div class="row g-4 justify-content-center">

      <div class="col-md-4 col-lg-3">
        <img src="https://img.freepik.com/free-photo/female-doctor-hospital-with-stethoscope_23-2148827776.jpg"
             class="img-fluid rounded">
        <h5 class="mt-2">Dr. Naga Mani</h5>
        <p>MBBS (General Medicine)</p>
      </div>

      <div class="col-md-4 col-lg-3">
        <img src="https://carebesthospital.com/_next/image?url=%2Fdoctors%2Fdr-rajnish-sharma.jpg&w=640&q=75"
             class="img-fluid rounded">
        <h5 class="mt-2">Dr. Arun Sharma</h5>
        <p>MBBS, MS (Orthopedics)</p>
      </div>

      <div class="col-md-4 col-lg-3">
        <img src="https://drpagadalasmedidentpolyclinic.com/wp-content/uploads/2018/12/Doctor-Kiranmayi-Pagadala.jpg"
             class="img-fluid rounded">
        <h5 class="mt-2">Dr. Nikhila Verma</h5>
        <p>MBBS, DM (Cardiology)</p>
      </div>

    </div>
  </div>
</section>

<!-- Services Section -->
<section class="services-section text-center py-5 bg-light">
  <div class="container">
    <h2 class="mb-5">Our Services</h2>
    <div class="row g-4 justify-content-center">
      <div class="col-md-4 col-lg-3">🫀 Cardiology</div>
      <div class="col-md-4 col-lg-3">🧠 Neurology</div>
      <div class="col-md-4 col-lg-3">👶 Gynecology</div>
    </div>
  </div>
</section>


<section class="booking-section py-5">
  <div class="container">
    <h2 class="text-center mb-4">Online OP Booking</h2>

    <form action="Appointmentservlet" method="post"
          class="col-md-6 offset-md-3 p-4 border rounded bg-white shadow-sm"
          onsubmit="return validateBooking();">

      <!-- Full Name -->
      <div class="mb-3">
        <label class="form-label">FULL NAME</label>
        <input type="text" class="form-control" name="full_name" required>
        <small id="nameError" class="text-danger"></small>
      </div>

     
      <div class="mb-3">
        <label class="form-label">SPECIALIZATION</label>
        <select class="form-control" name="specializatin" required>
          <option value="">-- Select Specialization --</option>
          <option value="General Medicine">General</option>
          <option value="Cardiology">Cardiology</option>
          <option value="Orthopedics">Orthopedics</option>
          <option value="Neurology">Neurology</option>
          <option value="Gynecology">Gynecology</option>
        </select>
        <small id="specError" class="text-danger"></small>
      </div>

      <!-- Preferred Time -->
      <div class="mb-3">
        <label class="form-label">PREFERRED TIME</label>
        <select class="form-control" name="preffed_time" required>
          <option value="">-- Select Time Slot --</option>
          <option>09:00 AM</option>
          <option>10:00 AM</option>
          <option>11:00 AM</option>
          <option>02:00 PM</option>
          <option>03:00 PM</option>
          <option>04:00 PM</option>
        </select>
        <small id="timeError" class="text-danger"></small>
      </div>

      <div class="text-center">
        <button type="submit" class="btn btn-primary px-4">
          Book Appointment
        </button>
      </div>

    </form>
  </div>
</section>

<!-- Footer -->
<footer class="bg-dark text-white py-4 text-center">
  © 2025 CityCare Hospital | Designed with ❤ for your health
</footer>

<!-- JavaScript Validation -->
<script>
function validateBooking() {

  var name = document.getElementsByName("full_name")[0].value.trim();
  var specialization = document.getElementsByName("specialization")[0].value;
  var time = document.getElementsByName("preffed_time")[0].value;

  document.getElementById("nameError").innerHTML = "";
  document.getElementById("specError").innerHTML = "";
  document.getElementById("timeError").innerHTML = "";

  var valid = true;

  if (!/^[A-Za-z ]{3,}$/.test(name)) {
    document.getElementById("nameError").innerHTML =
      "Enter valid full name (minimum 3 letters)";
    valid = false;
  }

  if (specialization === "") {
    document.getElementById("specError").innerHTML =
      "Please select a specialization";
    valid = false;
  }

  if (time === "") {
    document.getElementById("timeError").innerHTML =
      "Please select a preferred time";
    valid = false;
  }

  return valid;
}
</script>

</body>
</html>
