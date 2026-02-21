<?php 
session_start();
include('includes/config.php');
error_reporting(E_ALL);
ini_set('display_errors', 1);

$dateError = '';

if(isset($_POST['submit']))
{
$fromdate=$_POST['fromdate'];
$todate=$_POST['todate']; 
$message=$_POST['message'];
$useremail=$_SESSION['login'];
$status=0;
$vhid=$_GET['vhid'];

// Convert dates from dd/mm/yyyy to yyyy-mm-dd for comparison
$fromdate_arr = explode('/', $fromdate);
$todate_arr = explode('/', $todate);

if(count($fromdate_arr) == 3 && count($todate_arr) == 3) {
    $fromdate_formatted = $fromdate_arr[2] . '-' . $fromdate_arr[1] . '-' . $fromdate_arr[0];
    $todate_formatted = $todate_arr[2] . '-' . $todate_arr[1] . '-' . $todate_arr[0];
    
    $today = date('Y-m-d');
    $fromdate_obj = DateTime::createFromFormat('Y-m-d', $fromdate_formatted);
    $todate_obj = DateTime::createFromFormat('Y-m-d', $todate_formatted);
    $today_obj = DateTime::createFromFormat('Y-m-d', $today);
    
    if($fromdate_obj && $todate_obj && $today_obj) {
        // Check if from date is not in the past
        if($fromdate_obj < $today_obj) {
            $dateError = 'From Date cannot be in the past. Please select today or a future date.';
        }
        // Check if to date is not in the past
        elseif($todate_obj < $today_obj) {
            $dateError = 'To Date cannot be in the past. Please select today or a future date.';
        }
        // Check if to date is at least 1 day after from date
        elseif($todate_obj <= $fromdate_obj) {
            $dateError = 'To Date must be at least 1 day after From Date.';
        }
        else {
            // Check if vehicle is already booked for the selected dates
            $check_sql = "SELECT * FROM tblbooking WHERE VehicleId=:vhid AND Status IN (0, 1) AND (
                (STR_TO_DATE(FromDate, '%d/%m/%Y') <= STR_TO_DATE(:todate, '%d/%m/%Y') AND 
                 STR_TO_DATE(ToDate, '%d/%m/%Y') >= STR_TO_DATE(:fromdate, '%d/%m/%Y'))
            )";
            $check_query = $dbh->prepare($check_sql);
            $check_query->bindParam(':vhid',$vhid, PDO::PARAM_STR);
            $check_query->bindParam(':fromdate',$fromdate, PDO::PARAM_STR);
            $check_query->bindParam(':todate',$todate, PDO::PARAM_STR);
            $check_query->execute();
            
            if($check_query->rowCount() > 0) {
                $dateError = 'Sorry, this vehicle is already booked for the selected dates. Please choose different dates.';
            } else {
                // All validations passed, proceed with booking
                $sql="INSERT INTO  tblbooking(userEmail,VehicleId,FromDate,ToDate,message,Status) VALUES(:useremail,:vhid,:fromdate,:todate,:message,:status)";
                $query = $dbh->prepare($sql);
                $query->bindParam(':useremail',$useremail,PDO::PARAM_STR);
                $query->bindParam(':vhid',$vhid,PDO::PARAM_STR);
                $query->bindParam(':fromdate',$fromdate,PDO::PARAM_STR);
                $query->bindParam(':todate',$todate,PDO::PARAM_STR);
                $query->bindParam(':message',$message,PDO::PARAM_STR);
                $query->bindParam(':status',$status,PDO::PARAM_STR);
                $query->execute();
                $lastInsertId = $dbh->lastInsertId();
                if($lastInsertId)
                {
                echo "<script>alert('Booking successfull.');</script>";
                }
                else 
                {
                echo "<script>alert('Something went wrong. Please try again');</script>";
                }
            }
        }
    } else {
        $dateError = 'Invalid date format. Please use dd/mm/yyyy';
    }
} else {
    $dateError = 'Invalid date format. Please use dd/mm/yyyy';
}

