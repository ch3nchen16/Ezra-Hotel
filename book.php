<?php include 'includes/header.php'; //this is to display the include 'connect.php'; ?>

<?php


$roomPrices = [
    "Queen Room" => 560,
    "King Room" => 670,
    "Deluxe King Room" => 850,
    "Ezra Suite" => 1200,
    "Penthouse Suite" => 5500
];

$breakfastPrices = [
	"Queen Room" => 620, // This is the total price for the room & breakfast
    "King Room" => 730,
    "Deluxe King Room" => 910,
    "Ezra Suite" => 1320,
    "Penthouse Suite" => 5740
];

//this is for the form submission action
//we need our variables
	$roomType = "";
	$checkIn = "";
	$checkOut = "";
	$nights = 0;
	$roomOption = "";
	$totalPrice = 0;
	
	$fn = "";
	$sn = "";
	$email = "";
	$phone = "";
	$address1 = "";
	$city = "";
	$country = "";
	
	$countries = ["Afghanistan", "Albania", "Algeria", "Andorra", "Angola", "Antigua & Deps", "Argentina", "Armenia", "Australia", "Austria", "Azerbaijan", "Bahamas", "Bahrain", "Bangladesh", "Barbados", "Belarus", "Belgium", "Belize", "Benin", "Bhutan", "Bolivia", "Bosnia Herzegovina", "Botswana", "Brazil", "Brunei", "Bulgaria", "Burkina", "Burundi", "Cambodia", "Cameroon", "Canada", "Cape Verde", "Central African Rep", "Chad", "Chile", "China", "Colombia", "Comoros", "Congo", "Congo {Democratic Rep}", "Costa Rica", "Croatia", "Cuba", "Cyprus", "Czech Republic", "Denmark", "Djibouti", "Dominica", "Dominican Republic", "East Timor", "Ecuador", "Egypt", "El Salvador", "Equatorial Guinea", "Eritrea", "Estonia", "Ethiopia", "Fiji", "Finland", "France", "Gabon", "Gambia", "Georgia", "Germany", "Ghana", "Greece", "Grenada", "Guatemala", "Guinea", "Guinea-Bissau", "Guyana", "Haiti", "Honduras", "Hungary", "Iceland", "India", "Indonesia", "Iran", "Iraq", "Ireland {Republic}", "Israel", "Italy", "Ivory Coast", "Jamaica", "Japan", "Jordan", "Kazakhstan", "Kenya", "Kiribati", "Korea North", "Korea South", "Kosovo", "Kuwait", "Kyrgyzstan", "Laos", "Latvia", "Lebanon", "Lesotho", "Liberia", "Libya", "Liechtenstein", "Lithuania", "Luxembourg", "Macedonia", "Madagascar", "Malawi", "Malaysia", "Maldives", "Mali", "Malta", "Marshall Islands", "Mauritania", "Mauritius", "Mexico", "Micronesia", "Moldova", "Monaco", "Mongolia", "Montenegro", "Morocco", "Mozambique", "Myanmar, {Burma}", "Namibia", "Nauru", "Nepal", "Netherlands", "New Zealand", "Nicaragua", "Niger", "Nigeria", "Norway", "Oman", "Pakistan", "Palau", "Panama", "Papua New Guinea", "Paraguay", "Peru", "Philippines", "Poland", "Portugal", "Qatar", "Romania", "Russian Federation", "Rwanda", "St Kitts & Nevis", "St Lucia", "Saint Vincent & the Grenadines", "Samoa", "San Marino", "Sao Tome & Principe", "Saudi Arabia", "Senegal", "Serbia", "Seychelles", "Sierra Leone", "Singapore", "Slovakia", "Slovenia", "Solomon Islands", "Somalia", "South Africa", "South Sudan", "Spain", "Sri Lanka", "Sudan", "Suriname", "Swaziland", "Sweden", "Switzerland", "Syria", "Taiwan", "Tajikistan", "Tanzania", "Thailand", "Togo", "Tonga", "Trinidad & Tobago", "Tunisia", "Turkey", "Turkmenistan", "Tuvalu", "Uganda", "Ukraine", "United Arab Emirates", "United Kingdom", "United States", "Uruguay", "Uzbekistan", "Vanuatu", "Vatican City", "Venezuela", "Vietnam", "Yemen", "Zambia", "Zimbabwe"];
	

	//now we need to capture each post and make sure fn goes into fn, etc..
	//note: $_ means it is built into the system (built in variable)
	//inside of $_SERVER[] we add a request method
	if($_SERVER['REQUEST_METHOD'] == 'POST')
	{
		//the variable is set to the post method of that in the form
		$roomType = $_POST["roomType"];
		$checkIn = $_POST["checkIn"];
		$checkOut = $_POST["checkOut"];
		$roomOption = $_POST["roomOption"];
		
		$fn = $_POST["fn"]; 
		$sn = $_POST["sn"]; 
		$email = $_POST["email"]; 
		$phone = $_POST["phone"];
		$address1 = $_POST["address1"];
		$city = $_POST["city"];
		$country = $_POST["country"]; 
		
		

		
		$dateCi = new DateTime($checkIn);
		$dateCo = new DateTime($checkOut);
		$duration = $dateCi->diff($dateCo); // Calculates the number of nights 
		$nights = $duration->days;
		
		$roomPrice = $roomPrices[$roomType]; // Price for "Room Only"
		$breakfastPrice = $breakfastPrices[$roomType]; // Price for "Room & Breakfast"
		if ($roomOption == "Room Only") {
		$totalPrice = $roomPrice * $nights;  // Make sure to use '=' instead of '+='
		} 
		else if ($roomOption == "Room & Breakfast") { // Get the breakfast price
		$totalPrice = $breakfastPrice * $nights;  // Sum both prices
		}
		
		$sql = "INSERT INTO guest (checkIn, checkOut, night, room, roomOption, totalPrice, fn, sn, email, phone, address1, city, country) 
            VALUES ('$checkIn', '$checkOut', '$nights', '$roomType', '$roomOption','$totalPrice', '$fn', '$sn', '$email', '$phone', '$address1', '$city', '$country')";
			
		
		$result = $con->query($sql);
		
		$checkIn = "";
		$checkOut = "";
		$nights = 0;
		$totalPrice = 0; 
		
		$fn = "";
		$sn = "";
		$email = "";
		$phone = "";
		$address1 = "";
		$city = "";
		
	}


