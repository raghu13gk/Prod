<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Flight Booking Failed</title>
</head>
<body>

         <p>Dear ${metadata.passengers[0].firstName!"not provided"} ${metadata.passengers[0].lastName!"not provided"},</p>

        <p>Thank you for choosing Fastays for your Flight Booking.</p>

        <p>We regret to inform you that while your payment has been successfully processed, your flight booking could not be completed due to unforeseen circumstances.</p>

        <p>Your refund will be processed within 3 to 5 business days.</p>

        <p>For further assistance, please contact our Customer Support team at <a href="${customerSupportUrl}">Customer Support</a>.</p>

        <p>We sincerely apologize for the inconvenience caused and appreciate your patience.</p>

        <p>Best Regards,<br>
           Team Fastays</p>

        <p>Please log on to the website <a href="${customerSupportUrl}">Fastays</a> to manage your booking and refund process.</p>

        <p><strong>CONFIDENTIALITY / DISCLAIMER NOTICE:</strong> The information in this e-mail is confidential and may be legally privileged. It is intended solely for the addressee.
                    If you are not the intended recipient and have received this communication in error, please notify the sender immediately by return e-mail, delete the e-mail, and destroy any copies of it.
                    Fastays allows reasonable personal use of the e-mail system. Views and opinions expressed in this communication do not necessarily represent those of Fastays.</p>

</body>
</html>
