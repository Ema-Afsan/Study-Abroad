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

// Handle fetching universities
if (isset($_GET['country'])) {
    $country = $_GET['country'];

    // Perform SQL query to fetch universities based on the selected country
    $sql = "SELECT * FROM universities WHERE country = '$country'";
    $result = $conn->query($sql);

    if ($result->num_rows > 0) {
        echo "<ul>";
        while ($row = $result->fetch_assoc()) {
            echo "<li>" . $row["name"] . " - " . $row["location"] . "</li>";
        }
        echo "</ul>";
    } else {
        echo "No universities found for this country.";
    }
} else {
    echo "No country selected.";
}

$conn->close();
?>
