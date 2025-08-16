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

<table class="details" style="width: 100%; table-layout: fixed; margin-top: 1px; margin-bottom: 5px;">
    <tr>
        <td class="left-column" style="text-align: left; padding: 5px;">
            <p style="margin: 0; padding: 0;">Invoice Number:<strong>${invoiceNumber}</strong></p>
            <p style="margin: 0; padding: 0;">Fastays Bus ID:<strong>${fastaysBusId}</strong></p>
            <p style="margin: 0; padding: 0;">PNR:<strong>${pnr}</strong></p>
            <p style="margin: 0; padding: 0;">TICKET NUMBER:<strong>${ticketNumber}</strong></p>
        </td>


        <td class="right-column" style="text-align: right; padding: 5px;">
            <p style="margin: 0; padding: 0;">
                Date of Issue: <strong>${dateOfIssue?datetime("yyyy-MM-dd'T'HH:mm:ss")?string("dd MMM yyyy")}</strong>
            </p>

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
                        <th style="text-align: left; padding: 6px; border: none;">Seat</th>
                        <th style="text-align: left; padding: 6px; border: none;">Seat Type</th>

                    </tr>
                    <#list passengerDetails as passenger>
                    <tr>
                        <td style="padding: 6px; border: none;">${passenger_index + 1}</td>
                        <td style="padding: 6px; border: none;">${passenger.firstName!''}</td>
                        <td style="padding: 6px; border: none;">${passenger.lastName!''}</td>
                        <td style="padding: 6px; border: none;">
                            <#if passenger.passengerType??>
                                <#assign typeVal = passenger.passengerType?number>
                                <#if typeVal < 12>
                                    Child
                                <#else>
                                    Adult
                                </#if>
                            <#else>
                                Unknown
                            </#if>
                        </td>

                        <td style="padding: 6px; border: none;">${passenger.seat!''}</td>
                            <td style="font-size: 14px; color: #666;">
                                <#if passenger.seatType??>
                                    <#assign seatVal = passenger.seatType?string>
                                        <#if seatVal == "1">
                                            Seat
                                        <#elseif seatVal == "2">
                                            Sleeper
                                        <#elseif seatVal == "3">
                                            Seat Cum Sleeper
                                        <#elseif seatVal == "4">
                                            Upper Berth
                                        <#elseif seatVal == "5">
                                            Lower Berth
                                        <#else>
                                            ${seatVal}
                                        </#if>
                                        <#else>
                                            Unknown
                                </#if>
                            </td>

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
      background-color: white;
      border-radius: 8px;
      padding: 8px;
      box-shadow: 0px 4px 10px rgba(0, 0, 0, 0.1);
      border-spacing: 0;

      margin-top: 5px;
    ">
        <thead>
            <tr>
                <th colspan="2" style="
                                            text-align: left;
                                            font-size: 18px;
                                            font-weight: bold;
                                            padding: 7px 0 4px 8px;
                                            color: #004080;
                ">
                    BOOKING DETAILS
                </th>
            </tr>
        </thead>
        <tbody>
            <tr>
                <th style="text-align: left; font-size: 14px; font-weight: bold; color: #333; padding: 6px 20px; white-space: nowrap;  width: 200px;">From</th>
                <td style="text-align: left; font-size: 14px; color: #666; padding: 6px 40px;">${from}</td>
            </tr>
            <tr>
                <th style="text-align: left; font-size: 14px; font-weight: bold; color: #333; padding: 6px 20px; white-space: nowrap;  width: 200px;">To</th>
                <td style="text-align: left; font-size: 14px; color: #666; padding: 6px 40px;">${to}</td>
            </tr>
            <tr>
                <th style="text-align: left; font-size: 14px; font-weight: bold; color: #333; padding: 6px 20px; white-space: nowrap;  width: 200px;">Bus Departure</th>
                <td style="text-align: left; font-size: 14px; color: #666; padding: 6px 40px;">
                    ${busDeparture?datetime("yyyy-MM-dd'T'HH:mm:ss")?string("dd MMM yyyy hh:mm a")}
                </td>
            </tr>
            <tr>
                <th style="text-align: left; font-size: 14px; font-weight: bold; color: #333; padding: 6px 20px; white-space: nowrap;  width: 200px;">Boarding Time</th>
                <td style="text-align: left; font-size: 14px; color: #666; padding: 6px 40px;">
                    ${boardingTime?datetime("yyyy-MM-dd'T'HH:mm:ss")?string("dd MMM yyyy hh:mm a")}
                </td>
            </tr>

            <tr>
                <th style="text-align: left; font-size: 14px; font-weight: bold; color: #333; padding: 6px 20px; white-space: nowrap; width: 200px;">Bus Operator</th>
                <td style="text-align: left; font-size: 14px; color: #666; padding: 6px 40px;">${busOperator}</td>
            </tr>
            <tr>
                <th style="text-align: left; font-size: 14px; font-weight: bold; color: #333; padding: 6px 20px; white-space: nowrap; width: 200px;">Bus Type</th>
                <td style="text-align: left; font-size: 14px; color: #666; padding: 6px 40px;">${busType}</td>
            </tr>

        <tr>
            <th style="text-align: left; font-size: 14px; font-weight: bold; color: #333; padding: 6px 20px; white-space: nowrap; width: 200px;">Passenger</th>
            <td style="text-align: left; font-size: 14px; color: #666; padding: 6px 40px;">${noOfPassengers}</td>
        </tr>
        </tbody>
    </table>
