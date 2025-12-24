<?php
session_start();
error_reporting(0);
include('includes/dbconnection.php');

// Include PHPMailer classes
use PHPMailer\PHPMailer\PHPMailer;
use PHPMailer\PHPMailer\Exception;

require 'PHPMailer/includes/src/Exception.php';
require 'PHPMailer/includes/src/PHPMailer.php';
require 'PHPMailer/includes/src/SMTP.php';

if (isset($_POST['submit'])) {
    $stuname = $_POST['stuname'];
    $stuemail = $_POST['stuemail'];
    $stuclass = $_POST['stuclass'];
    $gender = $_POST['gender'];
    $dob = $_POST['dob'];
    $stuid = $_POST['stuid'];
    $fname = $_POST['fname'];
    $mname = $_POST['mname'];
    $permission = $_POST['permission'];
    $connum = $_POST['connum'];
    $altconnum = $_POST['altconnum'];
    $address = $_POST['address'];
    $uname = $_POST['uname'];
    $raw_password = $_POST['password']; // মূল পাসওয়ার্ড ইমেইলে পাঠানোর জন্য
    $hashed_password = md5($raw_password);
    $image = $_FILES["image"]["name"];

    $ret = "SELECT UserName FROM tblstudent WHERE UserName = :uname OR StuID = :stuid";
    $query = $dbh->prepare($ret);
    $query->bindParam(':uname', $uname, PDO::PARAM_STR);
    $query->bindParam(':stuid', $stuid, PDO::PARAM_STR);
    $query->execute();

    if ($query->rowCount() == 0) {
        $extension = strtolower(substr($image, strrpos($image, '.')));
        $allowed_extensions = array(".jpg", ".jpeg", ".png", ".gif");

        if (!in_array($extension, $allowed_extensions)) {
            echo "<script>alert('Invalid image format. Allowed: jpg / jpeg / png / gif');</script>";
        } else {
            $newImageName = md5($image) . time() . $extension;
            move_uploaded_file($_FILES["image"]["tmp_name"], "images/" . $newImageName);

            $sql = "INSERT INTO tblstudent(StudentName, StudentEmail, StudentClass, Gender, DOB, StuID, FatherName, MotherName, ContactNumber, AltenateNumber, Address, UserName, Password, Image) 
                    VALUES (:stuname, :stuemail, :stuclass, :gender, :dob, :stuid, :fname, :mname, :connum, :altconnum, :address, :uname, :password, :image)";
            $query = $dbh->prepare($sql);
            $query->bindParam(':stuname', $stuname);
            $query->bindParam(':stuemail', $stuemail);
            $query->bindParam(':stuclass', $stuclass);
            $query->bindParam(':gender', $gender);
            $query->bindParam(':dob', $dob);
            $query->bindParam(':stuid', $stuid);
            $query->bindParam(':fname', $fname);
            $query->bindParam(':mname', $mname);
            $query->bindParam(':connum', $connum);
            $query->bindParam(':altconnum', $altconnum);
            $query->bindParam(':address', $address);
            $query->bindParam(':uname', $uname);
            $query->bindParam(':password', $hashed_password);
            $query->bindParam(':image', $newImageName);
            $query->execute();

            $LastInsertId = $dbh->lastInsertId();
            if ($LastInsertId > 0) {
                // ✅ Send Email with user ID and password
                $mail = new PHPMailer(true);
                try {
                    // SMTP server config
                    $mail->isSMTP();
                    $mail->Host       = 'smtp.gmail.com'; // SMTP Host
                    $mail->SMTPAuth   = true;
                    $mail->Username   = 'rifathossenpub19@gmail.com'; // আপনার ইমেইল
                    $mail->Password   = 'pymh zfyg thvq infr'; // অ্যাপ পাসওয়ার্ড
                    $mail->SMTPSecure = 'tls';
                    $mail->Port       = 587;

                    // Recipients
                    $mail->setFrom('rifathossenpub19@gmail.com', 'Student StudySphere');
                    $mail->addAddress($stuemail, $stuname);

                    // Email Content
                    $mail->isHTML(true);
                    $mail->Subject = 'Welcome to Student StudySphere! Registration Successful';
                    $mail->Body = "
                        <h3>Dear $stuname,</h3>
                        <p>Thank you for registering with <strong>Student StudySphere</strong>.</p>
                        <p>Your login credentials are as follows:</p>
                        <ul>
                            <li><strong>Student ID:</strong> $stuid</li>
                            <li><strong>Username:</strong> $uname</li>
                            <li><strong>Password:</strong> $raw_password</li>
                        </ul>
                        <p>You can now login to your account and start exploring your dashboard.</p>
                        <br>
                        <p>Best regards,<br><strong>Student StudySphere Team</strong></p>
                    ";

                    $mail->send();
                    echo '<script>alert("Registration successful! Email sent with login details.")</script>';
                    echo "<script>window.location.href ='add-students.php'</script>";
                } catch (Exception $e) {
                    echo "<script>alert('Registered, but email could not be sent. Mailer Error: {$mail->ErrorInfo}')</script>";
                    echo "<script>window.location.href ='add-students.php'</script>";
                }
            } else {
                echo '<script>alert("Something went wrong. Try again")</script>';
            }
        }
    } else {
        echo "<script>alert('Username or Student ID already exists');</script>";
    }
}
?>



