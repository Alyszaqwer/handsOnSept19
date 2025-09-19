<?php
$conn = mysqli_connect("localhost", "root", "", "payrollmanagementsystem");
if(!$conn){
    die ("Connection Failed");
}

$Username = $_POST['Username'];
$Password = $_POST['Password'];

$sql = "SELECT * FROM employees WHERE Username = '$Username' AND Password = '$Password'";
$result = mysqli_query($conn, $sql);
if(mysqli_num_rows($result)> 0){
    header("location: landing.html");
    exit();
}else{
    echo "Failed";
}
mysqli_close($conn);

?>