</div>



<div>
    <table style="
      width: 100%;
      background-color: white;
      border-radius: 8px;
      padding: 8px;
      box-shadow: 0px 4px 10px rgba(0, 0, 0, 0.1);
      border-spacing: 0;
      margin-bottom: 5px;

    ">
        <thead>
            <tr>
                <th colspan="2" style="
                                            text-align: left;
                                            font-size: 18px;
                                            font-weight: bold;
                                            padding: 7px 0 4px 8px;
                                            color: #004080;
                ">
                    PAYMENT DETAILS
                </th>
            </tr>
        </thead>
        <tbody>
            <tr>
                <th style="text-align: left; font-size: 14px; font-weight: bold; color: #333; padding: 6px 20px; white-space: nowrap; width: 200px;">Base Price</th>
                <td style="text-align: left; font-size: 14px; color: #666; padding: 6px 10px;">${currency} ${busPrice}</td>
            </tr>
            <tr>
                <th style="text-align: left; font-size: 14px; font-weight: bold; color: #333; padding: 6px 20px; white-space: nowrap;width: 200px;">Price After Discount</th>
                <td style="text-align: left; font-size: 14px; color: #666; padding: 6px 10px;">${priceAfterDiscount}</td>
            </tr>
            <tr>
                <th style="text-align: left; font-size: 14px; font-weight: bold; color: #333; padding: 6px 20px; white-space: nowrap;width: 200px;">Taxes &amp; Services Fees</th>
                <td style="text-align: left; font-size: 14px; color: #666; padding: 6px 10px;">${taxesAndServiceFees}</td>
            </tr>
            <tr>
                <th style="text-align: left; font-size: 14px; font-weight: bold; color: #333; padding: 6px 20px; white-space: nowrap; width: 200px;">Total Discount</th>
                <td style="text-align: left; font-size: 14px; color: #666; padding: 6px 10px;">${totalDiscount}</td>
            </tr>
            <tr>
                <th style="text-align: left; font-size: 14px; font-weight: bold; color: #333; padding: 6px 20px; white-space: nowrap; width: 200px;">Total Amount Paid</th>
                <td style="text-align: left; font-size: 14px; color: #666; padding: 6px 10px;">${totalAmountPaid}</td>
            </tr>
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
                                BOARDING POINT DETAILS
                            </th>
                        </tr>
                    </thead>
                    <tbody>
                        <tr>
                            <th style="text-align: left; font-size: 14px; font-weight: bold; color: #333; padding: 3px 20px;">Boarding Point</th>
                            <td style="text-align: left; font-size: 14px; color: #666; padding: 2px 4px;">${boardingPoint}</td>
                        </tr>
                        <tr>
                            <th style="text-align: left; font-size: 14px; font-weight: bold; color: #333; padding: 2px 20px;">Address</th>
                            <td style="text-align: left; font-size: 14px; color: #666; padding: 2px 4px;">${boardingPointAddress}</td>
                        </tr>
                        <tr>
                            <th style="text-align: left; font-size: 14px; font-weight: bold; color: #333; padding: 2px 20px;">Bus Contact No.</th>
                            <td style="text-align: left; font-size: 14px; color: #666; padding: 2px 4px;">${busContactNumber}</td>
                        </tr>
                    </tbody>
                </table>
            </td>

            <!-- Dropping Point Details -->
            <td style="width: 50%; vertical-align: top; padding-left: 5px;">
                <table style="
                    width: 100%;
                    background-color: white;
                    border-radius: 8px;
                    padding: 8px;
                    box-shadow: 0px 4px 10px rgba(0, 0, 0, 0.1);
                    border-spacing: 0;
                    border-collapse: collapse;
                    min-height: 130px;
                    margin-bottom: 3px;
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
                                margin-bottom: 3px;
                                      margin-top: 2px;
                            ">
                                DROPPING POINT DETAILS
                            </th>
                        </tr>
                    </thead>
                    <tbody>
                        <tr>
                            <th style="text-align: left; font-size: 14px; font-weight: bold; color: #333; padding: 3px 20px;">Drop Point</th>
                            <td style="text-align: left; font-size: 14px; color: #666; padding: 2px 4px;">${dropPoint}</td>
                        </tr>
                        <tr>
                            <th style="text-align: left; font-size: 14px; font-weight: bold; color: #333; padding: 2px 20px;">Drop Point Address</th>
                            <td style="text-align: left; font-size: 14px; color: #666; padding: 2px 4px;">${dropPointAddress}</td>
                        </tr>
                    </tbody>
                </table>
            </td>
        </tr>
    </table>