if($dateError) {
    echo "<script>alert('" . $dateError . "');</script>";
}

}

?>


<!DOCTYPE HTML>
<html lang="en">
<head>
<meta http-equiv="Content-Type" content="text/html; charset=utf-8">
<meta http-equiv="X-UA-Compatible" content="IE=edge">
<meta name="viewport" content="width=device-width,initial-scale=1">
<meta name="keywords" content="">
<meta name="description" content="">
<title>Car Rental Port | Vehicle Details</title>
<!--Bootstrap -->
<link rel="stylesheet" href="assets/css/bootstrap.min.css" type="text/css">
<!--Custome Style -->
<link rel="stylesheet" href="assets/css/style.css" type="text/css">
<!--OWL Carousel slider-->
<link rel="stylesheet" href="assets/css/owl.carousel.css" type="text/css">
<link rel="stylesheet" href="assets/css/owl.transitions.css" type="text/css">
<!--slick-slider -->
<link href="assets/css/slick.css" rel="stylesheet">
<!--bootstrap-slider -->
<link href="assets/css/bootstrap-slider.min.css" rel="stylesheet">
<!--FontAwesome Font Style -->
<link href="assets/css/font-awesome.min.css" rel="stylesheet">
<!--jQuery UI DatePicker -->
<link rel="stylesheet" href="https://code.jquery.com/ui/1.12.1/themes/base/jquery-ui.css">

<!-- SWITCHER -->
		<link rel="stylesheet" id="switcher-css" type="text/css" href="assets/switcher/css/switcher.css" media="all" />
		<link rel="alternate stylesheet" type="text/css" href="assets/switcher/css/red.css" title="red" media="all" data-default-color="true" />
		<link rel="alternate stylesheet" type="text/css" href="assets/switcher/css/orange.css" title="orange" media="all" />
		<link rel="alternate stylesheet" type="text/css" href="assets/switcher/css/blue.css" title="blue" media="all" />
		<link rel="alternate stylesheet" type="text/css" href="assets/switcher/css/pink.css" title="pink" media="all" />
		<link rel="alternate stylesheet" type="text/css" href="assets/switcher/css/green.css" title="green" media="all" />
		<link rel="alternate stylesheet" type="text/css" href="assets/switcher/css/purple.css" title="purple" media="all" />
<link rel="apple-touch-icon-precomposed" sizes="144x144" href="assets/images/favicon-icon/apple-touch-icon-144-precomposed.png">
<link rel="apple-touch-icon-precomposed" sizes="114x114" href="assets/images/favicon-icon/apple-touch-icon-114-precomposed.html">
<link rel="apple-touch-icon-precomposed" sizes="72x72" href="assets/images/favicon-icon/apple-touch-icon-72-precomposed.png">
<link rel="apple-touch-icon-precomposed" href="assets/images/favicon-icon/apple-touch-icon-57-precomposed.png">
<link rel="shortcut icon" href="assets/images/favicon-icon/favicon.png">
<link href="https://fonts.googleapis.com/css?family=Lato:300,400,700,900" rel="stylesheet">
</head>
<body>

<!-- Start Switcher -->
<?php include('includes/colorswitcher.php');?>
<!-- /Switcher -->  

<!--Header-->
<?php include('includes/header.php');?>
<!-- /Header --> 

<!--Listing-Image-Slider-->

