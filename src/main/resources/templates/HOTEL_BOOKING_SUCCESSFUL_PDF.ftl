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


    <base href="https://preview.hs-sites.com" target="_blank"/><meta name="generator" content="HubSpot"/><meta property="og:url" content="https://www.manprimeserv.com/-temporary-slug-538d3cbf-2a8a-4c5b-a09e-e02064372a59?hs_preview=qbnhDfEB-10989951014"/><meta name="robots" content="noindex,follow"/><style type="text/css">a[x-apple-data-detectors]{color:inherit !important;text-decoration:none !important;font-size:inherit !important;font-family:inherit !important;font-weight:inherit !important;line-height:inherit !important}
        #outlook a{padding:10px}.yshortcuts a{border-bottom:none !important}.ExternalClass{width:100%}
        .ExternalClass,.ExternalClass p,.ExternalClass td,.ExternalClass div,.ExternalClass span,.ExternalClass font{line-height:100%}
        p{margin:0}body{-ms-text-size-adjust:100%;-webkit-text-size-adjust:100%;-webkit-font-smoothing:antialiased;moz-osx-font-smoothing:grayscale}
        [owa] .hse-column-container{max-width:600px !important;width:600px !important}[owa] .hse-section-full-width .hse-column-container{max-width:100% !important;width:100% !important}
        [owa] .hse-column{display:table-cell;vertical-align:top}[owa] .hse-section-1-col .hse-column{max-width:600px !important;width:600px !important}
        [owa] hse-section-full-width.hse-section .hse-column{max-width:100% !important;width:100% !important;display:block !important}
        [owa] .hse-section-2-col .hse-wide{max-width:400px !important;width:400px !important}
        [owa] .hse-section-2-col .hse-narrow{max-width:200px !important;width:200px !important}
        [owa] .hse-section-2-col .hse-column{max-width:300px;width:300px}[owa] .hse-section-3-col .hse-column{max-width:200px !important;width:200px !important}
        [owa] .hse-section-4-col .hse-column{max-width:150px !important;width:150px !important}
        @media only screen and (min-width:640px){.hse-section-full-width.hse-section .hse-column-container{max-width:100% !important;width:100% !important}
            .hse-section-full-width.hse-section .hse-column{max-width:100% !important;width:100% !important;display:block !important}
            .hse-column-container{max-width:600px !important;width:600px !important}.hse-column{display:table-cell;vertical-align:top}
            .hse-section-1-col .hse-column{max-width:600px !important;width:600px !important}
            .hse-section-2-col .hse-column{max-width:300px !important;width:300px !important}
            .hse-section-2-col .hse-column.hse-wide{max-width:400px !important;width:400px !important}
            .hse-section-2-col .hse-column.hse-narrow{max-width:200px !important;width:200px !important}
            .hse-section-3-col .hse-column{max-width:200px !important;width:200px !important}
            .hse-section-4-col .hse-column{max-width:150px !important;width:150px !important}
        }@media only screen and (max-width:639px){img.stretch-on-mobile,.hs_rss_email_entries_table img{height:auto !important;width:100% !important}
            .display_block_on_small_screens{display:block}}</style>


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

        .logo-container {
                      text-align: left;
                      margin-bottom: 5px;
                      border-bottom: 1px solid #000;
                      padding-bottom: 2px;
                      padding-left: 0;
                      margin-left: 0;
                    }

                    .logo-container img {
                      height: 120px;
                      width: auto;
                      object-fit: contain;
                      margin-left: 0;
                      display: block;
                    }
              .invoice-container {
                      max-width: 800px;
                      margin: 0 auto;
                    }

        .main-title{
            color: #004080;
        }

    </style>

</head>

<body>

<div class="logo-container">
    <img src="Fastays.png" alt="Fastays Logo" style="height: 80px; width: auto; margin-left: 0; display: block;" />
</div>

<table style="width: 100%; font-size: 14px; font-family: Arial, sans-serif; margin-bottom: 5px;">
    <!-- First Row: Booking ID (left) and Booking Date (right) -->
    <tr>
        <td style="text-align: left; width: 50%;">
            Fastays Booking ID: <strong>${bookingId?replace(",", "")!"null"}</strong>
        </td>
        <td style="text-align: right; width: 50%;">
            Booking Date:
            <strong>
                ${bookingDate?datetime("yyyy-MM-dd'T'HH:mm:ss")?string("E, dd MMM hh:mm:ss a")}
            </strong>
        </td>
    </tr>

    <!-- Second Row: Full-width Invoice Number -->
    <tr>
        <td colspan="2" style="text-align: left;">
            Invoice Number:
            <strong>${invoiceNumber!"null"}</strong>
        </td>
    </tr>
