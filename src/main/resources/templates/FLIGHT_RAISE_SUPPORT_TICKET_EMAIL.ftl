<!DOCTYPE html>
<html>
<head>
  <meta charset="UTF-8">
  <title>Support Request Email</title>
</head>
<body style="font-family: Arial, sans-serif; font-size: 14px; color: #333; line-height: 1.6;">
  <p>Dear TBO Support Team,</p>

  <p>
    Our <strong>Flight Cancellation</strong> request is in <strong>pending</strong> state with
    <code>changeRequestStatus = ${bookingsCancelled[0].ChangeRequestStatus!"-"}</code>, please resolve it from your end, and also please provide us the refund amount for each booking ID.
  </p>

  <table style="border-collapse: collapse; width: 100%; margin-top: 20px;">
    <thead>
      <tr style="background-color: #f2f2f2;">
        <th style="border: 1px solid #ddd; padding: 10px; text-align: left;">Booking ID</th>
        <th style="border: 1px solid #ddd; padding: 10px; text-align: left;">Ticket IDs</th>
        <th style="border: 1px solid #ddd; padding: 10px; text-align: left;">Change Request ID</th>
        <th style="border: 1px solid #ddd; padding: 10px; text-align: left;">Change Request Status</th>
      </tr>
    </thead>
    <tbody>
      <#list bookingsCancelled as booking>
      <tr>
        <td style="border: 1px solid #ddd; padding: 10px;">${booking.bookingId?c!"-"}</td>
        <td style="border: 1px solid #ddd; padding: 10px;">
          <#list booking.ticketIds as ticket>
            ${ticket?c}<#if ticket_has_next>, </#if>
          </#list>
        </td>
        <td style="border: 1px solid #ddd; padding: 10px;">${booking.ChangeRequestId!"-"}</td>
        <td style="border: 1px solid #ddd; padding: 10px;">${booking.ChangeRequestStatus!"-"}</td>
      </tr>
      </#list>
    </tbody>
  </table>

  <div style="margin-top: 30px;">
    <h3>Request:</h3>
    <pre style="background: #f9f9f9; padding: 10px; border: 1px solid #ddd; white-space: pre-wrap;">
    <#list cancellationRequests as req>
      ${req}
    </#list>
    </pre>

    <h3>Response:</h3>
    <pre style="background: #f9f9f9; padding: 10px; border: 1px solid #ddd; white-space: pre-wrap;">
${cancellationResponses}
    </pre>
  </div>

  <p style="margin-top: 30px;">
    Thank you,<br>
    <strong>Team Fastays</strong>
  </p>
</body>
</html>