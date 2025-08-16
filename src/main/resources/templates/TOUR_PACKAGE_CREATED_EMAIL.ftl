<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Tour & Package Creation Notification</title>
</head>
<body>

    <#if approvalStatus == "IN_REVIEW">
        <p>Dear Admin,</p>
        <p>A new Tour and Package has been added by the ${dmcName}(DMC) and is currently <strong>under review</strong> by the admin team.</p>
    <#elseif approvalStatus == "APPROVED">
        <p>Dear DMC,</p>
        <p>A new tour and package has been created by the Fastay's Admin and it has been <strong>Approved</strong>.</p>
    </#if>

    <p><strong>Package Details:</strong></p>
    <ul>
        <li><strong>DMC Name: </strong>${dmcName}</li>
        <li><strong>Package Name: </strong>${pkgName}</li>
        <li><strong>Price: </strong>${price}</li>
        <#assign year = startDate[0]?c>
        <#assign month = startDate[1]?string("00")>
        <#assign day = startDate[2]?string("00")>
        <li><strong>Start Date: </strong>${year}-${month}-${day}</li>

        <#assign yearEnd = endDate[0]?c>
        <#assign monthEnd = endDate[1]?string("00")>
        <#assign dayEnd = endDate[2]?string("00")>
        <li><strong>End Date: </strong>${yearEnd}-${monthEnd}-${dayEnd}</li>
        <li><strong>Destination: </strong>${destinations?join(", ")}</li>

    </ul>

    <#if approvalStatus == "APPROVED">
        <p>You can view the tour and package in your DMC portal.</p>
    <#elseif approvalStatus == "IN_REVIEW">
        <p>A new Tour and Package submission is awaiting your review.</p>
    </#if>

    <p>Thank you,<br>
    Team Fastays</p>

    <p><strong>CONFIDENTIALITY / DISCLAIMER NOTICE:</strong> The information in this message is confidential and may be legally privileged. It is intended solely for the addressee.
    If you are not the intended recipient and have received this communication in error, please notify the sender immediately, delete the message, and destroy any copies of it.
    Views and opinions expressed in this communication do not necessarily represent those of Fastays.</p>

</body>
</html>