</table>




<div>
    <table
            class="electronic-details"
            style="
                            border-spacing: 10px;
                            margin: 0;
                            padding:5px;

                            background-color: white;
                            border-radius: 8px;

                            box-shadow: 0 2px 6px rgba(0, 0, 0, 0.1); /* Optional shadow for card effect */
                            font-family: Arial, sans-serif;
                        "
    >
        <tr>
            <td style="font-size: 18px; font-weight: bold; padding-bottom: 5px;  padding-left:5px; padding-bottom: 10px;">
                Dear ${firstName!"not provided"},
            </td>
        </tr>
        <tr>
            <td style=" line-height: 1.5; padding-bottom: 10px; padding-left:10px;">
                Thank you for using <a href="${customerUrl}">Visit Fastays</a> to book your hotel accommodation.<br />
                For your reference, your Fastays booking ID <strong>${bookingId?replace(",", "")!"null"} </strong>.<br />
                Kindly note, your booking is CONFIRMED and you are not required to contact the hotel or <a href="${customerUrl}">Fastays</a> to reconfirm the same.<br />
                If your hotel booking includes a complimentary car transfer, you will need to call the hotel directly to let them know your travel details.<br />
                You will need to carry out the printout of this e-mail and present it at the hotel at the time of check-in.<br />
                We hope you have a pleasant stay and look forward to assisting you again!<br />
                Team <a href="${customerUrl}">Fastays</a>
            </td>
        </tr>
    </table>
</div>



<table class="prohibited-items"
       style="
                                     margin-top: 10px;
                                     padding: 8px 8px;
                                     background-color: white;
                                     border-radius: 8px;
                                     width: 100%;">
    <h3 style="
                              font-size: 1.2em;
                              font-weight: bold;
                              color: #004080;
                              padding: 8px;
                              text-align: left;
                              margin: 0;">Hotel Details</h3>
    <tr>
        <td style=" line-height: 1.5; padding-bottom: 1px; padding-left:10px">
            <p style="margin: 0;"><strong>${hotelName!"null"} ${city!"null"}  </strong></p>
            <p style="margin: 0;">${addressLine1!"null"} </p>
        </td>
    </tr>
    <tr>
        <td style="font-size: 14px; line-height: 1.5; padding-bottom: 5px; padding-left:10px">
            <p style="margin: 0"><strong>Contact: </strong>${phoneNumber!"null"}  </p>
            <p style="margin: 0"><strong>E-mail: </strong>${emailAddress!"null"}</p>
            <p style="margin: 0"><strong>Primary Guest: </strong>${firstName!"null"}</p>

        </td>
    </tr>
</table>



<div>
    <table
        class="electronic-details"
        style="
            background-color: white;
            border-radius: 8px;
            padding: 5px 10px 5px 5px; /* Reduced padding on the left */
            box-shadow: 0 2px 6px rgba(0, 0, 0, 0.1);
            font-family: Arial, sans-serif;
        "
    >
        <tr>
            <td style="font-size: 18px; font-weight: bold; padding-bottom: 4px; color: #004080;">
                PASSENGER'S DETAILS
            </td>
        </tr>

        <tr>
            <td style="padding-top: 0;"> <!-- Remove default spacing before the inner table -->
                <#if passengerDetails?? && (passengerDetails?size > 0)>
                <table width="100%" style="border-collapse: collapse; margin-left: 5px;">
                    <tr>
                        <th style="text-align: left; padding: 6px; border: none;">Sl No</th>
                        <th style="text-align: left; padding: 6px; border: none;">First Name</th>
                        <th style="text-align: left; padding: 6px; border: none;">Last Name</th>
                        <th style="text-align: left; padding: 6px; border: none;">Passenger Type</th>

                    </tr>
                    <#list passengerDetails as passenger>
                    <tr>
                        <td style="padding: 6px; border: none;">${passenger_index + 1}</td>
                        <td style="padding: 6px; border: none;">${passenger.firstName!''}</td>
                        <td style="padding: 6px; border: none;">${passenger.lastName!''}</td>
                        <td style="padding: 6px; border: none;">${passenger.passengerType!''}</td>

                    </tr>
                    </#list>
                </table>
                <#else>
                    <p style="margin-left: 5px;">No passenger details available.</p>
                </#if>
            </td>
        </tr>
    </table>
</div>





