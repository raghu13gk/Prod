<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Hotel Cancellation Confirmation</title>
</head>
<body>

<p>Dear ${firstName!"not provided"},</p>

<p>We regret to inform you that your hotel booking with reference number <strong>${bookingId?replace(",", "")!"not provided"}</strong> has been cancelled as per your request.</p>

<p>Please find the details of your refund and cancellation charges below:</p>


<p>Your refund will be processed within the next 3 to 5 business days. If you have any questions or require further assistance, please do not hesitate to contact us.</p>

<p>For any queries or feedback, please visit <a href="${customerSupportUrl}">Customer Support</a>.</p>

<p>We hope to serve you again in the future and thank you for choosing Fastays.</p>

<p>Best Regards,<br>
    Team Fastays</p>

<p>Please log on to the website <a href="${customerUrl}">Fastays</a> to manage your booking.</p>

<p><strong>CONFIDENTIALITY / DISCLAIMER NOTICE:</strong> The information in this e-mail is confidential and may be legally privileged. It is intended solely for the addressee.
    If you are not the intended recipient and have received this communication in error, please notify the sender immediately by return e-mail, delete the e-mail, and destroy any copies of it.
    Fastays allows reasonable personal use of the e-mail system. Views and opinions expressed in this communication do not necessarily represent those of Fastays.</p>


</body>
</html>