<!DOCTYPE html>
<html lang="en">
  <head>
   
    <title>Student StudySphere|| Add Students</title>
    <!-- plugins:css -->
    <link rel="stylesheet" href="vendors/simple-line-icons/css/simple-line-icons.css">
    <link rel="stylesheet" href="vendors/flag-icon-css/css/flag-icon.min.css">
    <link rel="stylesheet" href="vendors/css/vendor.bundle.base.css">
    <!-- endinject -->
    <!-- Plugin css for this page -->
    <link rel="stylesheet" href="vendors/select2/select2.min.css">
    <link rel="stylesheet" href="vendors/select2-bootstrap-theme/select2-bootstrap.min.css">
    <!-- End plugin css for this page -->
    <!-- inject:css -->
    <!-- endinject -->
    <!-- Layout styles -->
    <link rel="stylesheet" href="css/style.css" />
    
  </head>
  <body>
    <div class="container-scroller">
      <!-- partial:partials/_navbar.html -->
     <?php include_once('includes/header.php');?>
      <!-- partial -->
      <div class="container-fluid page-body-wrapper">
        <!-- partial:partials/_sidebar.html -->
      <?php include_once('includes/sidebar.php');?>
        <!-- partial -->
        <div class="main-panel">
          <div class="content-wrapper">
            <div class="page-header">
              <h3 class="page-title"> Add Students </h3>
              <nav aria-label="breadcrumb">
                <ol class="breadcrumb">
                  <li class="breadcrumb-item"><a href="dashboard.php">Dashboard</a></li>
                  <li class="breadcrumb-item active" aria-current="page"> Add Students</li>
                </ol>
              </nav>
            </div>
            <div class="row">
          
              <div class="col-12 grid-margin stretch-card">
                <div class="card">
                  <div class="card-body">
                    <h3 class="card-title" style="text-align: center;">Add Students</h3>
                    <hr />
                   
                    <form class="forms-sample" method="post" enctype="multipart/form-data">
                       <div class="row">
                       <div class="col-6">
                            <h4>Student details</h4>
                      <hr />
                      <div class="form-group">
                        <label for="exampleInputName1">Student Name</label>
                        <input type="text" name="stuname" value="" class="form-control" required='true'>
                      </div>
                      <div class="form-group">
                        <label for="exampleInputName1">Student Email</label>
                        <input type="email" name="stuemail" value="" class="form-control" required='true'>
                      </div>
                      <div class="form-group">
                        <label for="exampleInputEmail3">Student Class</label>
                        <select  name="stuclass" class="form-control" required='true'>
                          <option value="">Select Class</option>
                         <?php 

