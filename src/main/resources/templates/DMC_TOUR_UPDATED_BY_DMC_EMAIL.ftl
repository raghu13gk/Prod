<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>DMC Tour Update Notification</title>
</head>
<body>

    <p>Dear Admin,</p>

    <p>This is to inform you that <strong>${dmcName}</strong> (DMC) has updated the details of one of their tour packages on the <strong>Fastays DMC Portal</strong>.</p>

    <p><strong>Tour Update Summary:</strong></p>
    <ul>
        <li><strong>Tour Name:</strong> ${tourName}</li>
        <li><strong>Updated Field(s):</strong>
            <#if updatedFields?? && updatedFields?size gt 0>
                <ul>
                    <#list updatedFields as field>
                        <li>${field}</li>
                    </#list>
                </ul>
            <#else>
                None specified
            </#if>
        </li>
        <li><strong>Updated On:</strong> ${updatedOn}</li>
    </ul>

    <p>Please log in to the admin dashboard to review the updated tour.</p>

    <p>Admin Portal: <a href="${adminUrl}">Fastays</a></p>

    <p>Thank you,<br>
    Team Fastays</p>

    <hr>

    <p><strong>CONFIDENTIALITY / DISCLAIMER NOTICE:</strong> The information in this e-mail is confidential and may be legally privileged. It is intended solely for the addressee.
    If you are not the intended recipient and have received this communication in error, please notify the sender immediately by return e-mail, delete the e-mail, and destroy any copies of it.
    Fastays allows reasonable personal use of the e-mail system. Views and opinions expressed in this communication do not necessarily represent those of Fastays.</p>

</body>
</html>