?>

<!DOCTYPE html>
<html>
<div id="form-container">

<!-- Booking Form -->
	<div id="fm">
			<form method="post" action="book.php" >
			<h1> Book a Room </h1>
			Room Type: <br>
			<div class="input-group">
				<select name="roomType" id="roomType" required>
				<option value="">--Select a Room--</option>
				<option value="Queen Room" data-price="560">Queen Room</option>
				<option value="King Room" data-price="670">King Room</option>
				<option value="Deluxe King Room" data-price="850">Deluxe King Room</option>
				<option value="Ezra Suite" data-price="1200">Ezra Suite</option>
				<option value="Penthouse Suite" data-price="5500">Penthouse Suite</option>
				</select>
			</div>
			<br/><br/>
			
			Room Option: <br>
			<input type="radio" name="roomOption" value="Room Only" required>Room Only<br/>
			<input type="radio" name="roomOption" value="Room & Breakfast" required>Room & Breakfast<br/><br/> 
			
			Check-in Date: <br>
			<div class="input-group">
				<input type="date" name="checkIn" id="checkIn" required><br/>
			</div>
			<div class="input-group">
			Check-out Date: <br>
			<input type="date" name="checkOut" id="checkOut" required><br/>
			</div>
			<br/><br/>
		
			
	</div>

<!-- Booking Summary -->
	<div id="sm">
			<h2>Booking Summary:</h2>
			Room Type: <span id="roomTypeSum"></span>
			</br>
			Number of nights: <span id="nights"></span> <!-- Display number of nights -->
			</br></br>
			Total total booking price: €<span id="totalPrice">0.00</span> 
	</div>
	
		
</div>
	
	<!-- Personal Details Form -->
