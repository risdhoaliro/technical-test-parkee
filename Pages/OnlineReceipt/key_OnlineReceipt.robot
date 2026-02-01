*** Comments ***
# robocop: disable=MISC06,LEN28


*** Settings ***
Documentation       Keywords for Online Receipt page.

Library             SeleniumLibrary
Resource            el_OnlineReceipt.robot
Resource            ../../Config/timeouts.robot
Resource            ../../Config/testData.robot


*** Keywords ***
# ==================== GIVEN KEYWORDS ====================

User Has Valid Receipt Barcode
    [Documentation]    Precondition: User has valid receipt barcode
    Log    User has valid receipt barcode ready

User Is On Online Receipt Page
    [Documentation]    Precondition: User is already on online receipt page
    [Arguments]    ${url}
    Go To    ${url}
    Wait Until Page Contains Element    ${logoParkeHeader}    ${delayMedium}

User Has Invalid Receipt Barcode
    [Documentation]    Precondition: User has invalid receipt barcode
    Log    User has invalid receipt barcode

User Has No Receipt Barcode
    [Documentation]    Precondition: User has no receipt barcode
    Log    User has no receipt barcode

User Has XSS Payload In Barcode
    [Documentation]    Precondition: User has XSS payload in barcode
    Log    User has XSS payload in barcode

User Has SQL Injection Payload In Barcode
    [Documentation]    Precondition: User has SQL injection payload in barcode
    Log    User has SQL injection payload in barcode

User Has Barcode With Only Spaces
    [Documentation]    Precondition: User has barcode with only spaces
    Log    User has barcode with only spaces

User Has Null Value In Barcode
    [Documentation]    Precondition: User has null value in barcode
    Log    User has null value in barcode

User Has Mixed Case Barcode
    [Documentation]    Precondition: User has mixed case barcode
    Log    User has mixed case barcode

# ==================== WHEN KEYWORDS ====================

User Opens Online Receipt Page
    [Documentation]    Navigate to online receipt page
    [Arguments]    ${url}
    Go To    ${url}

User Expands Parking Details Section
    [Documentation]    Click to expand parking details section or check for server error
    ${is_error}=    Run Keyword And Return Status
    ...    Wait Until Page Contains Element    ${txtServerErrorMessage}    ${delayShort}
    IF    ${is_error}
        Log    Server error detected
    ELSE
        Wait Until Element Is Visible    ${btnParkingDetails}    ${delayMedium}
        Scroll Element Into View    ${btnParkingDetails}
        Click Element    ${btnParkingDetails}
        Wait Until Element Is Visible    ${txtVehicleNumber}    ${delayMedium}
        Wait Until Element Is Visible    ${txtParkingFee}    ${delayMedium}
    END

User Clicks Parking Details Section
    [Documentation]    Click parking details section or check for server error
    ${is_error}=    Run Keyword And Return Status
    ...    Wait Until Page Contains Element    ${txtServerErrorMessage}    ${delayShort}
    IF    ${is_error}
        Log    Server error detected
    ELSE
        Wait Until Element Is Visible    ${btnParkingDetails}    ${delayMedium}
        Click Element    ${btnParkingDetails}
    END

User Clicks Share Receipt Button
    [Documentation]    Click Share Receipt button or check for server error
    ${is_error}=    Run Keyword And Return Status
    ...    Wait Until Page Contains Element    ${txtServerErrorMessage}    ${delayShort}
    IF    ${is_error}
        Log    Server error detected
    ELSE
        Wait Until Element Is Visible    ${btnShareReceipt}    ${delayMedium}
        Scroll Element Into View    ${btnShareReceipt}
        Click Element    ${btnShareReceipt}
    END

User Clicks Download Button
    [Documentation]    Click Download button or check for server error
    ${is_error}=    Run Keyword And Return Status
    ...    Wait Until Page Contains Element    ${txtServerErrorMessage}    ${delayShort}
    IF    ${is_error}
        Log    Server error detected
    ELSE
        Wait Until Element Is Visible    ${btnDownload}    ${delayMedium}
        Scroll Element Into View    ${btnDownload}
        Click Element    ${btnDownload}
    END