<?php 
$vhid=intval($_GET['vhid']);
$sql = "SELECT tblvehicles.*,tblbrands.BrandName,tblbrands.id as bid  from tblvehicles join tblbrands on tblbrands.id=tblvehicles.VehiclesBrand where tblvehicles.id=:vhid";
$query = $dbh -> prepare($sql);
$query->bindParam(':vhid',$vhid, PDO::PARAM_STR);
$query->execute();
$results=$query->fetchAll(PDO::FETCH_OBJ);
$cnt=1;
if($query->rowCount() > 0)
{
foreach($results as $result)
{  
$_SESSION['brndid']=$result->bid;

// Check if vehicle has any active bookings from today onwards
$today_formatted = date('d/m/Y');
$availability_sql = "SELECT FromDate, ToDate FROM tblbooking WHERE VehicleId=:vhid AND Status IN (0, 1) AND STR_TO_DATE(ToDate, '%d/%m/%Y') >= STR_TO_DATE(:today, '%d/%m/%Y') ORDER BY STR_TO_DATE(FromDate, '%d/%m/%Y') ASC LIMIT 1";
$availability_query = $dbh->prepare($availability_sql);
$availability_query->bindParam(':vhid',$vhid, PDO::PARAM_STR);
$availability_query->bindParam(':today',$today_formatted, PDO::PARAM_STR);
$availability_query->execute();
$booking_info = $availability_query->fetch(PDO::FETCH_OBJ);
$is_currently_booked = $availability_query->rowCount() > 0;

// Check specifically for confirmed bookings (Status = 1)
$confirmed_sql = "SELECT FromDate, ToDate FROM tblbooking WHERE VehicleId=:vhid AND Status = 1 AND STR_TO_DATE(ToDate, '%d/%m/%Y') >= STR_TO_DATE(:today, '%d/%m/%Y') ORDER BY STR_TO_DATE(FromDate, '%d/%m/%Y') ASC LIMIT 1";
$confirmed_query = $dbh->prepare($confirmed_sql);
$confirmed_query->bindParam(':vhid',$vhid, PDO::PARAM_STR);
$confirmed_query->bindParam(':today',$today_formatted, PDO::PARAM_STR);
$confirmed_query->execute();
$confirmed_booking_info = $confirmed_query->fetch(PDO::FETCH_OBJ);
$has_confirmed_booking = $confirmed_query->rowCount() > 0;
?>    

<section id="listing_img_slider">
  <div><img src="admin/img/vehicleimages/<?php echo htmlentities($result->Vimage1);?>" class="img-responsive" alt="image" style="height:560px; object-fit:cover; width:100%;"></div>
  <div><img src="admin/img/vehicleimages/<?php echo htmlentities($result->Vimage2);?>" class="img-responsive" alt="image" style="height:560px; object-fit:cover; width:100%;"></div>
  <div><img src="admin/img/vehicleimages/<?php echo htmlentities($result->Vimage3);?>" class="img-responsive" alt="image" style="height:560px; object-fit:cover; width:100%;"></div>
  <div><img src="admin/img/vehicleimages/<?php echo htmlentities($result->Vimage4);?>" class="img-responsive"  alt="image" style="height:560px; object-fit:cover; width:100%;"></div>
  <?php if($result->Vimage5=="")
{

} else {
  ?>
  <div><img src="admin/img/vehicleimages/<?php echo htmlentities($result->Vimage5);?>" class="img-responsive" alt="image" style="height:560px; object-fit:cover; width:100%;"></div>
  <?php } ?>
</section>
<!--/Listing-Image-Slider-->


<!--Listing-detail-->
<section class="listing-detail">
  <div class="container">
    <div class="listing_detail_head row">
      <div class="col-md-9">
        <h2><?php echo htmlentities($result->BrandName);?> , <?php echo htmlentities($result->VehiclesTitle);?></h2>
        <?php if($has_confirmed_booking) { ?>
        <div style="margin-top: 10px;">
          <span class="label label-danger" style="font-size: 14px; padding: 8px 15px;">
            <i class="fa fa-ban" aria-hidden="true"></i> Not Available - Confirmed Booking
          </span>
          <div style="margin-top: 8px; font-size: 13px; color: #d9534f;">
            <i class="fa fa-calendar" aria-hidden="true"></i> 
            <strong>Booked from:</strong> <?php echo htmlentities($confirmed_booking_info->FromDate); ?> 
            <strong>to:</strong> <?php echo htmlentities($confirmed_booking_info->ToDate); ?>
          </div>
          <div style="margin-top: 5px; font-size: 12px; color: #666;">
            <i class="fa fa-info-circle" aria-hidden="true"></i> Available after <?php echo htmlentities($confirmed_booking_info->ToDate); ?>
          </div>
        </div>
        <?php } elseif($is_currently_booked) { ?>
        <div style="margin-top: 10px;">
          <span class="label label-warning" style="font-size: 14px; padding: 8px 15px;">
            <i class="fa fa-clock-o" aria-hidden="true"></i> Pending Booking
          </span>
          <div style="margin-top: 8px; font-size: 13px; color: #f0ad4e;">
            <i class="fa fa-calendar" aria-hidden="true"></i> 
            <strong>Booked from:</strong> <?php echo htmlentities($booking_info->FromDate); ?> 
            <strong>to:</strong> <?php echo htmlentities($booking_info->ToDate); ?>
          </div>
          <div style="margin-top: 5px; font-size: 12px; color: #666;">
            <i class="fa fa-info-circle" aria-hidden="true"></i> Available after <?php echo htmlentities($booking_info->ToDate); ?> (if not confirmed)
          </div>
        </div>
        <?php } else { ?>
        <div style="margin-top: 10px;">
          <span class="label label-success" style="font-size: 14px; padding: 8px 15px;">
            <i class="fa fa-check-circle" aria-hidden="true"></i> Available for Booking
          </span>
        </div>
        <?php } ?>
      </div>
      <div class="col-md-3">
        <div class="price_info">
          <p>₹<?php echo htmlentities($result->PricePerDay);?> </p>Per Day
         
        </div>
      </div>
    </div>
    <div class="row">
      <div class="col-md-9">
        <div class="main_features">
          <ul>
          
            <li> <i class="fa fa-calendar" aria-hidden="true"></i>
              <h5><?php echo htmlentities($result->ModelYear);?></h5>
              <p>Reg.Year</p>
            </li>
            <li> <i class="fa fa-cogs" aria-hidden="true"></i>
              <h5><?php echo htmlentities($result->FuelType);?></h5>
              <p>Fuel Type</p>
            </li>
       
            <li> <i class="fa fa-user-plus" aria-hidden="true"></i>
              <h5><?php echo htmlentities($result->SeatingCapacity);?></h5>
              <p>Seats</p>
            </li>
          </ul>
        </div>
        <div class="listing_more_info">
          <div class="listing_detail_wrap"> 
            <!-- Nav tabs -->
            <ul class="nav nav-tabs gray-bg" role="tablist">
              <li role="presentation" class="active"><a href="#vehicle-overview " aria-controls="vehicle-overview" role="tab" data-toggle="tab">Vehicle Overview </a></li>
          
              <li role="presentation"><a href="#accessories" aria-controls="accessories" role="tab" data-toggle="tab">Accessories</a></li>
            </ul>
            
            <!-- Tab panes -->
            <div class="tab-content"> 
              <!-- vehicle-overview -->
              <div role="tabpanel" class="tab-pane active" id="vehicle-overview">
                
                <p><?php echo htmlentities($result->VehiclesOverview);?></p>
              </div>
              
              
              <!-- Accessories -->
              <div role="tabpanel" class="tab-pane" id="accessories"> 
                <!--Accessories-->
                <table>
                  <thead>
                    <tr>
                      <th colspan="2">Accessories</th>
                    </tr>
                  </thead>
                  <tbody>
                    <tr>
                      <td>Air Conditioner</td>
<?php if($result->AirConditioner==1)
{
?>
                      <td><i class="fa fa-check" aria-hidden="true"></i></td>
<?php } else { ?> 
   <td><i class="fa fa-close" aria-hidden="true"></i></td>
   <?php } ?> </tr>

<tr>
<td>AntiLock Braking System</td>
<?php if($result->AntiLockBrakingSystem==1)
{
?>
<td><i class="fa fa-check" aria-hidden="true"></i></td>
<?php } else {?>
<td><i class="fa fa-close" aria-hidden="true"></i></td>
<?php } ?>
                    </tr>

<tr>
<td>Power Steering</td>
<?php if($result->PowerSteering==1)
{
?>
<td><i class="fa fa-check" aria-hidden="true"></i></td>
<?php } else { ?>
<td><i class="fa fa-close" aria-hidden="true"></i></td>
<?php } ?>
</tr>
                   

<tr>

<td>Power Windows</td>

<?php if($result->PowerWindows==1)
{
?>
<td><i class="fa fa-check" aria-hidden="true"></i></td>
<?php } else { ?>
<td><i class="fa fa-close" aria-hidden="true"></i></td>
<?php } ?>
</tr>
                   
 <tr>
<td>CD Player</td>
<?php if($result->CDPlayer==1)
{
?>
<td><i class="fa fa-check" aria-hidden="true"></i></td>
<?php } else { ?>
<td><i class="fa fa-close" aria-hidden="true"></i></td>
<?php } ?>
</tr>

<tr>
<td>Leather Seats</td>
<?php if($result->LeatherSeats==1)
{
?>
<td><i class="fa fa-check" aria-hidden="true"></i></td>
<?php } else { ?>
<td><i class="fa fa-close" aria-hidden="true"></i></td>
<?php } ?>
</tr>

<tr>
<td>Central Locking</td>
<?php if($result->CentralLocking==1)
{
?>
<td><i class="fa fa-check" aria-hidden="true"></i></td>
<?php } else { ?>
<td><i class="fa fa-close" aria-hidden="true"></i></td>
<?php } ?>
</tr>

<tr>
<td>Power Door Locks</td>
<?php if($result->PowerDoorLocks==1)
{
?>
<td><i class="fa fa-check" aria-hidden="true"></i></td>
<?php } else { ?>
<td><i class="fa fa-close" aria-hidden="true"></i></td>
<?php } ?>
                    </tr>
                    <tr>
<td>Brake Assist</td>
<?php if($result->BrakeAssist==1)
{
?>
<td><i class="fa fa-check" aria-hidden="true"></i></td>
<?php  } else { ?>
<td><i class="fa fa-close" aria-hidden="true"></i></td>
<?php } ?>
</tr>

<tr>
<td>Driver Airbag</td>
<?php if($result->DriverAirbag==1)
{
?>
<td><i class="fa fa-check" aria-hidden="true"></i></td>
<?php } else { ?>
<td><i class="fa fa-close" aria-hidden="true"></i></td>
<?php } ?>
 </tr>
 
 <tr>
 <td>Passenger Airbag</td>
 <?php if($result->PassengerAirbag==1)
{
?>
<td><i class="fa fa-check" aria-hidden="true"></i></td>
<?php } else {?>
<td><i class="fa fa-close" aria-hidden="true"></i></td>
<?php } ?>
</tr>

<tr>
<td>Crash Sensor</td>
<?php if($result->CrashSensor==1)
{
?>
<td><i class="fa fa-check" aria-hidden="true"></i></td>
<?php } else { ?>
<td><i class="fa fa-close" aria-hidden="true"></i></td>
<?php } ?>
</tr>

                  </tbody>
                </table>
              </div>
            </div>
          </div>
          
        </div>
<?php }} ?>
   
      </div>
      
      <!--Side-Bar-->
      <aside class="col-md-3">
      
        <div class="share_vehicle">
          <p>Share: <a href="#"><i class="fa fa-facebook-square" aria-hidden="true"></i></a> <a href="#"><i class="fa fa-twitter-square" aria-hidden="true"></i></a> <a href="#"><i class="fa fa-linkedin-square" aria-hidden="true"></i></a> <a href="#"><i class="fa fa-google-plus-square" aria-hidden="true"></i></a> </p>
        </div>
        <div class="sidebar_widget">
          <div class="widget_heading">
            <h5><i class="fa fa-envelope" aria-hidden="true"></i>Book Now</h5>
          </div>
          <form method="post" onsubmit="return validateBookingDates()">
            <div class="form-group">
              <input type="text" class="form-control" id="fromdate" name="fromdate" placeholder="From Date(dd/mm/yyyy)" required>
            </div>
            <div class="form-group">
              <input type="text" class="form-control" id="todate" name="todate" placeholder="To Date(dd/mm/yyyy)" required>
            </div>
            <div class="form-group">
              <div id="availability-status" style="margin-bottom: 10px;"></div>
            </div>
            <div class="form-group">
              <textarea rows="4" class="form-control" name="message" placeholder="Message" required></textarea>
            </div>
          <?php if($_SESSION['login'])
              {?>
              <div class="form-group">
                <input type="submit" class="btn"  name="submit" value="Book Now">
              </div>
              <?php } else { ?>
<a href="#loginform" class="btn btn-xs uppercase" data-toggle="modal" data-dismiss="modal">Login For Book</a>

              <?php } ?>
          </form>
        </div>
      </aside>
      <!--/Side-Bar--> 
    </div>
    
    <div class="space-20"></div>
    <div class="divider"></div>
    
    <!--Similar-Cars-->
    <div class="similar_cars">
      <h3>Similar Cars</h3>
      <div class="row">
