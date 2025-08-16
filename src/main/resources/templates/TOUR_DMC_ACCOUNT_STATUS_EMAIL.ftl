<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>DMC Approval Status Notification</title>
</head>
<body>

<#if approvalStatus == "APPROVED">
    <p>Dear ${name},</p>

    <p>Congratulations! Your DMC profile has been <strong>APPROVED</strong> by the Fastay's Admin team.</p>

    <p>You can now log in to the Fastay's DMC Portal and start managing your profile and bookings.</p>

    <p><strong>Portal:</strong> <a href="${dmcUrl}">Fastays Dmc Portal</a></p>

    <p>We look forward to working with you!</p>

<#elseif approvalStatus == "REJECTED">
    <p>Dear ${name},</p>

    <p>We regret to inform you that your DMC profile has been <strong>REJECTED</strong> after a thorough review by the Fastay's Admin team.</p>

    <p><strong>Reason For Rejection:</strong> ${remark}.</p>

    <p>If you have any questions or would like to request reconsideration, feel free to contact us at <a href="${customerSupportUrl}">info@fastays.com</a>.</p>

    <p>Thank you for your interest in joining the Fastay's platform.</p>
</#if>

<p>Best regards,<br>
Team Fastays</p>

<p><strong>CONFIDENTIALITY / DISCLAIMER NOTICE:</strong> The information in this message is confidential and may be legally privileged. It is intended solely for the addressee.
If you are not the intended recipient and have received this communication in error, please notify the sender immediately, delete the message, and destroy any copies of it.
Views and opinions expressed in this communication do not necessarily represent those of Fastays.</p>

</body>
</html>
