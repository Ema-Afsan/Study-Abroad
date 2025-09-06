<?php
include "connect.php"; 

session_start();

if (!isset($_SESSION["loggedin"]) || $_SESSION["loggedin"] !== true) {
    // Redirect to login page if not logged in
    header("location: login.html");
    exit;
}

// Fetch username from session
$username = $_SESSION['username'];

// Check if form is submitted
if(isset($_POST['submit'])) {
    // Retrieve form data
    $name = $_POST['name'];
    $email = $_POST['email'];
    $message = $_POST['message'];
    
    // Insert data into database
    $sql = "INSERT INTO contact_form (username, Name, email, message) VALUES ('$username', '$name', '$email', '$message')";
    $query = mysqli_query($con, $sql);

    if($query) {
        echo "Successfully posted! Thank You<br>";
    } else {
        echo "Error: " . mysqli_error($con);
    }
}

// Close connection
mysqli_close($con);
?>
