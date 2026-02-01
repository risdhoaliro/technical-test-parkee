*** Settings ***
Documentation       Element locators for Online Receipt page.


*** Variables ***
# ==================== HEADER SECTION ====================
${logoParkeHeader}          id:receipt-pp-location-logo
${txtLocationName}          id=receipt-locatioName
${txtOperator}              xpath://h6[@id='text-operated-by']/parent::div
${imgOperatorLogo}          id=receipt-pp-logo
${txtTotalAmount}           id=receipt-totalAmount
${txtTransactionCode}       id=receipt-parkingSlipNumber

# ==================== RATING SECTION ====================
${containerRating}          xpath=//div[normalize-space(text())='Your Rating']
${iconRatingStar}           xpath=//span[@class='MuiRating-root MuiRating-sizeMedium Mui-readOnly MuiRating-readOnly mui-17uxjxp']//span[contains(@class,'MuiRating-icon')]

# ==================== PARKING DETAILS SECTION ====================
${btnParkingDetails}        xpath://button[contains(.,'Parking Details')]
${txtVehicleNumber}         id=receipt-vehicleNumber
${txtVehicleType}           id=receipt-vehicleTypeAlias
${txtExitGate}              id=receipt-exitGateName
${txtEntryTime}             id=receipt-entryTime
${txtExitTime}              id=receipt-exitTime
${txtDuration}              id=receipt-duration
${txtInsuranceType}         id=receipt-insuranceType

# ==================== FEE BREAKDOWN SECTION ====================
${txtParkingFee}            id=receipt-parkingFee
${txtInsuranceFee}          id=receipt-insuranceFee
${txtStandardFee}           id=receipt-priceSession
${txtOvernightFee}          id=receipt-overnightFee
${txtDiscount}              id=receipt-discountAmount
${txtPromo}                 id=receipt-promoAmount
${txtTotalFee}              id=receipt-totalAmountDetails
${txtTaxNote}               id=receipt-taxAndServiceApplied

# ==================== PAYMENT SECTION ====================
${btnPaymentDetails}        xpath://button[contains(.,'Payment Details')]
${txtPaymentMethod}         id=receipt-paymentMethod
${txtPaymentAmount}         id=receipt-totalAmountByPaymentMethod

# ==================== ACTION BUTTONS ====================
${btnShareReceipt}          id=button-share-receipt
${btnDownload}              id=button-download-receipt
${dialogShareOptions}       ${EMPTY}    # TODO: Add locator

# ==================== FOOTER SECTION ====================
${linkContactUs}            id=contact-us-link
${iconInstagram}            id=image-link-instagram
${iconMedium}               id=image-link-medium
${iconFacebook}             id=image-link-facebook
${txtPoweredByParkee}       xpath=//h6[contains(text(),'Powered by')]

# ==================== ERROR PAGE ====================
${txtErrorMessage}          id=title-component-not-found
${txtErrorDescription}      id=sub-title-component-not-found
${btnContactUsError}        id=not-found-button-contact-us
${txtServerErrorMessage}    id=sub-title-component-location-down
${btnRetryError}            id=location-down-button-retry
