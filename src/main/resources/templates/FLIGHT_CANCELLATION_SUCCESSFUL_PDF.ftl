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
              margin-bottom: 20px;
              border-bottom: 1px solid #000;
              padding-bottom: 10px;
            }

            .logo-container img {
              height: 60px;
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


           <!-- Title -->
           <div class="title" style="font-weight: bold;">Flight Cancellation Invoice</div>

           <!-- Invoice Details -->
           <div class="details">
           <#if invoiceNumber?? && invoiceNumber?has_content>
             <div><span style="font-weight:bold; font-family: 'Times New Roman', Times, serif;">Invoice No:</span> ${invoiceNumber}</div>
           <#else>
             <div><span style="font-weight:bold; font-family: 'Times New Roman', Times, serif;">Invoice No:</span> A0011/Fly/Fastays/072025</div>
           </#if>
           <#if childBookings?? && childBookings?size gt 0>
               <div>
                   <span style="font-weight:bold; font-family: 'Times New Roman', Times, serif; font-size:13">Booking ID:</span>
                   <#list childBookings as booking>
                       ${booking.thirdPartyBookingId}<#if booking_has_next>, </#if>
                   </#list>
               </div>
           </#if>
           <#if createdDate??>
             <#assign parsedDate = createdDate?datetime("yyyy-MM-dd HH:mm:ss")>
             <div>
               <span style="font-weight:bold; font-family: 'Times New Roman', Times, serif;">Invoice Date:</span>
               ${parsedDate?string("dd MMM yyyy, hh:mm a")}
             </div>
           </#if>
           <#if childBookings?? && childBookings?size gt 0>
             <#assign firstChildBookings = childBookings[0]>
             <#if firstChildBookings.bookingDetails.segments?? && firstChildBookings.bookingDetails.segments?size gt 0>
               <#assign firstSegment = firstChildBookings.bookingDetails.segments[0]>
               <#if firstSegment.departureTime??>
                 <div><span style="font-weight:bold; font-family: 'Times New Roman', Times, serif;">Cancellation Date:</span>
                   ${updatedDate?datetime("yyyy-MM-dd'T'HH:mm:ss")?string("dd MMM yyyy, hh:mm a")}
                 </div>
               </#if>
             </#if>
           </#if>
           </div>
               <hr style="border: 0; border-top: 1px solid #ccc; margin: 5;" />
          </div>

          <div style="margin-top: 15px;">
                      <div style="font-weight: bold; font-size: 16px; margin-bottom: 8px; font-family: 'Times New Roman', Times, serif; padding-bottom: 6px;">
                        Flight Summary
                      </div>

                      <#if childBookings?? && childBookings?size gt 0>
                        <#list childBookings as childBooking>
                          <table class="no-page-break" style="width: 100%; border-collapse: collapse; font-size: 14px; font-family: 'Times New Roman', Times, serif;">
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
                              <#if childBookings?? && childBookings?size gt 0>
                                <#assign childBooking = childBookings[0]>
                                <#list childBooking.bookingDetails.segments as flight>
                                  <tr>
                                    <td style="border: 1px solid #ccc; padding: 8px;">${flight.airlineInfo.name!"-"}</td>
                                    <td style="border: 1px solid #ccc; padding: 8px;">${flight.airlineInfo.flightNo!"-"}</td>
                                    <td style="border: 1px solid #ccc; padding: 8px;">
                                      ${flight.departureDetails.airportDetails.cityName!"-"} -&gt; ${flight.arrivalDetails.airportDetails.cityName!"-"}
                                    </td>
                                    <td style="border: 1px solid #ccc; padding: 8px;">
                                      ${flight.departureDetails.departureTime?datetime("yyyy-MM-dd'T'HH:mm:ss")?string("dd MMM, hh:mm a")}
                                    </td>
                                    <td style="border: 1px solid #ccc; padding: 8px;">
                                      ${flight.arrivalDetails.arrivalTime?datetime("yyyy-MM-dd'T'HH:mm:ss")?string("dd MMM, hh:mm a")}
                                    </td>
                                    <td style="border: 1px solid #ccc; padding: 8px;">
                                      ${flight.departureDetails.airportDetails.code!"-"} T${flight.departureDetails.airportDetails.gate!"-"} -&gt;
                                      ${flight.arrivalDetails.airportDetails.code!"-"} T${flight.arrivalDetails.airportDetails.gate!"-"}
                                    </td>
                                  </tr>

                                  <#-- Optional: Layover -->
                                  <#if flight_index + 1 < childBooking.bookingDetails.segments?size>
                                      <#assign nextFlight = childBooking.bookingDetails.segments[flight_index + 1]>
                                      <#if nextFlight.layoverDuration?? && nextFlight.layoverDuration?replace(",", "")?number gt 0>
                                        <#assign minutes = nextFlight.layoverDuration?replace(",", "")?number>
                                        <#assign hours = (minutes / 60)?int>
                                        <#assign mins = (minutes % 60)?int>
                                        <tr>
                                          <td colspan="6" style="text-align: center; font-weight: bold; padding: 8px; border: 1px solid #ccc;">
                                            Layover of ${hours}h ${mins}m
                                          </td>
                                        </tr>
                                      </#if>
                                    </#if>
                                </#list>
                              </#if>
                            </tbody>
                          </table>
                          <br/>
                        </#list>
                      </#if>
                    </div>

                    <div class="frame-4" style="display: flex; flex-direction: column; gap: 6px; font-family: 'Times New Roman', Times, serif; font-size: 13px;">
                                <#if childBookings?? && childBookings?size gt 0>
                                  <#assign firstChildBookings = childBookings[0]>
                                  <div>
                                    <span style="font-weight: bold; font-family: 'Times New Roman', Times, serif;">PNR:</span>
                                    <span style="font-weight: normal;">${firstChildBookings.thirdPartyPnr}</span>
                                  </div>
                                </#if>
                                <#if childBookings?? && childBookings?size gt 0>
                                  <#assign totalPassengers = childBookings[0].bookingDetails.passengers?size>
                                  <div>
                                    <span style="font-weight: bold; font-family: 'Times New Roman', Times, serif;">Passengers:</span>
                                    <span style="font-weight: normal;">${totalPassengers}</span>
                                  </div>
                                </#if>
                              </div>

                    <div style="font-weight: bold; font-size: 16px; margin: 20px 0 10px 0; font-family: 'Times New Roman', Times, serif;">
                                  Passenger &amp; Add-ons Summary
                    </div>

                      <#if childBookings?? && childBookings?size gt 0>
                        <#list childBookings as childBooking>
                          <#list childBooking.bookingDetails.segments as segment>
                            <div style="font-weight: bold; font-size: 14px; margin: 20px 0 10px 0; font-family: 'Times New Roman', Times, serif;">
                              ${segment.departureDetails.airportDetails.cityName!"-"} To ${segment.arrivalDetails.airportDetails.cityName!"-"}
                            </div>

                            <table class="no-page-break" style="width: 100%; border-collapse: collapse; font-size: 13px; font-family: 'Times New Roman', Times, serif; margin-bottom: 12px;">
                              <thead>
                                <tr>
                                  <th style="border: 1px solid #ccc; padding: 8px; font-weight: bold;">Passenger Name</th>
                                  <th style="border: 1px solid #ccc; padding: 8px; font-weight: bold;">Ticket No</th>
                                  <th style="border: 1px solid #ccc; padding: 8px; font-weight: bold;">Seat</th>
                                  <th style="border: 1px solid #ccc; padding: 8px; font-weight: bold;">Meal</th>
                                  <th style="border: 1px solid #ccc; padding: 8px; font-weight: bold;">Extra Baggage</th>
                                </tr>
                              </thead>
                              <tbody>
                                <#list childBooking.bookingDetails.passengers as passenger>
                                  <#assign showPassenger = false>
                                  <#assign passengerTicketId = passenger.ticket.ticketId?c>
                                  <#list childBooking.tickets as ticket>
                                    <#if ticket.thirdPartyTicketId?string == passengerTicketId && ticket.bookingStatus == "CANCELLATION_SUCCESSFUL">
                                      <#assign showPassenger = true>
                                    </#if>
                                  </#list>

                                  <#if showPassenger>
                                    <tr>
                                      <td style="border: 1px solid #ccc; padding: 8px;">${passenger.name!"-"}</td>
                                      <td style="border: 1px solid #ccc; padding: 8px;">${passenger.ticket.ticketNumber!"-"}</td>
                                      <td style="border: 1px solid #ccc; padding: 8px;">
                                        <#if passenger.segmentAdditionalInfo?? && passenger.segmentAdditionalInfo?size gt segment_index && passenger.segmentAdditionalInfo[segment_index].seat??>
                                          ${passenger.segmentAdditionalInfo[segment_index].seat!"-"}
                                        <#else>—</#if>
                                      </td>
                                      <td style="border: 1px solid #ccc; padding: 8px;">
                                        <#if passenger.segmentAdditionalInfo?? && passenger.segmentAdditionalInfo?size gt segment_index && passenger.segmentAdditionalInfo[segment_index].meal??>
                                          ${passenger.segmentAdditionalInfo[segment_index].meal!"-"}
                                        <#else>—</#if>
                                      </td>
                                      <td style="border: 1px solid #ccc; padding: 8px;">
                                        <#if passenger.segmentAdditionalInfo?? && passenger.segmentAdditionalInfo?size gt segment_index && passenger.segmentAdditionalInfo[segment_index].baggage??>
                                          ${passenger.segmentAdditionalInfo[segment_index].baggage!"-"}
                                        <#else>—</#if>
                                      </td>
                                    </tr>
                                  </#if>
                                </#list>
                              </tbody>
                            </table>
                          </#list>
                        </#list>
                      </#if>

          <div class="no-page-break"  style="font-family: 'Times New Roman', Times, serif; font-size: 13px; margin-top: 24px;">
          <div style="font-weight: bold; font-size: 16px; margin: 24px 0 10px 0; font-family: 'Times New Roman', Times, serif;">
                      Fare Summary
                    </div>

                    <!-- Fare Summary Table -->
                    <table class="no-page-break" style="width: 100%; border-collapse: collapse; font-size: 13px; font-family: 'Times New Roman', Times, serif; border: 1px solid #ccc;">
                      <thead>
                        <tr>
                          <th style="border: 1px solid #ccc; padding: 8px; text-align: left; font-weight: bold; font-family: 'Times New Roman', Times, serif;">Description</th>
                          <th style="border: 1px solid #ccc; padding: 8px; text-align: left; font-weight: bold; font-family: 'Times New Roman', Times, serif;">Amount</th>
                        </tr>
                      </thead>
                      <tbody>
                        <tr>
                          <td style="border: 1px solid #ccc; padding: 8px;font-family: 'Times New Roman', Times, serif; ">Base Fare</td>
                          <td style="border: 1px solid #ccc; padding: 8px;">
                              <#if priceSummary.details.publishedPrice??>
                                ${priceSummary.details.publishedPrice}
                              <#else>
                                —
                              </#if>
                            </td>
                        </tr>
                        <tr>
                          <td style="border: 1px solid #ccc; padding: 8px;  font-family: 'Times New Roman', Times, serif;">Special Service Charges</td>
                          <td style="border: 1px solid #ccc; padding: 8px;">
                           <#if priceSummary.details.publishedPriceWithAddons??>
                             <#assign publishedPrice = priceSummary.details.publishedPrice?string?replace(",", "")?number>
                             <#assign publishedPriceWithAddons = priceSummary.details.publishedPriceWithAddons?string?replace(",", "")?number>

                             <#if publishedPriceWithAddons == 0>
                               0
                             <#else>
                               ${publishedPriceWithAddons - publishedPrice}
                             </#if>
                           <#else>
                             —
                           </#if>
                          </td>
                        </tr>
                        <tr>
                          <td style="border: 1px solid #ccc; padding: 8px;  font-family: 'Times New Roman', Times, serif;">Insurance Amount</td>
                          <td style="border: 1px solid #ccc; padding: 8px;">
                            <#assign insuranceAmount = 0>
                            <#if priceSummary.details.addOns?? && (priceSummary.details.addOns?size > 0)>
                              <#list priceSummary.details.addOns as addon>
                                <#if addon.type == "Insurance">
                                  <#assign insuranceAmount = addon.price>
                                </#if>
                              </#list>
                            </#if>
                            ${insuranceAmount}
                          </td>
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
                          <td style="border: 1px solid #ccc; padding: 8px; font-family: 'Times New Roman', Times, serif;">Cancellation Charges</td>

                          <#if priceSummary?? && priceSummary.totalAmount?? && refundsToUser?? && refundsToUser?size gt 0 && childBookings??>

                            <#assign cancellationCharge = 0>
                            <#assign lastRefund = refundsToUser[refundsToUser?size - 1]>

                            <#list lastRefund.ticketIds as ticketId>
                              <#list childBookings as booking>
                                <#if booking.tickets??>
                                  <#list booking.tickets as ticket>
                                    <#if ticket.thirdPartyTicketId?? && (ticket.thirdPartyTicketId?string == ticketId)>
                                      <#if ticket.thirdPartyCancellationResponse?? && ticket.thirdPartyCancellationResponse.CancellationCharge??>
                                        <#assign cancellationCharge += ticket.thirdPartyCancellationResponse.CancellationCharge>
                                      </#if>
                                    </#if>
                                  </#list>
                                </#if>
                              </#list>
                            </#list>

                            <td style="border: 1px solid #ccc; padding: 8px;">
                              ₹ ${cancellationCharge?string["0.##"]}
                            </td>

                          <#else>
                            <td style="border: 1px solid #ccc; padding: 8px;">
                              Not Available
                            </td>
                          </#if>

                        </tr>
                        <tr>
                          <td style="border: 1px solid #ccc; padding: 8px;  font-family: 'Times New Roman', Times, serif;">Total Amount Paid</td>
                          <td style="border: 1px solid #ccc; padding: 8px; font-weight: bold;">${priceSummary.totalAmount}</td>
                        </tr>
                        <tr>
                          <td style="border: 1px solid #ccc; padding: 8px;  font-family: 'Times New Roman', Times, serif;">Total Refund</td>

                          <#if refundsToUser?? && refundsToUser?size gt 0>
                            <#assign lastIndex = refundsToUser?size - 1>
                            <#if refundsToUser[lastIndex].totalRefundAmount??>
                              <td style="border: 1px solid #ccc; padding: 8px;">
                                ${refundsToUser[lastIndex].totalRefundAmount}
                              </td>
                            <#else>
                              <td style="border: 1px solid #ccc; padding: 8px;">-</td>
                            </#if>
                          <#else>
                            <td style="border: 1px solid #ccc; padding: 8px;">-</td>
                          </#if>

                        </tr>
                      </tbody>
                    </table>
           </div>

                    <!-- Payment Details Section -->
                              <div class="no-page-break" style="font-family: 'Times New Roman', Times, serif; font-size: 13px; margin-top: 24px;">
                                <div style="font-weight: bold; font-size: 16px; margin-bottom: 8px; font-family: 'Times New Roman', Times, serif;">
                                  Payment Details
                                </div>

                                <div style="margin-bottom: 4px;">
                                  <span style="font-weight: bold; ">Payment Method:</span>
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