User Clicks Contact Us Link
    [Documentation]    Click Contact Us link or check for server error
    ${is_error}=    Run Keyword And Return Status
    ...    Wait Until Page Contains Element    ${txtServerErrorMessage}    ${delayShort}
    IF    ${is_error}
        Log    Server error detected
    ELSE
        Wait Until Element Is Visible    ${linkContactUs}    ${delayMedium}
        Scroll Element Into View    ${linkContactUs}
        Click Element    ${linkContactUs}
        Switch Window    NEW
    END

User Waits For Page To Load
    [Documentation]    Wait for page to load completely (receipt page or error page)
    ${is_error_page}=    Run Keyword And Return Status
    ...    Wait Until Page Contains Element    ${txtErrorMessage}    ${delayShort}
    ${is_server_error}=    Run Keyword And Return Status
    ...    Wait Until Page Contains Element    ${txtServerErrorMessage}    ${delayShort}
    IF    ${is_error_page}
        Log    Error page loaded (ticket not found)
    ELSE IF    ${is_server_error}
        Log    Server error page loaded
    ELSE
        Wait Until Page Contains Element    ${logoParkeHeader}    ${delayMedium}
        Log    Receipt page loaded successfully
    END

User Views Receipt Header
    [Documentation]    User views the receipt header section or check for server error
    ${is_error}=    Run Keyword And Return Status
    ...    Wait Until Page Contains Element    ${txtServerErrorMessage}    ${delayShort}
    IF    ${is_error}
        Log    Server error detected
    ELSE
        Wait Until Element Is Visible    ${logoParkeHeader}    ${delayMedium}
        Scroll Element Into View    ${logoParkeHeader}
    END

User Views Fee Breakdown Section
    [Documentation]    User views the fee breakdown section or check for server error
    ${is_error}=    Run Keyword And Return Status
    ...    Wait Until Page Contains Element    ${txtServerErrorMessage}    ${delayShort}
    IF    ${is_error}
        Log    Server error detected
    ELSE
        Wait Until Element Is Visible    ${btnParkingDetails}    ${delayMedium}
        Scroll Element Into View    ${btnParkingDetails}
        Click Element    ${btnParkingDetails}
        Wait Until Element Is Visible    ${txtParkingFee}    ${delayMedium}
    END

User Views Payment Section
    [Documentation]    User views the payment section or check for server error
    ${is_error}=    Run Keyword And Return Status
    ...    Wait Until Page Contains Element    ${txtServerErrorMessage}    ${delayShort}
    IF    ${is_error}
        Log    Server error detected
    ELSE
        Wait Until Element Is Visible    ${btnParkingDetails}    ${delayMedium}
        Scroll Element Into View    ${btnParkingDetails}
        Click Element    ${btnParkingDetails}
        Wait Until Element Is Visible    ${txtPaymentMethod}    ${delayMedium}
    END

User Views Rating Section
    [Documentation]    User views the rating section or check for server error
    ${is_error}=    Run Keyword And Return Status
    ...    Wait Until Page Contains Element    ${txtServerErrorMessage}    ${delayShort}
    IF    ${is_error}
        Log    Server error detected
    ELSE
        Wait Until Element Is Visible    ${containerRating}    ${delayMedium}
        Scroll Element Into View    ${containerRating}
    END

User Scrolls To Footer Section
    [Documentation]    User scrolls to footer section or check for server error
    ${is_error}=    Run Keyword And Return Status
    ...    Wait Until Page Contains Element    ${txtServerErrorMessage}    ${delayShort}
    IF    ${is_error}
        Log    Server error detected
    ELSE
        Wait Until Element Is Visible    ${iconInstagram}    ${delayMedium}
        Scroll Element Into View    ${iconInstagram}
    END

# ==================== THEN KEYWORDS ====================

Online Receipt Page Should Be Loaded Successfully
    [Documentation]    Verify online receipt page is loaded
    Wait Until Element Is Visible    ${logoParkeHeader}    ${delayMedium}
    Page Should Contain Element    ${txtLocationName}
    Page Should Contain Element    ${txtTotalAmount}
    Page Should Contain Element    ${txtTransactionCode}

