*** Settings ***
Documentation       Test Case Desktop View for Online Receipt Parkee
...                 Based on test cases from testcase.md

Resource            ../../Pages/OnlineReceipt/key_OnlineReceipt.robot
Resource            ../../Config/browserSetup.robot


*** Test Cases ***
# ==================== POSITIVE TEST CASES ====================

TC00001: Online Receipt Page Loads Successfully With Valid Barcode
    [Documentation]    Verify online receipt page loads successfully with valid barcode scan
    [Tags]    receipt    smoke    positive    high
    [Setup]    Open Receipt Page    ${receiptUrl}
    Given User Has Valid Receipt Barcode
    When User Waits For Page To Load
    Then Online Receipt Page Should Be Loaded Successfully
    [Teardown]    End Website Test Case

TC00002: Validate Receipt Header Displays Correct Parking Location Name
    [Documentation]    Verify receipt displays correct parking location name
    [Tags]    receipt    positive    high
    [Setup]    Open Receipt Page    ${receiptUrl}
    Given User Has Valid Receipt Barcode
    When User Views Receipt Header
    Then Location Name Should Be Displayed    ${expectedLocation}
    [Teardown]    End Website Test Case

TC00003: Check Parking Transaction Code Is Displayed Correctly
    [Documentation]    Verify transaction code is displayed correctly
    [Tags]    receipt    positive    high
    [Setup]    Open Receipt Page    ${receiptUrl}
    Given User Has Valid Receipt Barcode
    When User Views Receipt Header
    Then Transaction Code Should Be Displayed    ${expectedTransactionCode}
    [Teardown]    End Website Test Case

TC00004: Ensure Parking Fee Amount Is Displayed In IDR Currency
    [Documentation]    Verify parking fee displays in IDR currency format
    [Tags]    receipt    positive    high
    [Setup]    Open Receipt Page    ${receiptUrl}
    Given User Has Valid Receipt Barcode
    When User Views Fee Breakdown Section
    Then Parking Fee Should Be Displayed    ${expectedParkingFee}
    [Teardown]    End Website Test Case

TC00005: Verify Total Parking Fee Calculation Is Correct
    [Documentation]    Verify total fee calculation matches sum of all components
    [Tags]    receipt    positive    high
    [Setup]    Open Receipt Page    ${receiptUrl}
    Given User Has Valid Receipt Barcode
    When User Views Fee Breakdown Section
    Then Total Fee Calculation Should Be Correct
    [Teardown]    End Website Test Case

TC00006: Validate Vehicle Number Is Displayed Correctly In Parking Details
    [Documentation]    Verify vehicle number is displayed in parking details
    [Tags]    receipt    positive    high
    [Setup]    Open Receipt Page    ${receiptUrl}
    Given User Has Valid Receipt Barcode
    When User Expands Parking Details Section
    Then Vehicle Number Should Be Displayed    ${expectedVehicleNumber}
    [Teardown]    End Website Test Case

TC00007: Check Vehicle Type Displays CAR Correctly
    [Documentation]    Verify vehicle type displays CAR
    [Tags]    receipt    positive    medium
    [Setup]    Open Receipt Page    ${receiptUrl}
    Given User Has Valid Receipt Barcode
    When User Expands Parking Details Section
    Then Vehicle Type Should Be Displayed    ${expectedVehicleType}
    [Teardown]    End Website Test Case

TC00008: Confirm Entry Time Format Is DD MMM YYYY HH:MM
    [Documentation]    Verify entry time format is correct
    [Tags]    receipt    positive    high
    [Setup]    Open Receipt Page    ${receiptUrl}
    Given User Has Valid Receipt Barcode
    When User Expands Parking Details Section
    Then Entry Time Should Be Displayed    ${expectedEntryTime}
    [Teardown]    End Website Test Case

TC00009: Confirm Exit Time Format Is DD MMM YYYY HH:MM
    [Documentation]    Verify exit time format is correct
    [Tags]    receipt    positive    high
    [Setup]    Open Receipt Page    ${receiptUrl}
    Given User Has Valid Receipt Barcode
    When User Expands Parking Details Section
    Then Exit Time Should Be Displayed    ${expectedExitTime}
    [Teardown]    End Website Test Case

TC00010: Validate Parking Duration Calculation Accuracy
    [Documentation]    Verify duration calculation is accurate
    [Tags]    receipt    positive    high
    [Setup]    Open Receipt Page    ${receiptUrl}
    Given User Has Valid Receipt Barcode
    When User Expands Parking Details Section
    Then Duration Should Be Displayed    ${expectedDuration}
    [Teardown]    End Website Test Case

