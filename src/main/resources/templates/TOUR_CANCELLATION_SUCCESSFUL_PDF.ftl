<!DOCTYPE html>

<html lang="en">

<head>

    <title>Fastays</title>
    <meta name="x-apple-disable-message-reformatting"/>
    <meta http-equiv="Content-Type" content="text/html; charset=UTF-8"/>
    <meta http-equiv="X-UA-Compatible" content="IE=edge"/>
    <meta name="viewport" content="width=device-width, initial-scale=1.0"/>
    <meta name="x-apple-disable-message-reformatting"/>
    <meta http-equiv="Content-Type" content="text/html; charset=UTF-8"/>
    <meta http-equiv="X-UA-Compatible" content="IE=edge"/>
    <meta name="viewport" content="width=device-width, initial-scale=1.0"/>



    <style>

        body {

font-family: Arial, sans-serif;

max-width: 900px;

margin: 20px auto;

padding: 20px;

background-color: #f5f5f5;

line-height: 1.4;

}

        table {

width: 100%;

border-collapse: collapse;

margin: 20px 0;

}

        td, th {

text-align: left;

padding: 8px;

vertical-align: top;

}

.details {

margin-bottom: 20px;

}

.details td {

padding: 5px;

}

.details .left-column {

width: 50%;

}

.details .right-column {

width: 50%;

}

.route {

font-size: 14px;

}

th {

color: #004080;

font-size: 14px;

}

td {

font-size: 15px;

}

.main-title{
color: #004080;
}

</style>

</head>

<body>

<div style="text-align: center; margin-top: -38px; margin-bottom: 2px;">
    <img src="/Fastays.png" alt="Logo"  style="width: 750px; height: auto;" />
</div>

<table class="details" style="width: 100%; table-layout: fixed; margin-top: 0; margin-bottom: 5px;">
    <tr>
        <td class="left-column" style="text-align: left; padding: 2px 5px 0 5px; font-family: Arial, sans-serif; font-size: 12px;">
    <table style="width: 100%; border-collapse: collapse; margin-top: 0; margin-bottom: 0;">
        <tr>
            <td style="padding: 2px 4px; font-weight: bold; width: 40%;">Passenger:</td>
            <td style="padding: 2px 4px;">${firstPassengerName!"Not Provided"}</td>
        </tr>
        <tr>
            <td style="padding: 2px 4px; font-weight: bold;">Booking ID:</td>
            <td style="padding: 2px 4px;">${(bookingReference!"Not Provided")?replace(",", "")}</td>
        </tr>
        <tr>
            <td style="padding: 2px 4px; font-weight: bold;">Tour &amp; Package:</td>
            <td style="padding: 2px 4px;">${tourName!"Not Provided"} - ${packageName!"Not Provided"}</td>
        </tr>
        <tr>
            <td style="padding: 2px 4px; font-weight: bold;">Traveler Dates:</td>
            <td style="padding: 2px 4px;">${startDate!"N/A"} - ${endDate!"N/A"} (${days!"0"} Days / ${nights!"0"} Nights)</td>
        </tr>
    </table>
</td>


        <td class="right-column" style="text-align: right; padding: 5px;">

            <p style="margin: 0; padding: 0;">Issuing office: ${airportName!"not provided"}, ${cityName!"not provided"}, ${country!"not provided"}</p>

           <p style="margin: 0; padding: 0;">Date of Issue:<strong>
                <#if dateOfIssue??>
                    <#assign issueDateParsed = dateOfIssue?date("MMM,dd,yyyy")>
                    ${issueDateParsed?string("d MMM yyyy")}
                <#else>
                    not provided
                </#if>
               </strong>
          </p>
        </td>
    </tr>
</table>

<div>
  <table style="
    width: 100%;
    background-color: white;
    border-radius: 8px;
    box-shadow: 0px 4px 10px rgba(0, 0, 0, 0.1);
    border-spacing: 0;
    border-collapse: collapse;
    margin: 8px 0;
    font-family: Arial, sans-serif;
  ">
    <thead>
      <tr>
        <th colspan="4" style="
          text-align: left;
          font-size: 18px;
          font-weight: bold;
          padding: 10px;
          color: #004080;
        ">
          PASSENGER DETAILS
        </th>
      </tr>
      <tr style="color: #333;">
        <th style="padding: 6px 6px 6px 20px; text-align: left; font-size: 14px; width: 15%;">Sr No.</th>
        <th style="padding: 6px; text-align: left; font-size: 14px; width: 28%;">Name</th>
        <th style="padding: 6px; text-align: left; font-size: 14px; width: 32%; position: relative; left: -10px;">Email</th>
        <th style="padding: 6px; text-align: left; font-size: 14px; width: 25%;">Phone</th>
      </tr>
    </thead>
    <tbody>