<?php 
$bid=$_SESSION['brndid'];
$sql="SELECT tblvehicles.VehiclesTitle,tblbrands.BrandName,tblvehicles.PricePerDay,tblvehicles.FuelType,tblvehicles.ModelYear,tblvehicles.id,tblvehicles.SeatingCapacity,tblvehicles.VehiclesOverview,tblvehicles.Vimage1 from tblvehicles join tblbrands on tblbrands.id=tblvehicles.VehiclesBrand where tblvehicles.VehiclesBrand=:bid";
$query = $dbh -> prepare($sql);
$query->bindParam(':bid',$bid, PDO::PARAM_STR);
$query->execute();
$results=$query->fetchAll(PDO::FETCH_OBJ);
$cnt=1;
if($query->rowCount() > 0)
{
foreach($results as $result)
{ ?>      
        <div class="col-md-3 grid_listing">
          <div class="product-listing-m gray-bg">
            <div class="product-listing-img"> <a href="vehical-details.php?vhid=<?php echo htmlentities($result->id);?>"><img src="admin/img/vehicleimages/<?php echo htmlentities($result->Vimage1);?>" class="img-responsive" alt="image" /> </a>
            </div>
            <div class="product-listing-content">
              <h5><a href="vehical-details.php?vhid=<?php echo htmlentities($result->id);?>"><?php echo htmlentities($result->BrandName);?> , <?php echo htmlentities($result->VehiclesTitle);?></a></h5>
              <p class="list-price">$<?php echo htmlentities($result->PricePerDay);?></p>
          
              <ul class="features_list">
                
             <li><i class="fa fa-user" aria-hidden="true"></i><?php echo htmlentities($result->SeatingCapacity);?> seats</li>
                <li><i class="fa fa-calendar" aria-hidden="true"></i><?php echo htmlentities($result->ModelYear);?> model</li>
                <li><i class="fa fa-car" aria-hidden="true"></i><?php echo htmlentities($result->FuelType);?></li>
              </ul>
            </div>
          </div>
        </div>
 <?php }} ?>       

      </div>
    </div>
    <!--/Similar-Cars--> 
    
  </div>
