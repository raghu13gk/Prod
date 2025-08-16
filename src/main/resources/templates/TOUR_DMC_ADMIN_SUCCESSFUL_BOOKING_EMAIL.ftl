<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <title>New Package Booking Notification</title>
</head>
<body>

  <p>Dear ${dmcName},</p>

  <p>We are pleased to inform you that a new travel package has been successfully booked by a user through <strong>Fastays</strong>.</p>

  <p><strong>Booking Details:</strong></p>
  <ul>
    <li><strong>Customer Name:</strong> ${username}</li>
    <li><strong>Package Name:</strong> ${tourName}</li>
    <li><strong>startDate:</strong> ${startDate}</li>
    <li><strong>endDate:</strong> ${endDate}</li>
    <li><strong>Number of Travelers:</strong> ${travelerCount}</li>
    <li><strong>Booking ID:</strong> ${bookingId}</li>
    <li><strong>baseFare:</strong> ${baseFare}</li>
    <li><strong>Booking Date:</strong> ${bookingDate}</li>
  </ul>

  <p>Please begin the necessary arrangements to ensure a smooth travel experience for the customer.</p>

  <p>For any questions or to manage this booking, you can log in to the portal here:
    <a href="${dmcUrl}">Fastays Dmc Portal</a>
  </p>

  <p>Thank you for your prompt attention.</p>

  <p>Best Regards,<br>
  Team Fastays</p>

  <hr>

  <p><strong>CONFIDENTIALITY / DISCLAIMER NOTICE:</strong> The information in this e-mail is confidential and may be legally privileged.
  It is intended solely for the addressee. If you are not the intended recipient and have received this communication in error,
  please notify the sender immediately by return e-mail, delete the e-mail, and destroy any copies of it. Fastays allows reasonable
  personal use of the e-mail system. Views and opinions expressed in this communication do not necessarily represent those of Fastays.</p>

</body>
</html>
