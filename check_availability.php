<?php 
require_once("includes/config.php");

// Check vehicle booking availability
if(!empty($_POST["vhid"]) && !empty($_POST["fromdate"]) && !empty($_POST["todate"])) {
	$vhid = $_POST["vhid"];
	$fromdate = $_POST["fromdate"];
	$todate = $_POST["todate"];
	
	// Check for overlapping bookings
	$sql = "SELECT * FROM tblbooking WHERE VehicleId=:vhid AND Status IN (0, 1) AND (
		(STR_TO_DATE(FromDate, '%d/%m/%Y') <= STR_TO_DATE(:todate, '%d/%m/%Y') AND 
		 STR_TO_DATE(ToDate, '%d/%m/%Y') >= STR_TO_DATE(:fromdate, '%d/%m/%Y'))
	)";
	$query = $dbh->prepare($sql);
	$query->bindParam(':vhid', $vhid, PDO::PARAM_STR);
	$query->bindParam(':fromdate', $fromdate, PDO::PARAM_STR);
	$query->bindParam(':todate', $todate, PDO::PARAM_STR);
	$query->execute();
	
	if($query->rowCount() > 0) {
		echo "<span style='color:red'><i class='fa fa-times-circle'></i> Vehicle is already booked for these dates.</span>";
	} else {
		echo "<span style='color:green'><i class='fa fa-check-circle'></i> Vehicle is available for booking.</span>";
	}
	exit;
}

// code user email availablity
if(!empty($_POST["emailid"])) {
	$email= $_POST["emailid"];
	if (filter_var($email, FILTER_VALIDATE_EMAIL)===false) {

		echo "error : You did not enter a valid email.";
	}
	else {
		$sql ="SELECT EmailId FROM tblusers WHERE EmailId=:email";
$query= $dbh -> prepare($sql);
$query-> bindParam(':email', $email, PDO::PARAM_STR);
$query-> execute();
$results = $query -> fetchAll(PDO::FETCH_OBJ);
$cnt=1;
if($query -> rowCount() > 0)
{
echo "<span style='color:red'> Email already exists .</span>";
 echo "<script>$('#submit').prop('disabled',true);</script>";
} else{
	
	echo "<span style='color:green'> Email available for Registration .</span>";
 echo "<script>$('#submit').prop('disabled',false);</script>";
}
}
}


?>
