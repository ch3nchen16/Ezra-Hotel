<?php include 'includes/header.php'; ?>
<!Doctype html>
<html>
<div id="form-container">

<!-- Contact Form -->
	<div id="cf">
	<form method="post" action="contact.php"> 
	<h1>Contact Us</h1>
		<div class="input-group">
			<label>Name</label>
			<input type="text" name="name" required >
		</div>
	
	
		<div class="input-group">
			<label>Email</label>
			<input type="Email" name="email" >
		</div>
		
		<div class="input-group">
			<label>Subject</label>
				<input type="text" name="subject" required>
		</div>
		
		<div class="input-group">
			<label>Message</label>
				<input type="text" name="message" required>
		</div>
		
		</br>
	
		<div>
			<div>
				<button type="submit"name="contact_user" class="button">Submit</button>
			</div>
		</div>

	</form>
</div>
</div>
</html>







<?php include 'includes/footer.php'; ?>