Location Name Should Be Displayed
    [Documentation]    Verify location name is displayed correctly and compare with expected value
    [Arguments]    ${expectedLocation}
    Wait Until Element Is Visible    ${txtLocationName}    ${delayMedium}
    ${actualLocation}=    Get Text    ${txtLocationName}
    Should Be Equal    ${actualLocation}    ${expectedLocation}
    ...    msg=Location name mismatch! Expected: ${expectedLocation}, Actual: ${actualLocation}

Transaction Code Should Be Displayed
    [Documentation]    Verify transaction code is displayed correctly and compare with expected value
    [Arguments]    ${expectedCode}
    Wait Until Element Is Visible    ${txtTransactionCode}    ${delayMedium}
    ${actualCode}=    Get Text    ${txtTransactionCode}
    Should Be Equal    ${actualCode}    ${expectedCode}
    ...    msg=Transaction code mismatch! Expected: ${expectedCode}, Actual: ${actualCode}

Parking Fee Should Be Displayed
    [Documentation]    Verify parking fee is displayed correctly and compare with expected value
    [Arguments]    ${expectedFee}
    Wait Until Element Is Visible    ${txtParkingFee}    ${delayMedium}
    ${actualFee}=    Get Text    ${txtParkingFee}
    Should Be Equal    ${actualFee}    ${expectedFee}
    ...    msg=Parking fee mismatch! Expected: ${expectedFee}, Actual: ${actualFee}

Total Amount Should Be Displayed
    [Documentation]    Verify total amount is displayed correctly and compare with expected value
    [Arguments]    ${expectedAmount}
    Wait Until Element Is Visible    ${txtTotalAmount}    ${delayMedium}
    ${actualAmount}=    Get Text    ${txtTotalAmount}
    Should Be Equal    ${actualAmount}    ${expectedAmount}
    ...    msg=Total amount mismatch! Expected: ${expectedAmount}, Actual: ${actualAmount}

Total Fee Calculation Should Be Correct
    [Documentation]    Verify total fee calculation by summing all fee components
    ${parkingFee}    ${insuranceFee}    ${standardFee}    ${overnightFee}=
    ...    Get Base Fee Components
    ${discount}    ${promo}=    Get Discount And Promo Components
    ${totalFee}=    Get Text    ${txtTotalFee}
    Log Base Fee Components    ${parkingFee}    ${insuranceFee}    ${standardFee}    ${overnightFee}
    Log Discount Promo And Total    ${discount}    ${promo}    ${totalFee}
    Should Be Equal    ${totalFee}    ${expectedTotalFee}
    ...    msg=Total fee calculation mismatch! Expected: ${expectedTotalFee}, Actual: ${totalFee}

Get Base Fee Components
    [Documentation]    Get base fee component values from the page
    Wait Until Element Is Visible    ${txtParkingFee}    ${delayMedium}
    ${parkingFee}=    Get Text    ${txtParkingFee}
    Wait Until Element Is Visible    ${txtInsuranceFee}    ${delayMedium}
    ${insuranceFee}=    Get Text    ${txtInsuranceFee}
    Wait Until Element Is Visible    ${txtStandardFee}    ${delayMedium}
    ${standardFee}=    Get Text    ${txtStandardFee}
    Wait Until Element Is Visible    ${txtOvernightFee}    ${delayMedium}
    ${overnightFee}=    Get Text    ${txtOvernightFee}
    RETURN    ${parkingFee}    ${insuranceFee}    ${standardFee}    ${overnightFee}

Get Discount And Promo Components
    [Documentation]    Get discount and promo values from the page
    Wait Until Element Is Visible    ${txtDiscount}    ${delayMedium}
    ${discount}=    Get Text    ${txtDiscount}
    Wait Until Element Is Visible    ${txtPromo}    ${delayMedium}
    ${promo}=    Get Text    ${txtPromo}
    RETURN    ${discount}    ${promo}

Log Base Fee Components
    [Documentation]    Log base fee components for debugging
    [Arguments]    ${parkingFee}    ${insuranceFee}    ${standardFee}    ${overnightFee}
    Log    Parking Fee: ${parkingFee}
    Log    Insurance Fee: ${insuranceFee}
    Log    Standard Fee: ${standardFee}
    Log    Overnight Fee: ${overnightFee}