<div>
    <table style="
            width: 100%;
            border-collapse: collapse;
            border-spacing: 0;
            margin: 10px 0;
            margin-top:5px;
            margin-bottom:20px;
            background-color: white;
            border-radius: 8px;
            padding: 20px; /* Adjusted padding for top, bottom, left, and right */
            box-shadow: 0 2px 6px rgba(0, 0, 0, 0.1); /* Optional shadow for card effect */
            font-family: Arial, sans-serif;

        ">
        <thead>
        <tr style="border-bottom: 1px solid #e0e0e0; text-align: left; white-space: nowrap;">
            <th style="padding: 5px; font-size: 14px; color: #004080;">Room</th>
            <th style="padding: 5px; font-size: 14px; color: #004080;">Check in</th>
            <th style="padding: 5px; font-size: 14px; color: #004080;">Check out</th>
            <th style="padding: 5px; font-size: 14px; color: #004080;">Night</th>
            <th style="padding: 5px; font-size: 14px; color: #004080;">Daily Rate</th>
            <th style="padding: 5px; font-size: 14px; color: #004080;">Extra Charges</th>
            <th style="padding: 5px; font-size: 14px; color: #004080;">Travelers</th>
            <th style="padding: 5px; font-size: 14px; color: #004080;">Total</th>
        </tr>
        </thead>
        <tbody>
        <tr>
            <td style="padding: 5px; font-size: 13px; color: #333;">${noOfRooms!"null"}</td>
            <td style="padding: 5px; font-size: 13px; color: #333;">${checkInDate?datetime("yyyy-MM-dd'T'HH:mm:ss")?string(" dd MMM yy")!"null"}</td>
            <td style="padding: 5px; font-size: 13px; color: #333;">${checkOutDate?datetime("yyyy-MM-dd'T'HH:mm:ss")?string(" dd MMM yy")!"null"}</td>
            <td style="padding: 5px; font-size: 13px; color: #666;">${nights!"null"}</td>
            <td style="padding: 5px; font-size: 13px; color: #666;">${currency} ${dailyRate!"null"}</td>
            <td style="padding: 5px; font-size: 13px; color: #666;">${currency} ${otherCharges?string("0.00")!"null"}</td>
            <#if passengerDetails?? && passengerDetails?size gt 0>
                <td style="padding: 5px; font-size: 13px; color: #666;">
                    ${passengerDetails?size}
                </td>
            <#else>
                <td style="padding: 5px; font-size: 13px; color: #666;">0</td>
            </#if>
            <td style="padding: 5px; font-size: 13px; color: #666;">${currency} ${netAmount?string("0.00")!"null"}</td>
        </tr>
        <!-- Sub Total to Grand Total Section -->
        <tr>
            <td colspan="7" style="text-align: right; padding: 6px; font-size: 13px; color: #666;">Taxes &amp; Other Charges</td>
            <td style="text-align: right; padding: 6px; font-size: 13px; color: #666;">${taxAndOthercharges?string("0.00")!"null"}</td>
        </tr>
        <#if discountAmount?number gt 0>
            <tr>
                <td colspan="7" style="text-align: right; padding: 6px; font-size: 13px; color: #e60000;">Discount Amount</td>
                <td style="text-align: right; padding: 6px; font-size: 13px; color: #e60000;">-${discountAmount?string("0.00")!"null"}</td>
            </tr>
        </#if>

        <tr style="background-color: #ffed9d;">
            <td colspan="7" style="text-align: right; padding: 6px; font-size: 16px; font-weight: bold; color: #004080;">Grand Total</td>
            <td style="text-align: right; padding: 6px; font-size: 16px; font-weight: bold; color: #004080;">${subTotal?string("0.00")!"null"}</td>
        </tr>
        </tbody>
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
                    margin: 0;">Inclusions</h3>
    <tr>
        <td>
            <#if amenity??>
                <ul style="padding-left: 40px; margin: 0;">
                    <#list amenity as singleAmenity>
                        <li>${singleAmenity!"null"}</li>
                    </#list>
                </ul>
            </#if>
        </td>
    </tr>

</table>




<table
    class="electronic-details"
    style="
        margin: 10px 0;
        background-color: white;
        border-radius: 8px;
        padding: 10px;
        box-shadow: 0 2px 6px rgba(0, 0, 0, 0.1);
        font-family: Arial, sans-serif;
        width: 100%;
        border-collapse: collapse;
        border: 1px solid #ccc;
    "
