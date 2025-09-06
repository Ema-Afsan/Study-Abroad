<?php
// Establish database connection
$servername = "localhost";
$username = "root";
$password = "";
$dbname = "university_db";

$conn = new mysqli($servername, $username, $password, $dbname);

// Check connection
if ($conn->connect_error) {
    die("Connection failed: " . $conn->connect_error);
}

// Handle registration process
if ($_SERVER["REQUEST_METHOD"] == "POST") {
    // Retrieve form data
    $name = $_POST['name'];
    $email = $_POST['email'];
    $password = $_POST['password'];
    $option = $_POST['option']; // User or employer

    // Sanitize inputs (prevent SQL injection)
    $name = mysqli_real_escape_string($conn, $name);
    $email = mysqli_real_escape_string($conn, $email);
    $password = mysqli_real_escape_string($conn, $password);

    // Hash the password before storing it in the database
    $hashed_password = hash('sha256', $password);

    // Perform SQL query to insert data into the appropriate table based on the selected option
    if ($option == 'user') {
        $sql = "INSERT INTO student_table (name, email, password) VALUES ('$name', '$email', '$hashed_password')";
    } elseif ($option == 'employer') {
        $sql = "INSERT INTO admin_table (name, email, password) VALUES ('$name', '$email', '$hashed_password')";
    }

    if ($conn->query($sql) === TRUE) {
        // Registration successful
        // Redirect user to the appropriate page or display success message
        echo "Registration successful!";
    } else {
        // Registration failed
        // Handle error or display appropriate message
        echo "Error: " . $sql . "<br>" . $conn->error;
    }
}

$conn->close();
?>