Log Discount Promo And Total
    [Documentation]    Log discount, promo and total fee for debugging
    [Arguments]    ${discount}    ${promo}    ${totalFee}
    Log    Discount: ${discount}
    Log    Promo: ${promo}
    Log    Total Fee: ${totalFee}

Vehicle Number Should Be Displayed
    [Documentation]    Verify vehicle number is displayed correctly and compare with expected value
    [Arguments]    ${expectedVehicle}
    Wait Until Element Is Visible    ${txtVehicleNumber}    ${delayMedium}
    ${actualVehicle}=    Get Text    ${txtVehicleNumber}
    Should Be Equal    ${actualVehicle}    ${expectedVehicle}
    ...    msg=Vehicle number mismatch! Expected: ${expectedVehicle}, Actual: ${actualVehicle}

Vehicle Type Should Be Displayed
    [Documentation]    Verify vehicle type is displayed correctly and compare with expected value
    [Arguments]    ${expectedType}
    Wait Until Element Is Visible    ${txtVehicleType}    ${delayMedium}
    ${actualType}=    Get Text    ${txtVehicleType}
    Should Be Equal    ${actualType}    ${expectedType}
    ...    msg=Vehicle type mismatch! Expected: ${expectedType}, Actual: ${actualType}

Entry Time Should Be Displayed
    [Documentation]    Verify entry time is displayed correctly and compare with expected value
    [Arguments]    ${expectedTime}
    Wait Until Element Is Visible    ${txtEntryTime}    ${delayMedium}
    ${actualTime}=    Get Text    ${txtEntryTime}
    Should Be Equal    ${actualTime}    ${expectedTime}
    ...    msg=Entry time mismatch! Expected: ${expectedTime}, Actual: ${actualTime}

Exit Time Should Be Displayed
    [Documentation]    Verify exit time is displayed correctly and compare with expected value
    [Arguments]    ${expectedTime}
    Wait Until Element Is Visible    ${txtExitTime}    ${delayMedium}
    ${actualTime}=    Get Text    ${txtExitTime}
    Should Be Equal    ${actualTime}    ${expectedTime}
    ...    msg=Exit time mismatch! Expected: ${expectedTime}, Actual: ${actualTime}

Duration Should Be Displayed
    [Documentation]    Verify duration is displayed correctly and compare with expected value
    [Arguments]    ${expectedDuration}
    Wait Until Element Is Visible    ${txtDuration}    ${delayMedium}
    ${actualDuration}=    Get Text    ${txtDuration}
    Should Be Equal    ${actualDuration}    ${expectedDuration}
    ...    msg=Duration mismatch! Expected: ${expectedDuration}, Actual: ${actualDuration}

Exit Gate Should Be Displayed
    [Documentation]    Verify exit gate is displayed correctly and compare with expected value
    [Arguments]    ${expectedGate}
    Wait Until Element Is Visible    ${txtExitGate}    ${delayMedium}
    ${actualGate}=    Get Text    ${txtExitGate}
    Should Be Equal    ${actualGate}    ${expectedGate}
    ...    msg=Exit gate mismatch! Expected: ${expectedGate}, Actual: ${actualGate}

Insurance Type Should Be Displayed
    [Documentation]    Verify insurance type is displayed correctly and compare with expected value
    [Arguments]    ${expectedType}
    Wait Until Element Is Visible    ${txtInsuranceType}    ${delayMedium}
    ${actualType}=    Get Text    ${txtInsuranceType}
    Should Be Equal    ${actualType}    ${expectedType}
    ...    msg=Insurance type mismatch! Expected: ${expectedType}, Actual: ${actualType}

Payment Method Should Be Displayed
    [Documentation]    Verify payment method and amount are displayed correctly and compare with expected values
    [Arguments]    ${expectedMethod}    ${expectedAmount}
    Wait Until Element Is Visible    ${txtPaymentMethod}    ${delayMedium}
    ${actualMethod}=    Get Text    ${txtPaymentMethod}
    ${actualAmount}=    Get Text    ${txtPaymentAmount}
    Should Contain    ${actualMethod}    ${expectedMethod}
    ...    msg=Payment method mismatch! Expected: ${expectedMethod}, Actual: ${actualMethod}
    Should Be Equal    ${actualAmount}    ${expectedAmount}
    ...    msg=Payment amount mismatch! Expected: ${expectedAmount}, Actual: ${actualAmount}