<#list passengers as passenger>
  <tr>
    <td style="padding: 6px 6px 6px 20px; font-size: 14px; color: #333; width: 15%;">${passenger?index + 1}</td>
    <td style="padding: 6px; font-size: 14px; color: #333; width: 30%;">${passenger.passengerName!"Not provided"}</td>
    <td style="padding: 6px; font-size: 14px; color: #333; width: 30%;">${passenger.passengerEmail!"Not provided"}</td>
    <td style="padding: 6px; font-size: 14px; color: #333; width: 25%;">${passenger.passengerPhone!"Not provided"}</td>
  </tr>
</#list>
    </tbody>
  </table>
</div>


<div>
    <table style="
        width: 100%;
        border-spacing: 1px; /* Reduced spacing */
        border-collapse: separate;
        table-layout: fixed;
        margin-bottom: 5px;
              margin-top: 2px;
    ">
        <tr>
            <!-- Boarding Point Details -->
            <td style="width: 50%; vertical-align: top; padding-right: 5px;">
                <table style="
                    width: 100%;
                    background-color: white;
                    border-radius: 8px;
                    padding: 8px;
                    box-shadow: 0px 4px 10px rgba(0, 0, 0, 0.1);
                    border-spacing: 0;
                    border-collapse: collapse;
                    min-height: 130px;
                    margin-bottom: 2px;
                          margin-top: 2px;
                ">
                    <thead>
                        <tr>
                            <th colspan="2" style="
                                text-align: left;
                                font-size: 18px;
                                font-weight: bold;
                                padding: 5px 0 4px 8px;
                                color: #004080;
                                margin-bottom: 2px;
                                      margin-top: 2px;
                            ">
                                TOUR DETAILS
                            </th>
                        </tr>
                    </thead>
                    <tbody>
                        <tr>
                            <th style="text-align: left; font-size: 14px; font-weight: bold; color: #333; padding: 3px 20px;">DMC:</th>
                            <td style="text-align: left; font-size: 14px; color: #666; padding: 2px 4px;">${dmcName}</td>
                        </tr>
                        <tr>
                            <th style="text-align: left; font-size: 14px; font-weight: bold; color: #333; padding: 2px 20px;">Destination Places:</th>
                            <td style="text-align: left; font-size: 14px; color: #666; padding: 2px 4px;">${destinationPlaces}</td>
                        </tr>
                        <tr>
                            <th style="text-align: left; font-size: 14px; font-weight: bold; color: #333; padding: 2px 20px;">Categories:</th>
                            <td style="text-align: left; font-size: 14px; color: #666; padding: 2px 4px;">Others:${categories}</td>
                        </tr>
                    </tbody>
                </table>
            </td>
        </tr>
      </table>
    </div>


<div style="margin-bottom: 2px; padding-bottom: 2px;">
    <table style="
      width: 100%;
      background-color: white;
      border-radius: 8px;
      padding: 8px;
      box-shadow: 0px 4px 10px rgba(0, 0, 0, 0.1);
      border-spacing: 0;
      margin-bottom: 2px;
      margin-top: 1;
    ">
        <thead>
            <tr>
                <th colspan="2" style="
                    text-align: left;
                    font-size: 18px;
                    font-weight: bold;
                    padding: 7px 0 4px 8px;
                    color: red;
                ">
                    BOOKING CANCELLATION DETAILS
                </th>
            </tr>
        </thead>
        <tbody>
            <tr>
                <th style="text-align: left; font-size: 14px; font-weight: bold; color: #333; padding: 6px 20px; white-space: nowrap; width: 200px;">Cancellation Date</th>
                <td style="text-align: left; font-size: 14px; color: #666; padding: 6px 10px;">${cancellationDate!"not provided"}</td>
            </tr>
            <tr>
                <th style="text-align: left; font-size: 14px; font-weight: bold; color: #333; padding: 6px 20px; white-space: nowrap;">Reason</th>
                <td style="text-align: left; font-size: 14px; color: #666; padding: 6px 10px;">${cancellationReason!"not provided"}</td>
            </tr>
            <tr>
                <th style="text-align: left; font-size: 14px; font-weight: bold; color: #333; padding: 6px 20px; white-space: nowrap;">Total Paid</th>
                <td style="text-align: left; font-size: 14px; color: #666; padding: 6px 10px;">${currency!"not provided"} ${totalPaid!"not provided"}</td>
            </tr>
            <tr>
                <th style="text-align: left; font-size: 14px; font-weight: bold; color: #333; padding: 6px 20px; white-space: nowrap;">Cancellation Charge</th>
                <td style="text-align: left; font-size: 14px; color: #666; padding: 6px 10px;">${currency!"not provided"} ${cancellationCharge!"not provided"}</td>
            </tr>
            <tr>
                <th style="text-align: left; font-size: 14px; font-weight: bold; color: #333; padding: 6px 20px; white-space: nowrap;">Tax</th>
                <td style="text-align: left; font-size: 14px; color: #666; padding: 6px 10px;">${currency!"not provided"} ${taxesAndOtherCharges!"not provided"}</td>
            </tr>
            <tr>
                <th style="text-align: left; font-size: 14px; font-weight: bold; color: #333; padding: 6px 20px; white-space: nowrap;">Total Refund Amount</th>
                <td style="text-align: left; font-size: 14px; color: #666; padding: 6px 10px;">${currency!"not provided"} ${totalRefundAmount!"not provided"}</td>
            </tr>
        </tbody>
    </table>
