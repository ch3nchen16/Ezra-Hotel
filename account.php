<?php include 'includes/header.php'; ?>
<?php

if (!isset($_SESSION['email'])) {
    header('location: login.php');
    exit();
	}

$email = $_SESSION['email'];

// Fetch guest information matching the email
$query = "SELECT * FROM guest WHERE email='$email'";
$result = mysqli_query($db, $query);
?>

<!DOCTYPE html>
<html>
<head>
    <title>Guest Information</title>
    <link rel="stylesheet" type="text/css" href="style.css">
</head>
<body>
<div id="form-container">

<!-- Booking Form -->
	<div id="guest-info">
    <div class="header">
        <h1>Your Guest Information</h1>
    </div>


    <?php if (mysqli_num_rows($result) > 0): ?>
	<table>
		<thead>
				<tr>
						<td>Guest ID</td>
						<td>Firstname</td>
						<td>Surname</td>
						<td>Email</td>
						<td>Phone</td>
						<td>Check In</td>
						<td>Check Out</td>
						<td>Room Type</td>
						<td>Room Option</td>
				</tr>
		</thead>
        
            <?php while($row = $result->fetch_assoc()) 
			{
				?>
			<tbody>
				<tr>
                    <td><?= $row ['guestId']; ?></td>
                    <td><?= $row['fn']; ?></td>
					<td><?= $row['sn']; ?></td>
					<td><?= $row['email']; ?></td>
					<td><?= $row['phone']; ?></td>
                    <td><?= $row['checkIn']; ?></td>
					<td><?= $row['checkOut']; ?></td>
                    <td><?= $row['room']; ?></td>
					<td><?= $row['roomOption']; ?></td>
					
				
                </tr>
				
			</tbody>
            <?php // we need this to close off the while loop
				}  
				?>
        </table>
    <?php else: ?>
        <p>No guest information. <a href="book.php" class="button">Book Now</a></p>
    <?php endif; ?>

    <a href="index.php" class="button">Logout</a>
</div>
</div>
</body>
</html>
<?php include 'includes/footer.php'; ?>