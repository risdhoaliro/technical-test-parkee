*** Settings ***
Documentation       Browser setup configuration and keywords for Parkee automation testing.
...                 Contains browser settings, viewport dimensions, and browser lifecycle keywords.

Library             SeleniumLibrary
Resource            timeouts.robot
Resource            testData.robot


*** Variables ***
# Environment values (loaded from .env, with defaults for development)
${environment}          %{ENVIRONMENT=staging}
${stagingUrl}           %{STAGING_URL=https://staging.parkee.com/}
${prodUrl}              %{PROD_URL=https://www.parkee.com/}

# Browser & Device Configuration
${defaultBrowser}       %{BROWSER=chrome}
${defaultDevice}        %{DEVICE=desktop}
# Browser Configuration
&{browser}              chrome=chrome
...                     safari=safari

# Viewport Dimensions
&{BrowserWidth}         desktop=1440    mobile=411    tablet=800
&{BrowserHeight}        desktop=1120    mobile=940    tablet=1024

# Device Selection
${device}               desktop


*** Keywords ***
Get Base URL
    [Documentation]    Return URL based on current environment
    ${url}=    Set Variable If    '${environment}'=='prod'    ${prodUrl}    ${stagingUrl}
    RETURN    ${url}

Open Receipt Page
    [Arguments]    ${url}    ${browser}=chrome    ${resolution}=desktop
    Open Browser    ${url}    ${browser}
    # Delete All Cookies
    Set Window Size
    ...    ${BrowserWidth.${resolution}}
    ...    ${BrowserHeight.${resolution}}

End Website Test Case
    [Documentation]    Teardown keyword to capture screenshot and close browser
    # Run Keyword If Test Failed    Capture Page Screenshot
    # Run Keyword If Test Passed    Capture Page Screenshot    screenshot-success-{index}.png
    Delete All Cookies
    Close All Browsers