$sql2 = "SELECT * from    tblclass ";
$query2 = $dbh -> prepare($sql2);
$query2->execute();
$result2=$query2->fetchAll(PDO::FETCH_OBJ);

foreach($result2 as $row1)
{          
    ?>  
<option value="<?php echo htmlentities($row1->ID);?>"><?php echo htmlentities($row1->ClassName);?> <?php echo htmlentities($row1->Section);?></option>
 <?php } ?> 
                        </select>
                      </div>
                      <div class="form-group">
                        <label for="exampleInputName1">Gender</label>
                        <select name="gender" value="" class="form-control" required='true'>
                          <option value="">Choose Gender</option>
                          <option value="Male">Male</option>
                          <option value="Female">Female</option>
                        </select>
                      </div>
                      <div class="form-group">
                        <label for="exampleInputName1">Date of Birth</label>
                        <input type="date" name="dob" value="" class="form-control" required='true'>
                      </div>
                     
                      <div class="form-group">
                        <label for="exampleInputName1">Student ID</label>
                        <input type="text" name="stuid" value="" class="form-control" required='true'>
                      </div>
                      <div class="form-group">
                        <label for="exampleInputName1">Student Photo</label>
                        <input type="file" name="image" value="" class="form-control" required='true'>
                      </div>
                    </div>
                     <div class="col-6">
                      <h4>Parents/Guardian's details</h4>
                      <hr />
                      <div class="form-group">
                        <label for="exampleInputName1">Father's Name</label>
                        <input type="text" name="fname" value="" class="form-control" required='true'>
                      </div>
                      <div class="form-group">
                        <label for="exampleInputName1">Mother's Name</label>
                        <input type="text" name="mname" value="" class="form-control" required='true'>
                      </div>
                      <div class="form-group">
                        <label for="exampleInputName1">Contact Number</label>
                        <input type="tel" name="connum" value="" class="form-control" required='true' maxlength="14" pattern="[0-9]+">
                      </div>
                      <div class="form-group">
                        <label for="exampleInputName1">Alternate Contact Number</label>
                        <input type="text" name="altconnum" value="" class="form-control" required='true' maxlength="14" pattern="[0-9]+">
                      </div>
                      <div class="form-group">
                        <label for="exampleInputName1">Address</label>
                        <textarea name="address" class="form-control" required='true'></textarea>
                      </div>
                    </div>
                  </div>
<h4>Login details</h4>
<div class="form-group">
                        <label for="exampleInputName1">User Name</label>
                        <input type="text" name="uname" value="" class="form-control" required='true'>
                      </div>
                      <div class="form-group">
                        <label for="exampleInputName1">Password</label>
                        <input type="Password" name="password" value="" class="form-control" required='true'>
                      </div>
                      <button type="submit" class="btn btn-primary mr-2" name="submit">Add</button>
                     
                    </form>
                  </div>
                </div>
              </div>
            </div>
          </div>
          <!-- content-wrapper ends -->
          <!-- partial:partials/_footer.html -->
         <?php include_once('includes/footer.php');?>
          <!-- partial -->
        </div>
        <!-- main-panel ends -->
      </div>
      <!-- page-body-wrapper ends -->
    </div>
    <!-- container-scroller -->
    <!-- plugins:js -->
    <script src="vendors/js/vendor.bundle.base.js"></script>
    <!-- endinject -->
    <!-- Plugin js for this page -->
    <script src="vendors/select2/select2.min.js"></script>
    <script src="vendors/typeahead.js/typeahead.bundle.min.js"></script>
    <!-- End plugin js for this page -->
    <!-- inject:js -->
    <script src="js/off-canvas.js"></script>
    <script src="js/misc.js"></script>
    <!-- endinject -->
    <!-- Custom js for this page -->
    <script src="js/typeahead.js"></script>
    <script src="js/select2.js"></script>
    <!-- End custom js for this page -->
  </body>
</html>