<div id="form-container">
	<div id="pd">
				<h1>Personal Details</h1>
				<div class="input-group">
					<label>Firstname</label>
					<input type="text" name="fn" value="<?php echo $fn; ?>" required>
				</div>

				<div class="input-group">
					<label>Surname</label>
					<input type="text" name="sn" value="<?php echo $sn; ?>" required>
				</div>

				<div class="input-group">
					<label>Email</label>
					<input type="Email" name="email" placeholder="Ex: name@mail.com" value="<?php echo $email; ?>" required>
				</div>

				<div class="input-group">
					<label>Phone</label>
					<input type="text" name="phone" placeholder="Ex: +1234567890" pattern="^\+?[0-9]*$"  maxlength="15" value="<?php echo $phone; ?>" required> 
					<!-- The pattern ensures the user only enters + and numbers -->
				</div>

				<div class="input-group">
					<label>Address Line 1</label>
					<input type="text" name="address1" value="<?php echo $address1; ?>" required>
				</div>

				<div class="input-group">
					<label>City</label>
					<input type="text" name="city" value="<?php echo $city; ?>" required>
				</div>

				<div class="input-group">
					<label>Country</label>
					<select name="country" id="country" required>
						<option value="">--Select a Country--</option>
						<?php
						foreach ($countries as $country) {
							echo "<option value=\"$country\">$country</option>";
						}
						?>
					</select><br/><br/>
				
				</div>
			</div>
				<!-- Transaction Form -->
	<div id="tm">
			<h1>Transaction Details</h1>
			<div class="input-group">
				<label>Card Number</label>
				<input type="text" name="card" id="card" maxlength="19" placeholder="Ex: 0123456789101112" pattern="[0-9\s]{13,19}" required />
				</div>
				
				<div class="input-group">
					<label>CVV</label>
					<input type="text" name="cvv" id="cvv" maxlength="4" placeholder="Ex: 012" pattern="\d{3,4}" required> <!-- Most cards have a 3 digit cvv but 
					American Express has 4 (CID)	-->
				</div>
				
				<div class="input-group">
					<label>Expiry Date</label>
					<input type="text" name="expiryDate" id="expiryDate" placeholder="MM/YY" maxlength="5" required>
				</div>
	
				<input type="submit" value="Guarantee your booking" name="book_room">
			</form>
			</br></br>
			<p>Already a member? <a href="login.php">Log in</a> to see booking details or check your email</p>
			<p>Not yet a member? <a href="register.php">Sign up</a> for exclusive deals and promotions</p>
			

	</div>

	</div>
	

				
				




<script>
    // Form elements
    const roomTypeElement = document.getElementById('roomType');
	const roomTypeSumElement = document.getElementById('roomTypeSum'); //We created a new element for displaying the room type because roomType is a 'select' element, it interferes with the dropdown box
    const checkInElement = document.getElementById('checkIn');
    const checkOutElement = document.getElementById('checkOut');
    const totalPriceElement = document.getElementById('totalPrice');
	const nightsElement = document.getElementById('nights'); // Displays the number of nights

    // Define room and breakfast prices
    const roomPrices = <?php echo json_encode($roomPrices); ?>;
    const breakfastPrices = <?php echo json_encode($breakfastPrices); ?>;

    // Function to calculate and update the total price
    function updateTotalPrice() {
        const roomType = roomTypeElement.value; // Get the value of the selected room type
        const roomPrice = parseFloat(roomPrices[roomType]); // Get room price
        const breakfastPrice = parseFloat(breakfastPrices[roomType]); // Get breakfast price
        
        const checkInDate = new Date(checkInElement.value);
        const checkOutDate = new Date(checkOutElement.value);

        if (!isNaN(checkInDate) && !isNaN(checkOutDate) && checkOutDate > checkInDate) {
            const timeDifference = checkOutDate - checkInDate;
            const nights = timeDifference / (1000 * 60 * 60 * 24); // Calculate the number of nights

            let totalPrice = 0;

            // Calculate total price based on room option
            const roomOption = document.querySelector('input[name="roomOption"]:checked').value;
            if (roomOption === "Room Only") {
                totalPrice = roomPrice * nights; // Room only
            } else if (roomOption === "Room & Breakfast") {
                totalPrice = breakfastPrice * nights; // Room & Breakfast total
            }

            // Update the total price in the form
			roomTypeSumElement.innerText = roomType;//displays the room type
			nightsElement.innerText = nights; // Update the number of nights
            totalPriceElement.innerText = totalPrice.toFixed(2);
        } else {
			roomTypeSumElement.innerText = "";
			nightsElement.innerText = ""; // Reset nights
            totalPriceElement.innerText = "0.00"; // Reset if no valid date range
			
        }
    }

    // Event listeners to update total price when the user makes changes
    roomTypeElement.addEventListener('change', updateTotalPrice);
    checkInElement.addEventListener('change', updateTotalPrice);
    checkOutElement.addEventListener('change', updateTotalPrice);
    document.querySelectorAll('input[name="roomOption"]').forEach(radio => {
        radio.addEventListener('change', updateTotalPrice);
    });
	
</script>



<?php include 'includes/footer.php';
 