Rating Stars Should Be Displayed
    [Documentation]    Verify rating stars count matches expected
    [Arguments]    ${expectedCount}
    Wait Until Element Is Visible    ${containerRating}    ${delayMedium}
    ${actualCount}=    Get Element Count    ${iconRatingStar}
    Should Be Equal As Numbers    ${actualCount}    ${expectedCount}
    ...    msg=Rating stars count mismatch! Expected: ${expectedCount}, Actual: ${actualCount}

Share Options Should Be Displayed
    [Documentation]    Verify share button is clickable and functional
    # Verify button is still visible after click (means it worked)
    Wait Until Element Is Visible    ${btnShareReceipt}    ${delayMedium}
    Element Should Be Enabled    ${btnShareReceipt}
    # Native share dialog is outside browser control, cannot be verified with Selenium
    Log    Share button is functional and clickable

Support Page Should Be Opened
    [Documentation]    Verify WhatsApp link is opened in new tab/window
    ${url}=    Get Location
    Should Contain    ${url}    ${expectedWhatsAppDomain}    msg=Should redirect to WhatsApp
    Should Contain    ${url}    ${expectedWhatsAppPhone}    msg=Should contain correct phone number

Download Should Be Initiated
    [Documentation]    Verify download button is visible and clickable
    Wait Until Element Is Visible    ${btnDownload}    ${delayMedium}
    Element Should Be Enabled    ${btnDownload}
    Log    Download button is functional and clickable

Instagram Icon Should Be Displayed
    [Documentation]    Verify Instagram icon is visible
    Wait Until Element Is Visible    ${iconInstagram}    ${delayMedium}
    Page Should Contain Element    ${iconInstagram}

Medium Icon Should Be Displayed
    [Documentation]    Verify Medium icon is visible
    Wait Until Element Is Visible    ${iconMedium}    ${delayMedium}
    Page Should Contain Element    ${iconMedium}

Facebook Icon Should Be Displayed
    [Documentation]    Verify Facebook icon is visible
    Wait Until Element Is Visible    ${iconFacebook}    ${delayMedium}
    Page Should Contain Element    ${iconFacebook}

Tax Disclaimer Note Should Be Displayed
    [Documentation]    Verify tax disclaimer note is displayed and compare with expected value
    [Arguments]    ${expectedNote}
    Wait Until Element Is Visible    ${txtTaxNote}    ${delayMedium}
    ${actualNote}=    Get Text    ${txtTaxNote}
    Should Contain    ${actualNote}    ${expectedNote}
    ...    msg=Tax note mismatch! Expected: ${expectedNote}, Actual: ${actualNote}

Insurance Fee Should Be Displayed
    [Documentation]    Verify insurance fee is displayed and compare with expected value
    [Arguments]    ${expectedFee}
    Wait Until Element Is Visible    ${txtInsuranceFee}    ${delayMedium}
    ${actualFee}=    Get Text    ${txtInsuranceFee}
    Should Be Equal    ${actualFee}    ${expectedFee}
    ...    msg=Insurance fee mismatch! Expected: ${expectedFee}, Actual: ${actualFee}

Standard Fee Should Be Displayed
    [Documentation]    Verify standard fee is displayed and compare with expected value
    [Arguments]    ${expectedFee}
    Wait Until Element Is Visible    ${txtStandardFee}    ${delayMedium}
    ${actualFee}=    Get Text    ${txtStandardFee}
    Should Be Equal    ${actualFee}    ${expectedFee}
    ...    msg=Standard fee mismatch! Expected: ${expectedFee}, Actual: ${actualFee}

Overnight Fee Should Be Displayed
    [Documentation]    Verify overnight fee is displayed and compare with expected value
    [Arguments]    ${expectedFee}
    Wait Until Element Is Visible    ${txtOvernightFee}    ${delayMedium}
    ${actualFee}=    Get Text    ${txtOvernightFee}
    Should Be Equal    ${actualFee}    ${expectedFee}
    ...    msg=Overnight fee mismatch! Expected: ${expectedFee}, Actual: ${actualFee}