</section>
<!--/Listing-detail--> 

<!--Footer -->
<?php include('includes/footer.php');?>
<!-- /Footer--> 

<!--Back to top-->
<div id="back-top" class="back-top"> <a href="#top"><i class="fa fa-angle-up" aria-hidden="true"></i> </a> </div>
<!--/Back to top--> 

<!--Login-Form -->
<?php include('includes/login.php');?>
<!--/Login-Form --> 

<!--Register-Form -->
<?php include('includes/registration.php');?>

<!--/Register-Form --> 

<!--Forgot-password-Form -->
<?php include('includes/forgotpassword.php');?>

<script src="assets/js/jquery.min.js"></script>
<script src="https://code.jquery.com/ui/1.12.1/jquery-ui.min.js"></script>
<script src="assets/js/bootstrap.min.js"></script> 
<script src="assets/js/interface.js"></script> 
<script src="assets/switcher/js/switcher.js"></script>
<script src="assets/js/bootstrap-slider.min.js"></script> 
<script src="assets/js/slick.min.js"></script> 
<script src="assets/js/owl.carousel.min.js"></script>

<script>
function validateBookingDates() {
    const fromDateInput = document.getElementById('fromdate').value;
    const toDateInput = document.getElementById('todate').value;
    
    // Parse dates from dd/mm/yyyy format
    const fromDateParts = fromDateInput.split('/');
    const toDateParts = toDateInput.split('/');
    
    if(fromDateParts.length !== 3 || toDateParts.length !== 3) {
        alert('Invalid date format. Please use dd/mm/yyyy');
        return false;
    }
    
    const fromDate = new Date(fromDateParts[2], fromDateParts[1] - 1, fromDateParts[0]);
    const toDate = new Date(toDateParts[2], toDateParts[1] - 1, toDateParts[0]);
    const today = new Date();
    today.setHours(0, 0, 0, 0);
    
    // Check if dates are valid
    if(isNaN(fromDate.getTime()) || isNaN(toDate.getTime())) {
        alert('Invalid date. Please enter valid dates.');
        return false;
    }
    
    // Check if from date is not in the past
    if(fromDate < today) {
        alert('From Date cannot be in the past. Please select today or a future date.');
        return false;
    }
    
    // Check if to date is not in the past
    if(toDate < today) {
        alert('To Date cannot be in the past. Please select today or a future date.');
        return false;
    }
    
    // Check if to date is at least 1 day after from date
    const timeDiff = toDate.getTime() - fromDate.getTime();
    const dayDiff = timeDiff / (1000 * 3600 * 24);
    
    if(dayDiff < 1) {
        alert('To Date must be at least 1 day after From Date.');
        return false;
    }
    
    return true;
}

// Initialize DatePickers
$(document).ready(function() {
    const today = new Date();
    const vhid = <?php echo $vhid; ?>;
    
    // Function to check availability
    function checkAvailability() {
        const fromdate = $('#fromdate').val();
        const todate = $('#todate').val();
        
        if(fromdate && todate) {
            $.ajax({
                type: 'POST',
                url: 'check_availability.php',
                data: {
                    vhid: vhid,
                    fromdate: fromdate,
                    todate: todate
                },
                success: function(response) {
                    $('#availability-status').html(response);
                }
            });
        }
    }
    
    $('#fromdate').datepicker({
        dateFormat: 'dd/mm/yy',
        minDate: today,
        changeMonth: true,
        changeYear: true,
        onClose: function(selectedDate) {
            if(selectedDate) {
                $('#todate').datepicker('option', 'minDate', selectedDate);
                checkAvailability();
            }
        }
    });
    
    $('#todate').datepicker({
        dateFormat: 'dd/mm/yy',
        minDate: today,
        changeMonth: true,
        changeYear: true,
        onClose: function(selectedDate) {
            if(selectedDate) {
                checkAvailability();
            }
        }
    });
});
</script>

</body>
</html>