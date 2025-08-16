<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>DMC Profile Update Notification</title>
</head>
<body>

    <#if approvalStatus == "APPROVED">
        <p>Dear ${name},</p>
        <p>Your DMC profile has been successfully updated by the Fastays Admin team.</p>
        <p>You may now access all platform features and manage your account.</p>
    <#elseif approvalStatus == "IN_REVIEW">
        <p>Dear Admin,</p>
        <p>This is to inform you that the DMC profile for <strong>${name}</strong> has been updated and is now pending your review.</p>
        <p>Please log in to the portal to review and approve the changes.</p>
    </#if>

    <p><strong>DMC Portal:</strong> <a href="${dmcUrl}">Fastays Dmc Portal</a></p>
    <p><strong>Username:</strong> ${name}</p>
    <p><strong>Phone Number:</strong> ${phoneNumber}</p>

    <#if approvalStatus == "IN_REVIEW">
        <p>The profile is currently awaiting your approval.</p>
    <#else>
        <p>All updates have been successfully and activated.</p>
    </#if>

    <p>Thank you,<br>
    Team Fastays</p>

    <p><strong>CONFIDENTIALITY / DISCLAIMER NOTICE:</strong> The information in this message is confidential and may be legally privileged. It is intended solely for the addressee.
    If you are not the intended recipient and have received this communication in error, please notify the sender immediately, delete the message, and destroy any copies of it.
    Views and opinions expressed in this communication do not necessarily represent those of Fastays.</p>

</body>
</html>
