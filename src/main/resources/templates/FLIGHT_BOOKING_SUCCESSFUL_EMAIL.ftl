<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Flight Booking Confirmation</title>
</head>
<body>


            <p>Dear ${childBookings[0].bookingDetails.passengers[0].name},</p>

         <p>Thank you for using our Fastays booking service.</p>

             <p>Please find attached your electronic ticket receipt. You will need to carry a printout of the ticket receipt along with a valid photo identification to gain entry to the airport.</p>

             <p>Kindly ensure that all documents required for your travel are in order. Incomplete or inadequate documents may lead to denied entry into the airport and/or denied boarding. Please note that Fastays will not be liable for incomplete documentation.</p>

             <p>For any queries or feedback, please visit <a href="${customerSupportUrl}">Customer Support</a>.</p>

             <p>We look forward to welcoming you on board, and thank you for choosing Fastays!</p>


         <p>Best Regards,<br>
         Team Fastays</p>

         <p>Please log on to the website <a href="${customerUrl}">Fastays</a> to manage your booking.</p>

         <p><strong>CONFIDENTIALITY / DISCLAIMER NOTICE:</strong> The information in this e-mail is confidential and may be legally privileged. It is intended solely for the addressee.
          If you are not the intended recipient and have received this communication in error, please notify the sender immediately by return e-mail, delete the e-mail, and destroy any copies of it.
          Fastays allows reasonable personal use of the e-mail system. Views and opinions expressed in this communication do not necessarily represent those of Fastays.</p>

</body>
</html>