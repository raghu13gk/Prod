<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>DMC Profile Notification</title>
</head>
<body>

<#if approvalStatus == "IN_REVIEW">
    <p>Dear ADMIN,</p>

    <p>DMC profile is in pending on the Fastays DMC Portal, please review and give your valuable feedback.</p>

    <p><strong>ADMIN Portal:</strong> <a href="${adminUrl}">Fastays Admin Portal</a></p>

    <p>Please log in and complete the DMC Approval.</p>
<#else>
    <p>Dear DMC,</p>

    <p>Your DMC profile has been successfully created on the Fastays DMC Portal by Fastays Admin.</p>

    <p><strong>DMC Portal:</strong> <a href="${dmcUrl}">Fastays Dmc Portal</a></p>
    <p><strong>Username:</strong> ${name}</p>
    <p><strong>Password:</strong> ${password}</p>

    <p>You can now log in and start managing your account.</p>
</#if>

<p>Thank you,<br>
Team Fastays</p>

<p><strong>CONFIDENTIALITY / DISCLAIMER NOTICE:</strong> The information in this message is confidential and may be legally privileged. It is intended solely for the addressee.
If you are not the intended recipient and have received this communication in error, please notify the sender immediately, delete the message, and destroy any copies of it.
Views and opinions expressed in this communication do not necessarily represent those of Fastays.</p>

</body>
</html>
