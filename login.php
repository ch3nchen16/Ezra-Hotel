<?php include 'includes/header.php' ?>

<!DOCTYPE html>
<html>
<head>
  <title>Login</title>
  <link rel="stylesheet" type="text/css" href="style.css">
</head>
<body>
 
<div id="form-container">	
<!-- Log in Form -->
	<div id="lf">
	<h1>Login Form</h1>
	  <form method="post" action="login.php">
		<?php include('errors.php'); ?>
		<div class="input-group">
			<label>Email</label>
			<input type="text" name="email" >
		</div>
		<div class="input-group">
			<label>Password</label>
			<input type="password" name="password">
		</div>

  		<button type="submit" class="button" name="login_user">Login</button>

		<p>
			Not yet a member? <a href="register.php">Sign up</a>
		</p>
	  </form>
</div>
</div>
</body>
</html>

<?php include 'includes/footer.php' ?>