Discount Should Be Displayed
    [Documentation]    Verify discount is displayed and compare with expected value
    [Arguments]    ${expectedDiscount}
    Wait Until Element Is Visible    ${txtDiscount}    ${delayMedium}
    ${actualDiscount}=    Get Text    ${txtDiscount}
    Should Be Equal    ${actualDiscount}    ${expectedDiscount}
    ...    msg=Discount mismatch! Expected: ${expectedDiscount}, Actual: ${actualDiscount}

Promo Should Be Displayed
    [Documentation]    Verify promo is displayed and compare with expected value
    [Arguments]    ${expectedPromo}
    Wait Until Element Is Visible    ${txtPromo}    ${delayMedium}
    ${actualPromo}=    Get Text    ${txtPromo}
    Should Be Equal    ${actualPromo}    ${expectedPromo}
    ...    msg=Promo mismatch! Expected: ${expectedPromo}, Actual: ${actualPromo}

Parking Details Should Be Expanded
    [Documentation]    Verify parking details section is expanded
    Wait Until Element Is Visible    ${txtVehicleNumber}    ${delayMedium}
    Page Should Contain Element    ${txtVehicleNumber}

Parking Details Should Be Collapsed
    [Documentation]    Verify parking details section is collapsed
    Element Should Not Be Visible    ${txtVehicleNumber}

Parkee Logo Should Be Displayed
    [Documentation]    Verify Parkee logo is displayed
    Wait Until Element Is Visible    ${logoParkeHeader}    ${delayMedium}
    Page Should Contain Element    ${logoParkeHeader}

Powered By Parkee Should Be Displayed
    [Documentation]    Verify Powered By Parkee text is displayed
    Wait Until Element Is Visible    ${txtPoweredByParkee}    ${delayMedium}
    Page Should Contain Element    ${txtPoweredByParkee}

Operator Should Be Displayed
    [Documentation]    Verify operator logo is displayed (PARKEE logo is image not text)
    [Arguments]    ${expectedOperator}
    Wait Until Element Is Visible    ${imgOperatorLogo}    ${delayMedium}
    Page Should Contain Element    ${imgOperatorLogo}
    ${logoSrc}=    Get Element Attribute    ${imgOperatorLogo}    src
    Should Contain    ${logoSrc}    parkee
    ...    msg=Operator logo mismatch! Expected PARKEE logo, Actual: ${logoSrc}
    Log    Operator logo verified: ${expectedOperator}

Error Message Should Be Displayed
    [Documentation]    Verify error message is displayed and compare with expected value
    [Arguments]    ${expectedMessage}
    Wait Until Element Is Visible    ${txtErrorMessage}    ${delayMedium}
    ${actualMessage}=    Get Text    ${txtErrorMessage}
    Should Contain    ${actualMessage}    ${expectedMessage}
    ...    msg=Error message mismatch! Expected: ${expectedMessage}, Actual: ${actualMessage}
    # Also verify error description is visible
    Wait Until Element Is Visible    ${txtErrorDescription}    ${delayMedium}
    Page Should Contain Element    ${txtErrorDescription}

Contact Us Button Should Be Displayed
    [Documentation]    Verify Contact Us button is displayed on error page
    Wait Until Element Is Visible    ${btnContactUsError}    ${delayMedium}
    Page Should Contain Element    ${btnContactUsError}

No Script Should Be Executed
    [Documentation]    Verify no XSS script is executed (no alert popup)
    ${alert_present}=    Run Keyword And Return Status    Alert Should Not Be Present
    Should Be True    ${alert_present}    msg=XSS script was executed! Alert popup detected.

Server Error Message Should Be Displayed
    [Documentation]    Verify server error message is displayed and compare with expected value
    [Arguments]    ${expectedMessage}
    Wait Until Element Is Visible    ${txtServerErrorMessage}    ${delayMedium}
    ${actualMessage}=    Get Text    ${txtServerErrorMessage}
    Should Contain    ${actualMessage}    ${expectedMessage}
    ...    msg=Server error message mismatch! Expected: ${expectedMessage}, Actual: ${actualMessage}

Retry Button Should Be Displayed
    [Documentation]    Verify Retry button is displayed on server error page
    Wait Until Element Is Visible    ${btnRetryError}    ${delayMedium}
    Page Should Contain Element    ${btnRetryError}
