<?php
// Establish database connection
$servername = "localhost";
$username = "root"; // Replace with your database username
$password = ""; // Replace with your database password
$dbname = "university_db"; // Replace with your database name

// Create connection
$conn = new mysqli($servername, $username, $password, $dbname);

// Check connection
if ($conn->connect_error) {
    die("Connection failed: " . $conn->connect_error);
}

// Handle login process
if ($_SERVER["REQUEST_METHOD"] == "POST") {
    // Retrieve username and password from form
    $username = $_POST['username'];
    $password = $_POST['password'];

    // Hash the password before comparing with the database
    $hashed_password = hash('sha256', $password);

    // Retrieve the selected option (admin or student)
    $option = $_POST['option'];

    // Perform SQL query based on the selected option
    if ($option == 'admin') {
        $sql = "SELECT * FROM admin_table WHERE username = '$username' AND password = '$hashed_password'";
    } elseif ($option == 'student') {
        $sql = "SELECT * FROM student_table WHERE username = '$username' AND password = '$hashed_password'";
    }

    // Execute the query
    $result = $conn->query($sql);

    if ($result->num_rows == 1) {
        // Login successful
        // Redirect user to the appropriate page
        // For example:
        // header("Location: admin_dashboard.php"); // If admin
        // header("Location: student_dashboard.php"); // If student
        exit();
    } else {
        // Login failed
        // Handle error or display appropriate message
        echo "Invalid username or password.";
    }
}

// Close connection
$conn->close();
?>
