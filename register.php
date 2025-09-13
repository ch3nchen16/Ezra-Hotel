<?php include 'includes/header.php' ?>
<?php 
	
	$email = "";
	$password = "";
	
?>

<!DOCTYPE html>
<html>
<head>
  <title>Registration</title>
  <link rel="stylesheet" type="text/css" href="style.css">
</head>
<body>
  <div class="header">
  </div>
<div id="form-container">	
<!-- Registration Form -->
	<div id="rf">
		  <form method="post" action="register.php">
		  <h1>Registration Form</h1>
		  </br>
			<?php include('errors.php'); ?>
			<div class="input-group">
			  <label>Email</label>
			  <input type="email" name="email" value="<?php echo $email; ?>">
			</div>
			<div class="input-group">
			  <label>Password</label>
			  <input type="password" name="password_1">
			</div>
			<div class="input-group">
			  <label>Confirm password</label>
			  <input type="password" name="password_2">
			</div>
				<input type="submit" value="Register now" name="reg_user">
			</form>
			<p>
				Already a member? <a href="login.php">Sign in</a>
			</p>
		  </form>
	</div>
 </div> <!-- ending div for form container -->
</body>
</html>
<?php include 'includes/footer.php';