</div>



<table
        style="
    width: 100%;
    margin-top: 3px;
    border-collapse: separate;
    border-spacing: 10px; /* Reduced spacing for tighter alignment */
    font-size: 14px;
    margin-bottom: 3px;
  "
>
    <tr>
        <!-- Left Column: Payment Details -->
        <td
                style="
        width: 40%; /* Reduced width */
        padding: 5px;
        vertical-align: top;
        background-color: white;
        border-radius: 8px;
        box-shadow: 0 2px 4px rgba(0, 0, 0, 0.1);
      "
        >
            <table style="width: 100%; margin: 0; padding: 0;">
                <thead>
                <tr>
                    <th
                            style="
                text-align: left;
                font-size: 16px;
                color: #004080;
                padding-bottom: 5px;
              "
                    >
                        PAYMENT DETAILS
                    </th>
                </tr>
                </thead>
                <tbody>
                <tr>
                    <td>

                        <p style="margin: 5px 0;">Form of Payment: ${formOfPayment!"not provided"}</p>
                        <p style="margin: 5px 0;">
                            Endorsements: NON-END/CHANGE CANCELLATION/NO-SHOW PENALTY MAY
                            APPLY AS PER FARE RULES
                        </p>
                    </td>
                </tr>
                </tbody>
            </table>
        </td>

        <!-- Right Column: Fare Details -->
        <td
                style="
        width: 70%; /* Increased width */
        padding: 5px;
        vertical-align: top;
        background-color: white;
        border-radius: 8px;
        box-shadow: 0 2px 4px rgba(0, 0, 0, 0.1);
      "
        >
            <table style="width: 100%; margin: 0; padding: 0;">
                <thead>
                <tr>
                    <th
                            style="
                text-align: left;
                font-size: 16px;
                color: #004080;
                padding-bottom: 5px;
              "
                    >
                        FARE DETAILS
                    </th>
                </tr>
                </thead>
                <tbody>
                <tr>
                    <td>
                        <table
                                style="
                  width: 100%;
                  border-spacing: 0;
                  border-collapse: collapse;
                  margin: 0;
                  padding: 0;
                "
                        >
                            <tr>
                                <td style="text-align: left; padding: 3px 0;">
                                    <strong>Base Fare:</strong>
                                </td>
                                <td style="text-align: right; padding: 3px 0;">
                                    <#if baseFare??>
                                        ${currency!"not provided"} ${baseFare?string("0.00")}
                                    <#else>
                                        ${currency!"not provided"} 0.00
                                    </#if>
                                </td>
                            </tr>

                            <tr>
                                <td style="text-align: left; padding: 3px 0;">
                                    <strong>Tax and Other Charges:</strong>
                                </td>
                                <td style="text-align: right; padding: 3px 0;">${currency!"not provided"} ${taxesAndOtherCharges?string("0.00")!"not provided"}</td>
                            </tr>


                            <tr>
                                <td style="text-align: left; padding: 3px 0;">
                                    <strong>Grand Total:</strong>
                                </td>
                                <td style="text-align: right; padding: 3px 0;"> ${currency!"not provided"} ${grandTotalAmount}</td>
                            </tr>
                        </table>
                    </td>
                </tr>
                </tbody>
            </table>
        </td>
    </tr>