TC00011: Check Exit Gate Information Displays PK CLOUD
    [Documentation]    Verify exit gate displays PK CLOUD
    [Tags]    receipt    positive    medium
    [Setup]    Open Receipt Page    ${receiptUrl}
    Given User Has Valid Receipt Barcode
    When User Expands Parking Details Section
    Then Exit Gate Should Be Displayed    ${expectedExitGate}
    [Teardown]    End Website Test Case

TC00012: Ensure Insurance Type Shows STANDARD
    [Documentation]    Verify insurance type displays STANDARD
    [Tags]    receipt    positive    medium
    [Setup]    Open Receipt Page    ${receiptUrl}
    Given User Has Valid Receipt Barcode
    When User Expands Parking Details Section
    Then Insurance Type Should Be Displayed    ${expectedInsuranceType}
    [Teardown]    End Website Test Case

TC00013: Validate Payment Method Displays Dana With Correct Amount
    [Documentation]    Verify payment method displays Dana with amount
    [Tags]    receipt    positive    high
    [Setup]    Open Receipt Page    ${receiptUrl}
    Given User Has Valid Receipt Barcode
    When User Views Payment Section
    Then Payment Method Should Be Displayed    ${expectedPaymentMethod}    ${expectedTotalAmount}
    [Teardown]    End Website Test Case

TC00014: Check Rating System Displays 5 Star Icons
    [Documentation]    Verify 5 star rating icons are displayed
    [Tags]    receipt    positive    medium
    [Setup]    Open Receipt Page    ${receiptUrl}
    Given User Has Valid Receipt Barcode
    When User Views Rating Section
    Then Rating Stars Should Be Displayed    5
    [Teardown]    End Website Test Case

TC00015: Test Share Receipt Button Functionality
    [Documentation]    Verify Share Receipt button opens sharing options
    [Tags]    receipt    positive    medium    functional
    [Setup]    Open Receipt Page    ${receiptUrl}
    Given User Has Valid Receipt Barcode
    When User Clicks Share Receipt Button
    Then Share Options Should Be Displayed
    [Teardown]    End Website Test Case

TC00016: Verify Contact Us Link Redirects To Support Page
    [Documentation]    Verify Contact Us link redirects correctly
    [Tags]    receipt    positive    low    functional
    [Setup]    Open Receipt Page    ${receiptUrl}
    Given User Has Valid Receipt Barcode
    When User Clicks Contact Us Link
    Then Support Page Should Be Opened
    [Teardown]    End Website Test Case

TC00017: Check Social Media Icons Are Displayed Correctly
    [Documentation]    Verify social media icons are visible
    [Tags]    receipt    positive    low    functional
    [Setup]    Open Receipt Page    ${receiptUrl}
    Given User Has Valid Receipt Barcode
    When User Scrolls To Footer Section
    Then Instagram Icon Should Be Displayed
    And Medium Icon Should Be Displayed
    And Facebook Icon Should Be Displayed
    [Teardown]    End Website Test Case

TC00018: Confirm Tax And Service Disclaimer Note Is Visible
    [Documentation]    Verify tax disclaimer note is displayed
    [Tags]    receipt    positive    low
    [Setup]    Open Receipt Page    ${receiptUrl}
    Given User Has Valid Receipt Barcode
    When User Views Fee Breakdown Section
    Then Tax Disclaimer Note Should Be Displayed    ${expectedTaxNote}
    [Teardown]    End Website Test Case

TC00019: Validate Zero Values Display For Unused Fee Components
    [Documentation]    Verify unused fee components show IDR 0
    [Tags]    receipt    positive    medium
    [Setup]    Open Receipt Page    ${receiptUrl}
    Given User Has Valid Receipt Barcode
    When User Views Fee Breakdown Section
    Then Insurance Fee Should Be Displayed    ${expectedInsuranceFee}
    And Standard Fee Should Be Displayed    ${expectedStandardFee}
    And Overnight Fee Should Be Displayed    ${expectedOvernightFee}
    And Discount Should Be Displayed    ${expectedDiscount}
    And Promo Should Be Displayed    ${expectedPromo}
    [Teardown]    End Website Test Case

TC00020: Test Parking Details Section Expand Functionality
    [Documentation]    Verify parking details section can expand
    [Tags]    receipt    positive    low    functional
    [Setup]    Open Receipt Page    ${receiptUrl}
    Given User Has Valid Receipt Barcode
    When User Clicks Parking Details Section
    Then Parking Details Should Be Expanded
    [Teardown]    End Website Test Case

