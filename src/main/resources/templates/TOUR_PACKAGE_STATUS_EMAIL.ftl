<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Tour and Package Status Notification</title>
</head>
<body>

<#if status == "APPROVED">
    <p>Dear Dmc,</p>

    <p>Congratulations! Your Tour and Package titled <strong>"${pkgName}"</strong> has been <strong>APPROVED</strong> by the Fastay's Admin team.</p>

    <p>Your listing is now live on the Fastay's platform. Travelers can now view and book your offering.</p>

    <p><strong>Manage your packages here:</strong> <a href="${dmcUrl}">Fastays Dmc Portal</a></p>

    <p>We wish you many successful bookings!</p>

<#elseif status == "REJECTED">
    <p>Dear Dmc,</p>

    <p>We regret to inform you that your Tour and Package titled <strong>"${pkgName}"</strong> has been <strong>REJECTED</strong> after review by the Fastay's Admin team.</p>

    <p><strong>Reason For Rejection:</strong> ${remark}.</p>

    <p>For feedback or clarification, please reach out to our support team at <a href="${customerSupportUrl}">info@fastays.com</a>.</p>

    <p>Thank you for your submission, and we encourage you to update and resubmit the package if needed.</p>
</#if>

<p>Best regards,<br>
Team Fastays</p>

<p><strong>CONFIDENTIALITY / DISCLAIMER NOTICE:</strong> The information in this message is confidential and may be legally privileged. It is intended solely for the addressee.
If you are not the intended recipient and have received this communication in error, please notify the sender immediately, delete the message, and destroy any copies of it.
Views and opinions expressed in this communication do not necessarily represent those of Fastays.</p>

</body>
</html>