</table>



<div>
    <table
            class="prohibited-items"
            style="
         margin-top: 7px;
         padding: 8px;
         padding-left:30px;
         background-color: #f8f8f8;
         border-radius: 4px;
       "
    >
        <tr>
            <td>
                Transporting dangerous goods on an aircraft is strictly prohibited.The following items are not allowed.
            </td>
        </tr>
        <tr>
            <td style="padding: 0;">
                <table class="prohibited-icons"
                       style="white-space: nowrap;
        overflow-x: auto;
        width: 100%; table-layout: auto; border-collapse: separate; border-spacing: 8px;">
                    <tr>
                        <td style="text-align: center; border: 2px solid #ffc402; padding: 2px; border-radius: 5px; width: 60px;">
                            <img src="src/main/resources/static/poison.png" alt="Poison" style="width: 40px; height: 20px; object-fit: contain" />
                            <p style="font-size: 0.6em; margin: 3px 0">Poison</p>
                        </td>

                        <td style="text-align: center; border: 2px solid #ffc402; padding: 3px; border-radius: 5px; width: 60px;">
                            <img src="src/main/resources/static/gas.png" alt="Flammable" style="width: 30px; height: 20px; object-fit: contain" />
                            <p style="font-size: 0.6em; margin: 3px 0">Flammable Gas</p>
                        </td>

                        <td style="text-align: center; border: 2px solid #ffc402; padding: 4px; border-radius: 8px; width: 60px;">
                            <img src="src/main/resources/static/explosives.png" alt="Explosive" style="width: 30px; height: 30px; object-fit: contain" />
                            <p style="font-size: 0.6em; margin: 3px 0">Explosive</p>
                        </td>

                        <td style="text-align: center; border: 2px solid #ffc402; padding: 4px; border-radius: 8px; width: 60px;">
                            <img src="src/main/resources/static/corrosive.png" alt="Corrosive" style="width: 30px; height: 30px; object-fit: contain" />
                            <p style="font-size: 0.6em; margin: 3px 0">Corrosive</p>
                        </td>

                        <td style="text-align: center; border: 2px solid #ffc402; padding: 4px; border-radius: 8px; width: 60px;">
                            <img src="src/main/resources/static/fire.png" alt="Flammable Material" style="width: 20px; height: 30px; object-fit: contain" />
                            <p style="font-size: 0.6em; margin: 3px 0">Flammable</p>
                        </td>

                        <td style="text-align: center; border: 2px solid #ffc402; padding: 4px; border-radius: 8px; width: 60px;">
                            <img src="src/main/resources/static/batteries.png" alt="Lithium Batteries" style="width: 30px; height: 30px; object-fit: contain" />
                            <p style="font-size: 0.6em; margin: 3px 0">Lithium</p>
                        </td>

                        <td style="text-align: center; border: 2px solid #ffc402; padding: 4px; border-radius: 8px; width: 60px;">
                            <img src="src/main/resources/static/oxidizer.png" alt="Oxidizer" style="width: 30px; height: 30px; object-fit: contain" />
                            <p style="font-size: 0.6em; margin: 3px 0">Oxidizer</p>
                        </td>

                        <td style="text-align: center; border: 2px solid #ffc402; padding: 4px; border-radius: 8px; width: 60px;">
                            <img src="src/main/resources/static/magnet.png" alt="Magnetized Material" style="width: 30px; height: 30px; object-fit: contain" />
                            <p style="font-size: 0.6em; margin: 3px 0">Magnetized</p>
                        </td>

                        <td style="text-align: center; border: 2px solid #ffc402; padding: 4px; border-radius: 8px; width: 60px;">
                            <img src="src/main/resources/static/firearms.png" alt="Firearms" style="width: 30px; height: 30px; object-fit: contain" />
                            <p style="font-size: 0.6em; margin: 3px 0">Firearms</p>
                        </td>

                        <td style="text-align: center; border: 2px solid #ffc402; padding: 4px; border-radius: 8px; width: 60px;">
                            <img src="src/main/resources/static/sharp.png" alt="Sharp Objects" style="width: 30px; height: 30px; object-fit: contain" />
                            <p style="font-size: 0.6em; margin: 3px 0">Sharp Objects</p>
                        </td>
                    </tr>
                </table>
            </td>
        </tr>
    </table>
</div>