TC00021: Check Parkee Logo And Branding Visibility
    [Documentation]    Verify Parkee logo and branding are displayed
    [Tags]    receipt    positive    low
    [Setup]    Open Receipt Page    ${receiptUrl}
    Given User Has Valid Receipt Barcode
    When User Views Receipt Header
    Then Parkee Logo Should Be Displayed
    And Powered By Parkee Should Be Displayed
    [Teardown]    End Website Test Case

TC00022: Validate Operator Information Displays Correctly
    [Documentation]    Verify operator information is displayed
    [Tags]    receipt    positive    medium
    [Setup]    Open Receipt Page    ${receiptUrl}
    Given User Has Valid Receipt Barcode
    When User Views Receipt Header
    Then Operator Should Be Displayed    ${expectedOperator}
    [Teardown]    End Website Test Case

TC00023: Test Download Button Initiates Download Successfully
    [Documentation]    Verify Download button initiates download
    [Tags]    receipt    positive    high    functional
    [Setup]    Open Receipt Page    ${receiptUrl}
    Given User Has Valid Receipt Barcode
    When User Clicks Download Button
    Then Download Should Be Initiated
    [Teardown]    End Website Test Case

# ==================== NEGATIVE TEST CASES ====================

TC00024: Test System Response To Invalid Barcode Input
    [Documentation]    Verify error message for invalid barcode
    [Tags]    receipt    negative    high
    [Setup]    Open Receipt Page    ${invalidReceiptUrl}
    Given User Has Invalid Receipt Barcode
    When User Waits For Page To Load
    Then Error Message Should Be Displayed    ${errorTicketNotFound}
    And Contact Us Button Should Be Displayed
    [Teardown]    End Website Test Case

TC00025: Validate Error Handling When Barcode Parameter Is Missing
    [Documentation]    Verify error message when barcode is missing
    [Tags]    receipt    negative    high
    [Setup]    Open Receipt Page    ${emptyBarcodeUrl}
    Given User Has No Receipt Barcode
    When User Waits For Page To Load
    Then Error Message Should Be Displayed    ${errorTicketNotFound}
    And Contact Us Button Should Be Displayed
    [Teardown]    End Website Test Case

TC00026: Test XSS Prevention With Special Characters In Barcode
    [Documentation]    Verify XSS attack is prevented
    [Tags]    receipt    negative    security    medium
    [Setup]    Open Receipt Page    ${xssBarcodeUrl}
    Given User Has XSS Payload In Barcode
    When User Waits For Page To Load
    Then Error Message Should Be Displayed    ${errorTicketNotFound}
    And No Script Should Be Executed
    [Teardown]    End Website Test Case

TC00027: Test SQL Injection Prevention In Barcode Parameter
    [Documentation]    Verify SQL injection is prevented
    [Tags]    receipt    negative    security    high
    [Setup]    Open Receipt Page    ${sqlInjectionUrl}
    Given User Has SQL Injection Payload In Barcode
    When User Waits For Page To Load
    Then Error Message Should Be Displayed    ${errorTicketNotFound}
    [Teardown]    End Website Test Case

TC00028: Check Input Validation For Barcode With Only Spaces
    [Documentation]    Verify barcode with spaces is handled
    [Tags]    receipt    negative    low
    [Setup]    Open Receipt Page    ${spaceBarcodeUrl}
    Given User Has Barcode With Only Spaces
    When User Waits For Page To Load
    Then Error Message Should Be Displayed    ${errorTicketNotFound}
    [Teardown]    End Website Test Case

TC00029: Test Null Value Handling In Barcode Parameter
    [Documentation]    Verify null barcode value is handled
    [Tags]    receipt    negative    medium
    [Setup]    Open Receipt Page    ${nullBarcodeUrl}
    Given User Has Null Value In Barcode
    When User Waits For Page To Load
    Then Error Message Should Be Displayed    ${errorTicketNotFound}
    [Teardown]    End Website Test Case

TC00030: Validate Case Sensitivity In Barcode Lookup
    [Documentation]    Verify barcode lookup is case-sensitive (mixed case should fail)
    [Tags]    receipt    negative    low
    [Setup]    Open Receipt Page    ${mixedCaseBarcodeUrl}
    Given User Has Mixed Case Barcode
    When User Waits For Page To Load
    Then Error Message Should Be Displayed    ${errorTicketNotFound}
    And Contact Us Button Should Be Displayed
    [Teardown]    End Website Test Case
