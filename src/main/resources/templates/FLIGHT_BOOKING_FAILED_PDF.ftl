<!DOCTYPE html>
<html>
  <head>
    <!-- meta tags -->
    <style>
      @import url("https://cdnjs.cloudflare.com/ajax/libs/meyer-reset/2.0/reset.min.css");

      * {
        -webkit-font-smoothing: antialiased;
        box-sizing: border-box;
      }

      html, body {
        margin: 0px;
        height: 100%;
      }

      button:focus-visible {
        outline: 2px solid #4a90e2 !important;
        outline: -webkit-focus-ring-color auto 5px !important;
      }

      a {
        text-decoration: none;
      }

      :root {
        --ahvipurple: rgba(120, 32, 151, 1);
        --ahviyellow: rgba(251, 194, 30, 1);
        --ahvipink: rgba(219, 97, 198, 1);
        --ahvitextblue-shade: rgba(5, 7, 60, 1);
        --ahvistroke: rgba(231, 230, 230, 1);
        --ahvilight-pink-bg: rgba(248, 244, 250, 1);
        --ahvitext-grey: rgba(82, 82, 91, 1);
        --ahviblack: rgba(0, 0, 0, 1);
        --ahviwhite: rgba(255, 255, 255, 1);
        --fastaysyellow: rgba(255, 212, 20, 1);
        --fastaysnavy-blue: rgba(1, 51, 84, 1);
        --fastaysblack: rgba(0, 0, 0, 1);
        --fastaysbg: rgba(244, 244, 244, 1);
        --fastaystext: rgba(158, 158, 158, 1);
        --fastayswhite: rgba(255, 255, 255, 1);
      }

      .flight-one-way {
        width: 618px;
        min-height: 842px;
        background-color: var(--fastayswhite);
        margin: 0 auto; /* center horizontally */
      }

      @media print {
        .no-page-break {
          page-break-inside: avoid !important;
          break-inside: avoid !important;
        }

        .page-break {
          page-break-before: always !important;
          break-before: page !important;
        }

        table, tr, td, th {
          page-break-inside: avoid !important;
          break-inside: avoid !important;
        }
      }

      .invoice-container {
              max-width: 800px;
              margin: 0 auto;
            }

            .logo-container {
              text-align: left;
              margin-bottom: 10px;
              border-bottom: 1px solid #000;
              padding-bottom: 10px;
            }

            .logo-container img {
              height: 40px;
            }

            .title {
                    text-align: center;
                    font-size: 20px;
                    font-weight: normal;
                    margin: 10px 0 20px;
                  }

                  .details {
                          margin-bottom: 15px;
                        }

                        .details div {
                          margin-bottom: 6px;
                        }

      .flight-one-way .text-wrapper-6 {
        position: relative;
        flex: 1;
        margin-top: -1.00px;
        font-family: "Inter-Regular", Helvetica;
        font-weight: 400;
        color: var(--fastaystext);
        font-size: 9px;
        letter-spacing: 0;
        line-height: normal;
      }
    </style>
  </head>
  <body>

    <div class="flight-one-way">
    <div class="logo-container">
                    <img src="logo2.png" alt="Fastays Logo" style="height: 80px; width: auto; margin-left: 0; display: block;" />
               </div>


       <!-- Header bar -->
           <div class="invoice-container">
           <!-- Logo -->


           <!-- Title -->
           <div class="title" style="font-weight: bold; font-family: 'Times New Roman', Times, serif;">Flight Booking-Failed Invoice</div>

           <!-- Invoice Details -->
           <div class="details">
           <#if createdDate??>
               <#assign parsedDate = createdDate?datetime("yyyy-MM-dd HH:mm:ss")>
                  <div>
                    <span style="font-weight:bold; font-family: 'Times New Roman', Times, serif;">Booking Date:</span>
                       ${parsedDate?string("dd MMM yyyy, hh:mm a")}
                  </div>
           </#if>
           </div>
           <hr style="border: 0; border-top: 1px solid #ccc; margin: 5;" />


          <div style="margin-top: 15px;">
            <div style="font-weight: bold; font-size: 16px; margin-bottom: 8px; font-family: 'Times New Roman', Times, serif; padding-bottom: 6px;">
              Flight Summary
            </div>

            <#if metadata.segments?? && metadata.segments?size gt 0>
              <#list metadata.segments as segmentList>
                <#list segmentList as flight>
                  <table class="no-page-break" style="width: 100%; border-collapse: collapse; font-size: 14px; font-family: 'Times New Roman', Times, serif; margin-bottom: 12px;">
                    <thead>
                      <tr>
                        <th style="border: 1px solid #ccc; padding: 8px; font-weight: bold;">Airline</th>
                        <th style="border: 1px solid #ccc; padding: 8px; font-weight: bold;">Flight No</th>
                        <th style="border: 1px solid #ccc; padding: 8px; font-weight: bold;">From -&gt; To</th>
                        <th style="border: 1px solid #ccc; padding: 8px; font-weight: bold;">Departure</th>
                        <th style="border: 1px solid #ccc; padding: 8px; font-weight: bold;">Arrival</th>
                        <th style="border: 1px solid #ccc; padding: 8px; font-weight: bold;">Terminals</th>
                      </tr>
                    </thead>
                    <tbody>
                      <tr>
                        <td style="border: 1px solid #ccc; padding: 8px;">${flight.airlineInfo.name}</td>
                        <td style="border: 1px solid #ccc; padding: 8px;">${flight.airlineInfo.flightNo}</td>
                        <td style="border: 1px solid #ccc; padding: 8px;">${flight.departureDetails.airportDetails.cityName} -&gt; ${flight.arrivalDetails.airportDetails.cityName}</td>
                        <td style="border: 1px solid #ccc; padding: 8px;">
                          <#if flight.departureDetails.departureTime?? && flight.departureDetails.departureTime["$date"]??>
                            <#assign rawDateStr = flight.departureDetails.departureTime["$date"]>
                            ${rawDateStr?datetime("yyyy-MM-dd'T'HH:mm")?string("dd MMM, hh:mm a")}
                          <#else>
                            —
                          </#if>
                        </td>
                        <td style="border: 1px solid #ccc; padding: 8px;">
                          <#if flight.arrivalDetails.arrivalTime?? && flight.arrivalDetails.arrivalTime["$date"]??>
                            <#assign rawArrivalDate = flight.arrivalDetails.arrivalTime["$date"]>
                            ${rawArrivalDate?datetime("yyyy-MM-dd'T'HH:mm")?string("dd MMM, hh:mm a")}
                          <#else>
                            —
                          </#if>
                        </td>
                        <td style="border: 1px solid #ccc; padding: 8px;">
                          ${flight.departureDetails.airportDetails.code} T${flight.departureDetails.airportDetails.gate!""} -&gt;
                          ${flight.arrivalDetails.airportDetails.code} T${flight.arrivalDetails.airportDetails.gate!""}
                        </td>
                      </tr>

                      <#-- Optional Layover -->
                      <#if flight_index + 1 < segmentList?size && flight.layoverDuration?? && flight.layoverDuration?number gt 0>
                        <#assign minutes = flight.layoverDuration?replace(",", "")?number>
                        <#assign hours = (minutes / 60)?int>
                        <#assign mins = (minutes % 60)?int>
                        <tr>
                          <td colspan="6" style="text-align: center; font-weight: bold; font-family: 'Times New Roman', Times, serif; padding: 8px; border: 1px solid #ccc;">
                            Layover of ${hours}h ${mins}m
                          </td>
                        </tr>
                      </#if>
                    </tbody>
                  </table>
                </#list>
              </#list>
            </#if>
          </div>
          </div>

          <div style="font-weight: bold; font-size: 16px; margin: 20px 0 10px 0; font-family: 'Times New Roman', Times, serif;">
                Passenger &amp; Add-ons Summary
          </div>

          <#-- Passengers Table -->
          <#if metadata.passengers?? && metadata.passengers?size gt 0>
            <table class="no-page-break" style="width: 100%; border-collapse: collapse; font-size: 14px; font-family: 'Times New Roman', Times, serif; margin-top: 20px;">
              <thead>
                <tr>
                  <th style="border: 1px solid #ccc; padding: 8px; font-weight: bold;">Passenger Name</th>
                  <th style="border: 1px solid #ccc; padding: 8px; font-weight: bold;">Email</th>
                  <th style="border: 1px solid #ccc; padding: 8px; font-weight: bold;">Ticket Status</th>
                </tr>
              </thead>
              <tbody>
                <#list metadata.passengers as p>
                  <tr>
                    <td style="border: 1px solid #ccc; padding: 8px;">${p.title} ${p.firstName} ${p.lastName}</td>
                    <td style="border: 1px solid #ccc; padding: 8px;">${p.email!""}</td>
                    <td style="border: 1px solid #ccc; padding: 8px;">${p.ticket.status}</td>
                  </tr>
                </#list>
              </tbody>
            </table>
          </#if>

          <div class="no-page-break"  style="font-family: 'Times New Roman', Times, serif; font-size: 14px; margin-top: 24px;">
            <div style="font-weight: bold; font-size: 16px; margin: 24px 0 10px 0; font-family: 'Times New Roman', Times, serif;">
                                  Fare Summary
                      </div>

                                <!-- Fare Summary Table -->
                                <table style="width: 100%; border-collapse: collapse; font-size: 14px; font-family: 'Times New Roman', Times, serif; border: 1px solid #ccc;">
                                  <thead>
                                    <tr>
                                      <th style="border: 1px solid #ccc; padding: 8px; text-align: left; font-weight: bold; font-family: 'Times New Roman', Times, serif;">Description</th>
                                      <th style="border: 1px solid #ccc; padding: 8px; text-align: left; font-weight: bold; font-family: 'Times New Roman', Times, serif;">Amount</th>
                                    </tr>
                                  </thead>
                                  <tbody>
                                    <tr>
                                      <td style="border: 1px solid #ccc; padding: 8px; font-family: 'Times New Roman', Times, serif;">Base Fare</td>
                                      <td style="border: 1px solid #ccc; padding: 8px;">${priceSummary.details.publishedPrice}</td>
                                    </tr>
                                    <tr>
                                      <td style="border: 1px solid #ccc; padding: 8px; font-family: 'Times New Roman', Times, serif;">Discount Applied</td>
                                      <td style="border: 1px solid #ccc; padding: 8px;">${priceSummary.details.discountAmount}</td>
                                    </tr>
                                    <tr>
                                      <td style="border: 1px solid #ccc; padding: 8px; font-family: 'Times New Roman', Times, serif;">Fastays Fees and Taxes</td>
                                      <td style="border: 1px solid #ccc; padding: 8px;">${priceSummary.taxesAndOtherCharges}</td>
                                    </tr>
                                    <tr>
                                      <td style="border: 1px solid #ccc; padding: 8px; font-weight: bold; font-family: 'Times New Roman', Times, serif;">Total Amount Paid</td>
                                      <td style="border: 1px solid #ccc; padding: 8px; font-weight: bold;">${priceSummary.totalAmount}</td>
                                    </tr>
                                    <tr>
                                      <td style="border: 1px solid #ccc; padding: 8px; font-weight: bold; font-family: 'Times New Roman', Times, serif;">Total Refund Amount</td>
                                      <td style="border: 1px solid #ccc; padding: 8px; font-weight: bold;">${refundResponse.amount}</td>
                                    </tr>
                                  </tbody>
                                </table>
          </div>



                    <!-- Payment Details Section -->
                              <div class="no-page-break"  style="font-family: 'Times New Roman', Times, serif; font-size: 13px; margin-top: 24px;">
                                <div style="font-weight: bold; font-size: 16px; margin-bottom: 8px; font-family: 'Times New Roman', Times, serif;">
                                  Payment Details
                                </div>

                                <div style="margin-bottom: 4px;">
                                  <span style="font-weight: bold;">Payment Method:</span>
                                  <span>${paymentDetails.method}</span>
                                </div>

                                <div style="margin-bottom: 4px;">
                                  <span style="font-weight: bold;">Transaction ID:</span>
                                  <span>${paymentId}</span>
                                </div>

                                <div style="margin-bottom: 4px;">
                                  <#if createdDate??>
                                    <div><span style="font-weight: bold;">Payment Date:</span>
                                        ${createdDate?datetime("yyyy-MM-dd HH:mm:ss")?string("dd MMM yyyy, hh:mm a")}
                                    </div>
                                  </#if>
                                </div>


                                <hr style="border: 0; border-top: 1px solid #ccc; margin: 7;" />
                              </div>

                               <!-- Thank You and Contact Info -->
                                                                                                    <div class="no-page-break" style="font-family: 'Times New Roman', Times, serif; font-size: 18px; margin-top: 16px; line-height: 1.2;">
                                                                                                      <div style="margin-bottom: 4px;">
                                                                                                        Thank you for booking with <span style="font-weight:bold;">Fastays</span>, for terms and conditions visit <br />
                                                                                                        <a href="${customerTermsAndCondition}" style="color: #000; font-weight: bold; font-size: 15px;">Fastays Terms and Conditions</a>
                                                                                                      </div>

                                                                                                      <div style="font-family: 'Times New Roman', Times, serif; font-size: 15px; margin-top: 8px; line-height: 1.4;">
                                                                                                        <div>
                                                                                                          📧 <a href="${customerSupportUrl}" style="color: #007bff; text-decoration: underline;">info@fastays.com</a>
                                                                                                        </div>

                                                                                                        <div>📞 +91-9876-123-123</div>
                                                                                                        <div>
                                                                                                          <a href="${customerUrl}" style="color: #007bff; text-decoration: underline;">Fastays</a>
                                                                                                        </div>
                                                                                                      </div>
                                                                                                    </div>

       </div>
  </body>
</html>