>
    <tbody>
        <!-- Title Row -->
        <tr>
            <td colspan="3" style="font-size: 18px; color: #004080; font-weight: bold; padding-bottom: 8px;">
                ONLINE CANCELLATION and RULES
            </td>
        </tr>
        <#if cancellationPolicy?is_sequence>
            <tr>
                <td colspan="3">
                    <table style="
                        width: 100%;
                        border-collapse: collapse;
                        margin-top: 10px;
                        background-color: white;
                        border-radius: 8px;
                        border: 1px solid #ccc;
                    ">
                        <!-- Full-width Cancellation Policy Details heading -->
                        <tr>
                            <td colspan="3" style="
                                border: 1px solid #ccc;
                                padding: 10px;
                                text-align: left;
                                font-size: 16px;
                                font-weight: bold;
                                background-color: #f0f4f8;
                                color: #004080;
                            ">
                                Cancellation Policy Details
                            </td>
                        </tr>

                        <!-- Column Headers -->
                        <tr style="background-color: #f9f9f9;">
                            <th style="border: 1px solid #ccc; padding: 10px; text-align: left; font-size: 14px; color: #004080;">From Date</th>
                            <th style="border: 1px solid #ccc; padding: 10px; text-align: left; font-size: 14px; color: #004080;">To Date</th>
                            <th style="border: 1px solid #ccc; padding: 10px; text-align: left; font-size: 14px; color: #004080;">Cancellation Charges</th>
                        </tr>

                        <!-- Data Rows -->
                        <#list cancellationPolicy as rule>
                            <tr>
                                <td style="padding: 8px; border: 1px solid #ccc;">
                                    <#if rule.fromDate??>
                                        <#if rule.fromDate?contains("T")>
                                            ${rule.fromDate?date("yyyy-MM-dd'T'HH:mm:ss")?string("dd MMM yyyy hh:mm a")}
                                        <#elseif rule.fromDate?contains("/")>
                                            ${rule.fromDate?date("dd/MM/yyyy HH:mm:ss")?string("dd MMM yyyy hh:mm a")}
                                        <#else>
                                            ${rule.fromDate}  <#-- fallback: display as-is -->
                                        </#if>
                                    <#else>
                                        N/A
                                    </#if>
                                </td>

                                <td style="padding: 8px; border: 1px solid #ccc;">
                                    <#if rule.toDate??>
                                        <#if rule.toDate?contains("T")>
                                            ${rule.toDate?date("yyyy-MM-dd'T'HH:mm:ss")?string("dd MMM yyyy hh:mm a")}
                                        <#elseif rule.toDate?contains("/")>
                                            ${rule.toDate?date("dd/MM/yyyy HH:mm:ss")?string("dd MMM yyyy hh:mm a")}
                                        <#else>
                                            ${rule.toDate}  <#-- fallback: display as-is -->
                                        </#if>
                                    <#else>
                                        N/A
                                    </#if>
                                </td>

                                <td style="padding: 8px; border: 1px solid #ccc;">
                                    ${rule.chargeAmount!0}<#if rule.chargeType?lower_case == "percentage">%</#if>
                                </td>
                            </tr>
                        </#list>
                    </table>
                </td>
            </tr>
            <tr>
                <td colspan="3" style="font-size: 14px; color: #666; margin-top: 10px; text-align: justify; padding: 10px;">
                    <strong>Note:</strong> Please check the cancellation dates and charges carefully. Amounts may vary based on your selected time window.
                </td>
            </tr>
        <#else>
            <tr>
                <td colspan="3" style="color: #666; font-style: italic;">No cancellation rules available.</td>
            </tr>
        </#if>
    </tbody>
</table>


<table class="prohibited-items"
       style="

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
                            margin: 0;">
        General Hotel Policy
    </h3>
    <tr>
        <td>
            <ul style="padding-left: 40px; margin: 0;">
                <#if hotelPolicyDetail?has_content>
                    <#list hotelPolicyDetail?split("\n") as policy> <!-- Split string into an array -->
                        <li style="
                                        margin-bottom: 5px;

                                        color: #333;
                                        line-height: 1.5;">
                            ${policy?trim! "Policy detail not available"}
                        </li>
                    </#list>
                <#else>
                    <li style="
                                    font-size: 1em;
                                    color: #666;
                                    line-height: 1.5;">
                        policy details not available
                    </li>
                </#if>
            </ul>
        </td>
    </tr>
</table>

<div style="text-align: center; margin-top: -20px; margin-bottom: 2px;">
    <img src="src/main/resources/static/Fastays.png" alt="Logo"  style="width: 750px; height: auto;" />
</div>


</body>

</html>