</div>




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
        <#if cancellationRules?is_sequence>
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
                        <#list cancellationRules as rule>
                            <tr>
                                <td style="padding: 8px; border: 1px solid #ccc;">
                                    <#if rule.fromDate??>
                                        ${rule.fromDate?date("yyyy-MM-dd'T'HH:mm:ss")?string("dd MMM yyyy hh:mm a")}
                                    <#else>
                                        N/A
                                    </#if>
                                </td>
                                <td style="padding: 8px; border: 1px solid #ccc;">
                                    <#if rule.toDate??>
                                        ${rule.toDate?date("yyyy-MM-dd'T'HH:mm:ss")?string("dd MMM yyyy hh:mm a")}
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
    "
>
    <tr>
        <td style="font-size: 18px; color: #004080; font-weight: bold; padding-bottom: 2px;">
          TERMS and CONDITIONS
        </td>
    </tr>

    <tr>

        <td>
            <ol style="margin-bottom: 0px;">
            <li><b>Use of Services:</b></li>
            <ul>
                <li>You must be at least 18 years old and have the legal capacity to enter into
                binding contracts to use our Services.
               </li>
               <li>
                    You are responsible for maintaining the confidentiality of your account
                    credentials and for all activities that occur under your account.
               </li>
               <li>
                    You agree to provide accurate and complete information when using our Services.
               </li>
               <li>
                    You agree not to use our Services for any unlawful or unauthorized purpose.
               </li>
               <li>
                    We reserve the right to modify or discontinue our Services at any time without notice.
               </li>
               </ul>

               <li><b>Booking and Payment:</b></li>
                  <ul>
                     <li>All bookings are subject to availability and confirmation.</li>
                     <li>Prices displayed on our platform are subject to change without notice.</li>
                     <li>Payment must be made in full at the time of booking, unless otherwise specified.</li>
                     <li>We accept various methods, as indicated on our platform.</li>
                     <li>You are responsible for any fees or charges imposed by your bank or payment provider.</li>
               </ul>

               <li><b>Cancellation and Rules:</b></li>
               <ul>
                <li>
                   Cancellation policies vary depending on the specific bus, hotel, or flight booked.
                   Please refer to the cancellation policy displayed at the time of booking.
                </li>
                <li>
                Cancellation requests must be submitted through our platform or by contacting our customer support.
                </li>
                <li>
                Refunds, if applicable, will be processed according to the cancellation policy and may take a
                 certain number of business days to reflect in your account.
                </li>
                <li>
                A service fee may be applicable for cancellations, as specified in the booking details.
                </li>
                <li>
                No refund will be provided for no-shows.
                </li>
                <li>
                <strong>Specific cancellation Terms:</strong>
                   <ul>
                    <li>
                    Bus: Cancellation charges may vary based on the bus operator and time of cancellation.
                   </li>
                 </ul>
                </li>
                </ul>
                <li><b>Traveler Documents:</b></li>
                <ul>
                <li>You are responsible for ensuring that you have all necessary travel documents,
                including passports, visas, and identification.</li>
                <li>We are not responsible for any issues arising from your failure to obtain or process
                the required travel documents.</li>
                </ul>

                 <li><b>Limitations of Liability:</b></li>
                                <ul>
                                <li>We act as an intermediary platform and are not responsible
                                 for the services provided by the bus operators, hotels, or airlines.</li>
                                 <li>
                                    We are not liable for any loss, damage, injury, or delay caused by the acts or omissions of the service providers.
                                 </li>
                                 <li>
                                 Our liability is limited to the amount paid for the booking.
                                 </li>
                                 <li>
                                 We do not accept liability for any indirect, consequential, or punitive damages.
                                 </li>
                                </ul>

                  <li><b>Intellectual Property:</b></li>
                                 <ul>
                                 <li>All content on our platform, including text, graphics, logos, and software, is the property of Fastays or its
                                 licensors and is protected by copyright and other intellectual property laws.</li>
                                 <li>
                                    You may not reproduce, distribute, or modify any content from our website without our express permission.
                                 </li>
                                 </ul>

                   <li><b>Governing Law:</b></li>
                                  <ul>
                                  <li>These Terms shall be governed by and interpreted in
                                  accordance with the laws of [insert jurisdiction].</li>
                                  </ul>

                   <li><b>Changes to Terms:</b></li>
                       <ul>
                         <li>We reserve the right to modify these Terms at any time without notice.</li>
                        <li>
                        Your continued use of our Services after any changes constitutes your
                        acceptance of the revised Terms.
                        </li>
                        </ul>
                 </ol>
        </td>
    </tr>

    <tr>
        <td style="padding: 10px; text-align: center; color: #004080; font-weight: ">

          We appreciate your understanding and cooperation.
          Thank you for choosing Fastays for your travel needs. </td>
    </tr>
</table>


<div style="text-align: center; margin-top: 25px; margin-bottom: 3px;">
    <img src="src/main/resources/static/Fastays.png" alt="Logo"  style="width: 750px; height: auto;" />
</div>


</body>

</html>