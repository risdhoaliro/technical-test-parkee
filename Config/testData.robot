*** Settings ***
Documentation       Test data configuration for Parkee automation testing.
...                 Contains expected values and test URLs for verification.


*** Variables ***
# Online Receipt - Test URLs
${receiptBaseUrl}               https://r.parkee.app/
${receiptLocationCode}          06R
${receiptValidBarcode}          06R4OL0DACB0
${receiptInvalidBarcode}        123INVALID456
${receiptXssBarcode}            <script>alert('XSS')</script>
${receiptSqlBarcode}            ' OR '1'='1
${receiptNullBarcode}           null
${receiptMixedCaseBarcode}      06r4ol0DaCb0

# Constructed URLs
${receiptUrl}                   ${receiptBaseUrl}?l=${receiptLocationCode}&ps=${receiptValidBarcode}
${invalidReceiptUrl}            ${receiptBaseUrl}?l=${receiptLocationCode}&ps=${receiptInvalidBarcode}
${emptyBarcodeUrl}              ${receiptBaseUrl}
${xssBarcodeUrl}                ${receiptBaseUrl}?l=${receiptLocationCode}&ps=${receiptXssBarcode}
${sqlInjectionUrl}              ${receiptBaseUrl}?l=${receiptLocationCode}&ps=${receiptSqlBarcode}
${spaceBarcodeUrl}              ${receiptBaseUrl}?l=${receiptLocationCode}&ps=%20%20%20
${nullBarcodeUrl}               ${receiptBaseUrl}?l=${receiptLocationCode}&ps=${receiptNullBarcode}
${mixedCaseBarcodeUrl}          ${receiptBaseUrl}?l=${receiptLocationCode}&ps=${receiptMixedCaseBarcode}

# Online Receipt - Expected Values (Header Section)
${expectedLocation}             Centrepark Biak
${expectedOperator}             PARKEE
${expectedTransactionCode}      06R4OL0DACB0
${expectedTotalAmount}          IDR 10

# Online Receipt - Expected Values (Parking Details Section)
${expectedVehicleNumber}        B123HO
${expectedVehicleType}          CAR
${expectedExitGate}             PK CLOUD
${expectedEntryTime}            18 Apr 2024, 14:31
${expectedExitTime}             18 Apr 2024, 14:33
${expectedDuration}             0days 0hours 2min
${expectedInsuranceType}        STANDARD

# Online Receipt - Expected Values (Fee Breakdown Section)
${expectedParkingFee}           IDR 10
${expectedInsuranceFee}         IDR 0
${expectedStandardFee}          IDR 0
${expectedOvernightFee}         IDR 0
${expectedDiscount}             IDR 0
${expectedPromo}                IDR 0
${expectedTotalFee}             IDR 10

# Online Receipt - Expected Values (Payment Section)
${expectedPaymentMethod}        Dana
${expectedPaymentAmount}        IDR 10

# Online Receipt - Expected Values (Footer Section)
${expectedTaxNote}              all taxes and services are applied and included
${expectedPoweredBy}            Powered by PARKEE
${expectedWhatsAppDomain}       api.whatsapp.com
${expectedWhatsAppPhone}        phone=628118754321

# Online Receipt - Actual Values for Comparison (from screenshot)
${actualLocation}               Centrepark Biak
${actualOperator}               PARKEE
${actualTransactionCode}        06R4OL0DACB0
${actualTotalAmount}            IDR 10

# Error Messages
${errorTicketNotFound}          Sorry we couldn't find that ticket
${errorServerDown}              Something went wrong with the location's server