<table class="prohibited-items"
       style="
           margin-top: 0;
           padding: 8px 8px;
           background-color: white;
           border-radius: 8px;
           width: 100%;
       ">

    <h3 style="
        font-size: 1.2em;
        font-weight: bold;
        color: #004080;
        padding: 8px;
        text-align: left;
        margin: 0;">IMPORTANT NOTES</h3>

    <tr>
        <td style="font-size: 14px; padding-bottom: 4px; padding-left:20px;">
            <b>Data Protection Notice</b>
        </td>
    </tr>
    <tr>
        <td style="padding-bottom: 5px; text-align: justify; padding-left:30px;">
            Your personal information will be handled according to the relevant privacy policy of the tour operator. If your booking is made through a reservation system provider, their privacy policy will also apply. You can find this information at http://www.iatatravelcenter.com/privacy or directly from the tour operator. Please review this documentation as it pertains to your booking and explains how your personal data is collected, stored, used, disclosed, and transferred.
        </td>
    </tr>

    <tr>
        <td style="font-size: 14px; padding-bottom: 4px; padding-left:20px;">
            <b>Other Information</b>
        </td>
    </tr>
    <tr>
        <td>
            <ul style="padding-left: 40px; margin: 0; margin-bottom: 0px;">
                <li>All travelers are encouraged to wear masks and maintain hygiene protocols during the tour.</li>
                <li>Visit <a href="${customerUrl}">Fastays</a> for tour itinerary, inclusions, exclusions, and policy details.</li>
                <li>For support, contact <a href="${customerSupportUrl}">Fastays</a>.</li>
                <li>For information about travel restrictions, health advisories, and destination-specific rules - ${customerSupportUrl}</li>
                <li>Ensure that the name provided at booking matches your official ID/passport for smooth check-in during hotel stays or activities.</li>
                <li>The card used for booking must be presented at the tour start (if applicable).</li>
                <li>If the cardholder is not traveling, the traveler must have:
                    <ol>
                        <li>A self-attested photocopy of both sides of the card, authorizing its use for booking. Please obscure the CVV.</li>
                        <li>This document should also include the traveler's name and itinerary details and must be presented on the first day of the tour.</li>
                    </ol>
                </li>
                <li>
                    Tour Inclusions, Terms, and Conditions: ${customerSupportUrl}
                </li>
                <li>
                    Infant inclusion policies (if applicable) vary by destination. Please confirm in advance.
                </li>
                <li>
                    Travelers are advised to arrive at pickup points at least 30 minutes before the scheduled departure time to avoid delays.
                </li>
            </ul>
        </td>
    </tr>

    <tr>
        <td style="font-size: 14px; padding-bottom: 4px; padding-left:20px;">
            <b>Last boarding for group tour: 15 Minutes before departure</b>
        </td>
    </tr>

    <tr>
        <td>
            <ul style="padding-left: 40px; margin: 0; margin-bottom: 0px;">
                <li>Fastays is not liable for loss or damage to personal belongings during the tour.</li>
                <li>Please avoid carrying valuables or important documents in checked-in luggage (if provided). Carry such items personally.</li>
                <li>You can check your tour status or any changes via Fastays mobile app or customer support before leaving for the meeting point.</li>
                <li>Permitted personal baggage: 1 medium-sized bag not exceeding 15 Kg (may vary per destination).</li>
                <li>For any last-minute changes or assistance, contact our 24x7 support at <a href="${customerSupportUrl}">Fastays Support</a>.</li>
            </ul>
        </td>
    </tr>

    <tr>
        <td style="padding-left: 30px; margin: 0; margin-bottom: 0px;">
            <b>We wish you a memorable journey and thank you for choosing Fastays for your Tour Package!</b>
        </td>
    </tr>

    <tr>
        <td style="padding-left: 20px; margin: 0; margin-bottom: 0px; text-align: justify;">
            THIS ADVICE IS GENERATED BY THE FASTAYS COMPUTER SYSTEM AND DOES NOT REQUIRE A SIGNATURE. YOUR BOOKING RECORD IS ELECTRONICALLY STORED WITH FASTAYS.
        </td>
    </tr>
</table>

<table
        class="prohibited-icon"
        style="
            text-align: center;
            padding: 0px;
            width: 900px;
        "
>
    <img
        src="/Assets/image 1.png"
        alt="Prohibited Items"
        style="width: 900px; object-fit: contain"
    />
</table>


<div style="text-align: center; margin-top: -10px; margin-bottom: 3px;">
    <img src="src/main/resources/static/Fastays.png" alt="Logo"  style="width: 750px; height: auto;" />
</div>


</body>

</html>