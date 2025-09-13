<?php include 'includes/header.php'; //this is to display the include 'connect.php'; ?>

<!DOCTYPE html>
<html>
	<body>
		<div id="welcome">
			</br>
			<h1>Welcome to Ezra Hotel</h1>
			<p>Your comfort is our priority.</p>
			<a href="book.php" class="button">Book a Room Now</a>
		</div>

		<div class="slideshow-container">

		<div class="mySlides fade">
		  <div class="numbertext">1 / 3</div>
		  <img src="images/hotel.png" style="width:100%">
		  <div class="text">Ezra Hotel</div>
		</div>

		<div class="mySlides fade">
		  <div class="numbertext">2 / 3</div>
		  <img src="images/lobby.png" style="width:100%">
		  <div class="text">Lobby</div>
		</div>

		<div class="mySlides fade">
		  <div class="numbertext">3 / 3</div>
		  <img src="images/dining.png" style="width:100%">
		  <div class="text">Restaurant</div>
		</div>


		</div>
		<br>

		<div style="text-align:center">
		  <span class="dot" onclick="currentSlide(1)"></span> 
		  <span class="dot" onclick="currentSlide(2)"></span> 
		  <span class="dot" onclick="currentSlide(3)"></span> 
		</div>
	
			
	</body>
	
	
</html>

<script>
//JavaScript for a slide show
	let slideIndex = 0;
	showSlides();


	//Function to show the slides
	function showSlides() {
	  let i;
	  let slides = document.getElementsByClassName("mySlides");
	  let dots = document.getElementsByClassName("dot");

	  //This hide all slides
	  for (i = 0; i < slides.length; i++) {
		slides[i].style.display = "none";
	  }

	  slideIndex++;
	  if (slideIndex > slides.length) { slideIndex = 1 } // Loop back to the first slide

	  slides[slideIndex - 1].style.display = "block";
	  slides[slideIndex - 1].classList.add('fade');

	  for (i = 0; i < dots.length; i++) {
		dots[i].className = dots[i].className.replace(" active", "");
	  }
	  dots[slideIndex - 1].className += " active";

	  //Set a timeout to go to the next slide after 1.5 seconds
	  setTimeout(showSlides, 1500); 
	}

</script>

<?php include 'includes/footer.php';

